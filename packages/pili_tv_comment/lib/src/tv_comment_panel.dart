import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:pili_tv_core/pili_tv_core.dart';
import 'package:pili_tv_data/pili_tv_data.dart';
import 'package:pili_tv_focus/pili_tv_focus.dart';
import 'package:pili_tv_ui/pili_tv_ui.dart';

/// A TV-friendly comment stream for a video's aid.
///
/// Unknown and offline ids render the empty state without touching the network.
/// The first card uses [focusNode] so a host can navigate back to the comments
/// from an adjacent panel.
class TvCommentPanel extends ConsumerWidget {
  const TvCommentPanel({
    required this.aid,
    this.focusNode,
    this.compact = false,
    super.key,
  });

  final int aid;
  final FocusNode? focusNode;
  final bool compact;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    if (aid <= 0) return _buildEmpty(context);
    final AsyncValue<CommentPage> comments = ref.watch(commentsProvider(aid));
    return comments.when(
      skipLoadingOnRefresh: false,
      loading: () => _buildState(
        icon: Icons.hourglass_top,
        message: Translations.of(context).common.loading,
      ),
      error: (Object error, StackTrace stackTrace) => _buildState(
        icon: Icons.error_outline,
        message: Translations.of(context).common.error,
        action: TvFocusable(
          onActivate: () => ref.invalidate(commentsProvider(aid)),
          child: Container(
            padding: const EdgeInsets.symmetric(
              horizontal: TvSpacing.lg,
              vertical: TvSpacing.sm,
            ),
            decoration: BoxDecoration(
              color: TvPalette.surfaceRaised,
              borderRadius: BorderRadius.circular(10),
              border: Border.all(color: TvPalette.primary),
            ),
            child: Text(
              Translations.of(context).common.retry,
              style: const TextStyle(
                color: TvPalette.onBackground,
                fontSize: 18,
                fontWeight: FontWeight.w600,
              ),
            ),
          ),
        ),
      ),
      data: (CommentPage page) {
        if (page.items.isEmpty) return _buildEmpty(context);
        return SingleChildScrollView(
          padding: EdgeInsets.symmetric(horizontal: compact ? 4 : 8),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: <Widget>[
              TvSectionHeader(title: Translations.of(context).comments.title),
              for (int index = 0; index < page.items.length; index++)
                Padding(
                  padding: const EdgeInsets.only(bottom: TvSpacing.sm),
                  child: _CommentCard(
                    comment: page.items[index],
                    focusNode: index == 0 ? focusNode : null,
                  ),
                ),
            ],
          ),
        );
      },
    );
  }

  Widget _buildEmpty(BuildContext context) => _buildState(
    icon: Icons.forum_outlined,
    message: Translations.of(context).comments.empty,
  );

  Widget _buildState({
    required IconData icon,
    required String message,
    Widget? action,
  }) => Center(
    // Explicitly centered: the panel is a fixed-width column, and its state
    // widget used to sit wherever the parent's constraints put it.
    child: FittedBox(
      fit: BoxFit.scaleDown,
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: <Widget>[
          Icon(icon, size: 56, color: TvPalette.onBackgroundMuted),
          const SizedBox(height: TvSpacing.md),
          Text(
            message,
            style: const TextStyle(
              color: TvPalette.onBackground,
              fontSize: 22,
              fontWeight: FontWeight.w600,
            ),
          ),
          if (action != null) ...<Widget>[
            const SizedBox(height: TvSpacing.md),
            action,
          ],
        ],
      ),
    ),
  );
}

class _CommentCard extends StatelessWidget {
  const _CommentCard({required this.comment, this.focusNode});

  final CommentItem comment;
  final FocusNode? focusNode;

  static const TextStyle _metaStyle = TextStyle(
    color: TvPalette.onBackgroundMuted,
    fontSize: 12,
    fontWeight: FontWeight.w600,
  );

  @override
  Widget build(BuildContext context) {
    final String author = comment.author.trim().isEmpty
        ? Translations.of(context).video.unknownAuthor
        : comment.author;
    return TvFocusable(
      // Replies are out of scope; this remains a focus target for D-pad
      // navigation and the host's ArrowLeft shortcut.
      focusNode: focusNode,
      child: Container(
        padding: const EdgeInsets.all(TvSpacing.sm),
        decoration: BoxDecoration(
          color: TvPalette.surface,
          borderRadius: BorderRadius.circular(12),
          border: Border.all(color: TvPalette.outline),
        ),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: <Widget>[
            ClipRRect(
              borderRadius: BorderRadius.circular(20),
              child: SizedBox(
                width: 40,
                height: 40,
                child: TvNetworkImage(comment.avatarUrl, decodeWidth: 96),
              ),
            ),
            const SizedBox(width: TvSpacing.sm),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: <Widget>[
                  Row(
                    children: <Widget>[
                      Expanded(
                        child: Text(
                          author,
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: const TextStyle(
                            color: TvPalette.onBackground,
                            fontSize: 14,
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                      ),
                      const SizedBox(width: TvSpacing.sm),
                      Text(
                        _formatCommentTime(comment.createdAt),
                        style: _metaStyle,
                      ),
                    ],
                  ),
                  const SizedBox(height: TvSpacing.xs),
                  Text(
                    comment.content,
                    maxLines: 3,
                    overflow: TextOverflow.ellipsis,
                    style: const TextStyle(
                      color: TvPalette.onBackground,
                      fontSize: 14,
                      height: 1.35,
                    ),
                  ),
                  const SizedBox(height: TvSpacing.xs),
                  Row(
                    children: <Widget>[
                      const Icon(
                        Icons.thumb_up_outlined,
                        size: 14,
                        color: TvPalette.onBackgroundMuted,
                      ),
                      const SizedBox(width: TvSpacing.xs),
                      Text('${comment.likeCount}', style: _metaStyle),
                      const SizedBox(width: TvSpacing.md),
                      const Icon(
                        Icons.chat_bubble_outline,
                        size: 14,
                        color: TvPalette.onBackgroundMuted,
                      ),
                      const SizedBox(width: TvSpacing.xs),
                      Text('${comment.replyCount}', style: _metaStyle),
                    ],
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

String _formatCommentTime(int unixSeconds) {
  // `createdAt` is a Bilibili Unix timestamp in seconds; 0 means unknown.
  if (unixSeconds <= 0) return '';
  final DateTime time = DateTime.fromMillisecondsSinceEpoch(unixSeconds * 1000);
  final Duration age = DateTime.now().difference(time);
  if (age.isNegative) return _formatDate(time);
  final labels = t.comments;
  if (age.inMinutes < 1) return labels.justNow;
  if (age.inHours < 1) return labels.minutesAgo(count: age.inMinutes);
  if (age.inDays < 1) return labels.hoursAgo(count: age.inHours);
  if (age.inDays < 30) return labels.daysAgo(count: age.inDays);
  return _formatDate(time);
}

String _formatDate(DateTime time) {
  String twoDigits(int value) => value.toString().padLeft(2, '0');
  return '${time.year}-${twoDigits(time.month)}-${twoDigits(time.day)}';
}
