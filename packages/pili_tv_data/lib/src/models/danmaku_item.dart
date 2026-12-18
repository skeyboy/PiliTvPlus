import 'package:flutter/foundation.dart';

/// One danmaku comment from Bili's plain XML payload.
///
/// Kept deliberately free of Flutter painting types: the data layer only
/// decodes what the server sent, and the player maps [color] / [mode] onto its
/// own overlay primitives.
@immutable
class DanmakuItem {
  const DanmakuItem({
    required this.time,
    required this.text,
    this.color = 0xFFFFFFFF,
    this.mode = 1,
    this.fontSize = 25,
  });

  /// When the comment appears, measured from the start of the part.
  final Duration time;

  /// Already XML-unescaped display text.
  final String text;

  /// ARGB colour (`0xFFRRGGBB`), ready for `Color(value)` in the player.
  final int color;

  /// Bili `p[1]`: `1` scrolling, `4` bottom, `5` top.
  final int mode;

  /// Approximate font size from `p[2]`.
  final int fontSize;

  @override
  bool operator ==(Object other) =>
      other is DanmakuItem &&
      other.time == time &&
      other.text == text &&
      other.color == color &&
      other.mode == mode &&
      other.fontSize == fontSize;

  @override
  int get hashCode => Object.hash(time, text, color, mode, fontSize);
}

final RegExp _danmakuEntry = RegExp(
  r'<d\s+p="([^"]*)"[^>]*>(.*?)</d>',
  caseSensitive: false,
  dotAll: true,
);

/// Parses `<i><d p="...">text</d></i>` into time-sorted comments.
///
/// A malformed entry is skipped rather than failing the whole file: Bili's
/// XML commonly contains empty or partially escaped records, and a missing
/// single comment must never hide the rest of the danmaku.
List<DanmakuItem> parseDanmakuXml(String xml) {
  final List<DanmakuItem> items = <DanmakuItem>[];
  for (final Match match in _danmakuEntry.allMatches(xml)) {
    final String? attributes = match.group(1);
    if (attributes == null) continue;
    final List<String> parts = attributes.split(',');
    final double? seconds = double.tryParse(parts.first.trim());
    if (seconds == null || seconds < 0) continue;
    final String text = _decodeXml(match.group(2)?.trim() ?? '');
    if (text.isEmpty) continue;

    final int mode = parts.length > 1 ? int.tryParse(parts[1].trim()) ?? 1 : 1;
    final int fontSize = parts.length > 2
        ? int.tryParse(parts[2].trim()) ?? 25
        : 25;
    final int rgb = parts.length > 3
        ? int.tryParse(parts[3].trim()) ?? 0xFFFFFF
        : 0xFFFFFF;

    items.add(
      DanmakuItem(
        time: Duration(milliseconds: (seconds * 1000).round()),
        text: text,
        color: 0xFF000000 | (rgb & 0xFFFFFF),
        mode: mode,
        fontSize: fontSize,
      ),
    );
  }
  items.sort((DanmakuItem a, DanmakuItem b) => a.time.compareTo(b.time));
  return items;
}

String _decodeXml(String value) => value
    .replaceAll('&amp;', '&')
    .replaceAll('&lt;', '<')
    .replaceAll('&gt;', '>')
    .replaceAll('&quot;', '"')
    .replaceAll('&apos;', "'");
