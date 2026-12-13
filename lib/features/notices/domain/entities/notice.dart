import 'package:freezed_annotation/freezed_annotation.dart';

part 'notice.freezed.dart';

/// Categories supported by school notices.
enum NoticeCategory {
  exams('exams'),
  classes('classes'),
  general('general');

  const NoticeCategory(this.apiValue);

  final String apiValue;

  /// Parses an API category string into a [NoticeCategory], falling back to
  /// [NoticeCategory.general] for unrecognized values.
  static NoticeCategory fromApiValue(String value) {
    return NoticeCategory.values.firstWhere(
      (category) => category.apiValue == value.toLowerCase(),
      orElse: () => NoticeCategory.general,
    );
  }
}

/// Active list filter options matching the primary and bonus filter chips.
enum NoticeFilter {
  all,
  unread,
  exams,
  classes,
  general;

  /// Returns whether [notice] satisfies this filter.
  bool matches(Notice notice) {
    return switch (this) {
      NoticeFilter.all => true,
      NoticeFilter.unread => !notice.isRead,
      NoticeFilter.exams => notice.category == NoticeCategory.exams,
      NoticeFilter.classes => notice.category == NoticeCategory.classes,
      NoticeFilter.general => notice.category == NoticeCategory.general,
    };
  }
}

/// Pure domain entity representing a single school notice.
@freezed
abstract class Notice with _$Notice {
  const Notice._();

  const factory Notice({
    required String id,
    required NoticeCategory category,
    required String titleEn,
    required String titleBn,
    required String bodyEn,
    required String bodyBn,
    required String publishedAt,
    required bool isRead,
    String? attachmentUrl,
  }) = _Notice;

  /// Returns the localized title for [languageCode] (`'bn'` or `'en'`).
  String titleForLocale(String languageCode) =>
      languageCode == 'bn' ? titleBn : titleEn;

  /// Returns the localized body for [languageCode] (`'bn'` or `'en'`).
  String bodyForLocale(String languageCode) =>
      languageCode == 'bn' ? bodyBn : bodyEn;

  /// Formats `HH:mm:ss` into a concise, scannable 12-hour clock label.
  String get formattedTime {
    final parts = publishedAt.split(':');
    if (parts.length < 2) return publishedAt;
    final hour24 = int.tryParse(parts[0]);
    final minute = parts[1].padLeft(2, '0');
    if (hour24 == null) return publishedAt;
    final suffix = hour24 >= 12 ? 'PM' : 'AM';
    final hour12 = hour24 % 12 == 0 ? 12 : hour24 % 12;
    return '$hour12:$minute $suffix';
  }
}
