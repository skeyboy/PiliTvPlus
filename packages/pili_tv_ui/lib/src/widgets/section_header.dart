library;

import 'package:flutter/material.dart';
import 'package:pili_tv_core/pili_tv_core.dart';

/// A roomy section title row for TV layouts.
class TvSectionHeader extends StatelessWidget {
  const TvSectionHeader({required this.title, this.trailing, super.key});

  final String title;
  final Widget? trailing;

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: TvSpacing.sm),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          Container(
            width: 5,
            height: 26,
            decoration: BoxDecoration(
              color: TvPalette.primary,
              borderRadius: BorderRadius.circular(3),
            ),
          ),
          const SizedBox(width: TvSpacing.md - 4),
          Expanded(
            child: Text(
              title,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: textTheme.headlineSmall?.copyWith(
                color: TvPalette.onBackground,
                fontWeight: FontWeight.w700,
              ),
            ),
          ),
          if (trailing != null) trailing!,
        ],
      ),
    );
  }
}
