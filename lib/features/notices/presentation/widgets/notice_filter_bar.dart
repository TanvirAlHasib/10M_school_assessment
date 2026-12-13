import 'package:easy_localization/easy_localization.dart';
import 'package:material_ui/material_ui.dart';
import 'package:notice_101/core/localization/locale_keys.dart';
import 'package:notice_101/core/theme/app_theme_tokens.dart';
import 'package:notice_101/features/notices/domain/entities/notice.dart';

/// Filter chip row displaying `All`, `Unread` (with live unread count badge),
/// and bonus category filter chips (`Exams`, `Classes`, `General`).
class NoticeFilterBar extends StatelessWidget {
  const NoticeFilterBar({
    super.key,
    required this.activeFilter,
    required this.unreadCount,
    required this.onSelectFilter,
  });

  final NoticeFilter activeFilter;
  final int unreadCount;
  final ValueChanged<NoticeFilter> onSelectFilter;

  String _labelForFilter(NoticeFilter filter) {
    return switch (filter) {
      NoticeFilter.all => LocaleKeys.filterAll.tr(),
      NoticeFilter.unread => LocaleKeys.filterUnread.tr(),
      NoticeFilter.exams => LocaleKeys.categoryExams.tr(),
      NoticeFilter.classes => LocaleKeys.categoryClasses.tr(),
      NoticeFilter.general => LocaleKeys.categoryGeneral.tr(),
    };
  }

  @override
  Widget build(BuildContext context) {
    final tokens = context.tokens;

    return Padding(
      padding: EdgeInsets.fromLTRB(
        tokens.spaceLg,
        tokens.spaceXs,
        tokens.spaceLg,
        tokens.spaceMd,
      ),
      child: Wrap(
        spacing: tokens.spaceSm,
        runSpacing: tokens.spaceSm,
        children: NoticeFilter.values.map((filter) {
          final isSelected = filter == activeFilter;
          final showBadge = filter == NoticeFilter.unread && unreadCount > 0;

          return _FilterPillChip(
            label: _labelForFilter(filter),
            badgeCount: showBadge ? unreadCount : null,
            selected: isSelected,
            onTap: () => onSelectFilter(filter),
          );
        }).toList(),
      ),
    );
  }
}

class _FilterPillChip extends StatelessWidget {
  const _FilterPillChip({
    required this.label,
    required this.selected,
    required this.onTap,
    this.badgeCount,
  });

  final String label;
  final int? badgeCount;
  final bool selected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final tokens = context.tokens;

    return Material(
      color: selected ? tokens.primary : tokens.surfaceChip,
      borderRadius: BorderRadius.circular(tokens.chipRadius),
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(tokens.chipRadius),
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 180),
          padding: EdgeInsets.symmetric(
            horizontal: tokens.spaceMd + 2,
            vertical: tokens.spaceSm - 1,
          ),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(tokens.chipRadius),
            border: Border.all(
              color: selected ? tokens.primary : tokens.borderSubtle,
            ),
          ),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(
                label,
                style: Theme.of(context).textTheme.labelMedium?.copyWith(
                  color: selected ? Colors.white : tokens.inkPrimary,
                  fontWeight: selected ? FontWeight.w600 : FontWeight.w500,
                ),
              ),
              if (badgeCount != null) ...[
                SizedBox(width: tokens.spaceXs + 2),
                Container(
                  padding: EdgeInsets.symmetric(
                    horizontal: tokens.spaceXs + 2,
                    vertical: 1,
                  ),
                  decoration: BoxDecoration(
                    color: selected
                        ? Colors.white.withValues(alpha: 0.24)
                        : tokens.primaryTint,
                    borderRadius: BorderRadius.circular(tokens.chipRadius),
                  ),
                  child: Text(
                    '$badgeCount',
                    style: TextStyle(
                      fontSize: 11,
                      fontWeight: FontWeight.w700,
                      color: selected ? Colors.white : tokens.primary,
                    ),
                  ),
                ),
              ],
            ],
          ),
        ),
      ),
    );
  }
}
