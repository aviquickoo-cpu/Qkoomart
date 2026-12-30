import 'package:flutter/material.dart';
import '../theme/quickoo_theme.dart';

class QuickooTopBar extends StatelessWidget {
  const QuickooTopBar({
    super.key,
    required this.subtitle,
    required this.actionIcon,
    required this.onActionTap,
    this.badgeCount = 0,
  });

  final String subtitle;
  final IconData actionIcon;
  final VoidCallback onActionTap;
  final int badgeCount;

  @override
  Widget build(BuildContext context) {
    final c = context.qColors;
    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 8, 16, 8),
      child: Row(
        children: [
          Container(
            width: 38,
            height: 38,
            decoration: BoxDecoration(
              color: c.primary,
              shape: BoxShape.circle,
            ),
            child: Icon(
              Icons.bolt_rounded,
              color: c.onPrimary,
              size: 22,
            ),
          ),
          const SizedBox(width: 10),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Quickoo Mart',
                  style: QuickooTheme.displayFont(
                    fontSize: 17,
                    fontWeight: FontWeight.w700,
                    color: c.onSurface,
                    letterSpacing: -0.2,
                  ),
                ),
                Text(
                  subtitle,
                  style: QuickooTheme.bodyFont(
                    fontSize: 12,
                    fontWeight: FontWeight.w500,
                    color: c.onSurfaceVariant,
                  ),
                ),
              ],
            ),
          ),
          Stack(
            clipBehavior: Clip.none,
            children: [
              Material(
                color: c.surfaceContainerLowest,
                shape: const CircleBorder(),
                elevation: 1,
                shadowColor: Colors.black.withValues(alpha: 0.08),
                child: InkWell(
                  customBorder: const CircleBorder(),
                  onTap: onActionTap,
                  child: Padding(
                    padding: const EdgeInsets.all(10),
                    child: Icon(
                      actionIcon,
                      size: 20,
                      color: c.onSurface,
                    ),
                  ),
                ),
              ),
              if (badgeCount > 0)
                Positioned(
                  right: -2,
                  top: -2,
                  child: Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 5,
                      vertical: 1,
                    ),
                    decoration: BoxDecoration(
                      color: c.accent,
                      borderRadius: BorderRadius.circular(999),
                    ),
                    child: Text(
                      '$badgeCount',
                      style: QuickooTheme.monoFont(
                        fontSize: 10,
                        fontWeight: FontWeight.w700,
                        color: Colors.white,
                      ),
                    ),
                  ),
                ),
            ],
          ),
        ],
      ),
    );
  }
}
