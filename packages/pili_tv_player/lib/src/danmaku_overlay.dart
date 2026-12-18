import 'dart:math' as math;
import 'dart:ui' as ui;

import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter/scheduler.dart';

import 'playback_controller.dart' show TvPlaybackProgress;

/// One comment to draw over the picture.
///
/// Deliberately a plain value: the data package decodes Bili's XML, the detail
/// page maps it here, and this package never needs to know about the API.
@immutable
class TvDanmakuMessage {
  const TvDanmakuMessage({
    required this.at,
    required this.text,
    this.color = Colors.white,
    this.mode = 1,
    this.fontSize = 25,
  });

  final Duration at;
  final String text;
  final Color color;

  /// Bili `p[1]`: `4` bottom, `5` top, anything else scrolls right-to-left.
  final int mode;
  final int fontSize;

  bool get isPinned => mode == 4 || mode == 5;
  bool get isTop => mode == 5;

  @override
  bool operator ==(Object other) =>
      other is TvDanmakuMessage &&
      other.at == at &&
      other.text == text &&
      other.color == color &&
      other.mode == mode &&
      other.fontSize == fontSize;

  @override
  int get hashCode => Object.hash(at, text, color, mode, fontSize);
}

/// Danmaku layer that reads the video clock directly instead of asking the
/// control bar to rebuild every frame.
///
/// [TvPlaybackProgress] only changes a handful of times per second, which is
/// fine for the timeline but far too coarse for smooth scrolling text. A
/// ticker repaints the [CustomPaint] via its `repaint` notifier between those
/// ticks, so text glides while the rest of the player stays untouched.
class TvDanmakuOverlay extends StatefulWidget {
  const TvDanmakuOverlay({
    required this.messages,
    required this.transport,
    required this.playing,
    super.key,
  });

  final List<TvDanmakuMessage> messages;
  final ValueListenable<TvPlaybackProgress> transport;
  final bool playing;

  @override
  State<TvDanmakuOverlay> createState() => _TvDanmakuOverlayState();
}

class _TvDanmakuOverlayState extends State<TvDanmakuOverlay>
    with TickerProviderStateMixin {
  final ValueNotifier<int> _frame = ValueNotifier<int>(0);
  Ticker? _ticker;

  @override
  void initState() {
    super.initState();
    widget.transport.addListener(_onTransport);
    _syncTicker();
  }

  @override
  void didUpdateWidget(covariant TvDanmakuOverlay oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.transport != widget.transport) {
      oldWidget.transport.removeListener(_onTransport);
      widget.transport.addListener(_onTransport);
    }
    _syncTicker();
  }

  void _onTransport() => _frame.value++;

  void _syncTicker() {
    final bool shouldRun = widget.playing && widget.messages.isNotEmpty;
    if (!shouldRun) {
      _ticker
        ?..stop()
        ..dispose();
      _ticker = null;
      return;
    }
    _ticker ??= createTicker((_) => _frame.value++)..start();
  }

  @override
  void dispose() {
    widget.transport.removeListener(_onTransport);
    _ticker?.dispose();
    _frame.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) => IgnorePointer(
    child: CustomPaint(
      painter: _TvDanmakuPainter(
        messages: widget.messages,
        transport: widget.transport,
        repaint: _frame,
      ),
      child: const SizedBox.expand(),
    ),
  );
}

class _TvDanmakuPainter extends CustomPainter {
  _TvDanmakuPainter({
    required this.messages,
    required this.transport,
    required super.repaint,
  });

  /// A comment crosses the screen in eight seconds; pinned ones linger four.
  static const Duration _scrollLife = Duration(seconds: 8);
  static const Duration _pinLife = Duration(seconds: 4);

  /// Upper bound on simultaneously drawn comments. A viral clip can send
  /// hundreds of comments per second; painting them all would melt a TV SoC.
  static const int _maxVisible = 40;

  final List<TvDanmakuMessage> messages;
  final ValueListenable<TvPlaybackProgress> transport;
  final Map<TvDanmakuMessage, TextPainter> _painters =
      <TvDanmakuMessage, TextPainter>{};

  TextPainter _painterFor(TvDanmakuMessage message) =>
      _painters.putIfAbsent(message, () {
        final TextPainter painter = TextPainter(
          text: TextSpan(
            text: message.text,
            style: TextStyle(
              color: message.color,
              fontSize: math.max(14, math.min(message.fontSize, 42)).toDouble(),
              fontWeight: FontWeight.w700,
              shadows: const <ui.Shadow>[
                ui.Shadow(
                  offset: ui.Offset(1, 1),
                  blurRadius: 2,
                  color: ui.Color(0xFF000000),
                ),
              ],
            ),
          ),
          textDirection: TextDirection.ltr,
          maxLines: 1,
        )..layout();
        return painter;
      });

  @override
  void paint(Canvas canvas, Size size) {
    if (messages.isEmpty || size.width <= 0 || size.height <= 0) return;
    final Duration now = transport.value.position;
    final int lanes = math.max(1, (size.height / 46).floor());
    final double laneHeight = size.height / lanes;
    final int start = danmakuStartIndex(messages, now - _scrollLife);
    int drawn = 0;

    for (
      int index = start;
      index < messages.length && drawn < _maxVisible;
      index++
    ) {
      final TvDanmakuMessage message = messages[index];
      final double elapsed = (now - message.at).inMilliseconds / 1000;
      if (elapsed < 0) continue;
      final double life =
          (message.isPinned ? _pinLife.inSeconds : _scrollLife.inSeconds)
              .toDouble();
      if (elapsed > life) continue;

      final TextPainter text = _painterFor(message);
      final double progress = elapsed / life;
      if (message.isPinned) {
        final double y = message.isTop
            ? laneHeight * 0.2
            : size.height - laneHeight * 0.9;
        text.paint(canvas, Offset((size.width - text.width) / 2, y));
      } else {
        final double lane = (index % lanes).toDouble();
        final double x = size.width - progress * (size.width + text.width);
        final double y = lane * laneHeight + (laneHeight - text.height) / 2;
        text.paint(canvas, Offset(x, y));
      }
      drawn++;
    }
  }

  @override
  bool shouldRepaint(covariant _TvDanmakuPainter oldDelegate) =>
      !identical(oldDelegate.messages, messages) ||
      oldDelegate.transport != transport;
}

/// First index in a time-sorted list whose timestamp is at or after [time].
///
/// Kept as a pure helper so the per-frame windowing logic can be tested
/// without pumping a video surface.
int danmakuStartIndex(List<TvDanmakuMessage> messages, Duration time) {
  int low = 0;
  int high = messages.length;
  while (low < high) {
    final int mid = low + ((high - low) >> 1);
    if (messages[mid].at < time) {
      low = mid + 1;
    } else {
      high = mid;
    }
  }
  return low;
}
