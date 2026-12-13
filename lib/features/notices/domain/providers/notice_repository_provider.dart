import 'package:notice_101/features/notices/domain/repositories/notice_repository.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'notice_repository_provider.g.dart';

/// Domain-level Riverpod contract for [NoticeRepository].
///
/// Overridden in the app composition root (`main.dart`) so the presentation
/// layer depends strictly on `domain` and never imports `data`.
@Riverpod(keepAlive: true)
NoticeRepository noticeRepository(Ref ref) {
  throw UnimplementedError(
    'noticeRepositoryProvider must be overridden in ProviderScope.',
  );
}
