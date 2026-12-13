import 'dart:async';

import 'package:easy_localization/easy_localization.dart';
import 'package:material_ui/material_ui.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:notice_101/core/localization/locale_keys.dart';
import 'package:notice_101/core/storage/shared_preferences_provider.dart';
import 'package:notice_101/core/theme/app_theme.dart';
import 'package:notice_101/features/notices/domain/entities/notice.dart';
import 'package:notice_101/features/notices/domain/failures/notice_failure.dart';
import 'package:notice_101/features/notices/domain/providers/notice_repository_provider.dart';
import 'package:notice_101/features/notices/domain/repositories/notice_repository.dart';
import 'package:notice_101/features/notices/presentation/screens/notices_screen.dart';
import 'package:notice_101/features/notices/presentation/widgets/notice_skeleton_list.dart';
import 'package:shared_preferences/shared_preferences.dart';

class _FakeNoticeRepository implements NoticeRepository {
  _FakeNoticeRepository(this._notices);

  List<Notice> _notices;
  bool failLoad = false;
  bool failSave = false;
  Duration loadDelay = Duration.zero;
  Completer<void>? saveGate;
  int markReadCalls = 0;

  @override
  Future<List<Notice>> fetchNotices({bool unreadOnly = false}) async {
    if (loadDelay > Duration.zero) {
      await Future<void>.delayed(loadDelay);
    }
    if (failLoad) {
      failLoad = false;
      throw const NoticeLoadFailure();
    }
    if (unreadOnly) {
      return _notices.where((n) => !n.isRead).toList();
    }
    return List<Notice>.from(_notices);
  }

  @override
  Future<void> markAsRead(String id) async {
    markReadCalls++;
    if (saveGate != null) {
      await saveGate!.future;
    }
    if (failSave) {
      failSave = false;
      throw const NoticeSaveFailure();
    }
    _notices = _notices
        .map((n) => n.id == id ? n.copyWith(isRead: true) : n)
        .toList();
  }

  @override
  Future<void> markAsUnread(String id) async {
    if (failSave) {
      failSave = false;
      throw const NoticeSaveFailure();
    }
    _notices = _notices
        .map((n) => n.id == id ? n.copyWith(isRead: false) : n)
        .toList();
  }

  @override
  Future<int> markAllAsRead() async {
    if (failSave) {
      failSave = false;
      throw const NoticeSaveFailure();
    }
    final count = _notices.where((n) => !n.isRead).length;
    _notices = _notices.map((n) => n.copyWith(isRead: true)).toList();
    return count;
  }

  @override
  Future<void> resetReadState() async {}
}

class _MapAssetLoader extends AssetLoader {
  const _MapAssetLoader();

  @override
  Future<Map<String, dynamic>> load(String path, Locale locale) async {
    if (locale.languageCode == 'bn') {
      return {
        LocaleKeys.appTitle: 'নোটিশ ১০১',
        LocaleKeys.noticesTitle: 'নোটিশসমূহ',
        LocaleKeys.markAllRead: 'সব পঠিত করুন',
        LocaleKeys.filterAll: 'সবগুলো',
        LocaleKeys.filterUnread: 'অপঠিত',
        LocaleKeys.categoryExams: 'পরীক্ষা',
        LocaleKeys.categoryClasses: 'ক্লাস',
        LocaleKeys.categoryGeneral: 'সাধারণ',
        LocaleKeys.badgeNew: 'নতুন',
        LocaleKeys.openAttachment: 'সংযুক্তি খুলুন',
        LocaleKeys.attachmentOpenFailed: 'সংযুক্তি লিংক খোলা যায়নি',
        LocaleKeys.emptyTitle: 'এখনও কোনো নোটিশ নেই',
        LocaleKeys.emptySubtitle: 'আপনার স্কুলের নতুন নোটিশ এখানে দেখা যাবে',
        LocaleKeys.unreadEmptyTitle: 'সব নোটিশ পড়া হয়ে গেছে',
        LocaleKeys.unreadEmptySubtitle: 'এই তালিকার সব নোটিশ আপনি পড়েছেন',
        LocaleKeys.errorTitle: 'নোটিশ লোড করা যায়নি',
        LocaleKeys.errorSubtitle:
            'আপনার ইন্টারনেট সংযোগ পরীক্ষা করে আবার চেষ্টা করুন।',
        LocaleKeys.retry: 'আবার চেষ্টা করুন',
        LocaleKeys.retryUpper: 'আবার চেষ্টা',
        LocaleKeys.saveFailedMessage: 'পঠিত হিসেবে সংরক্ষণ করা যায়নি',
        LocaleKeys.saveAllFailedMessage:
            'সবগুলো পঠিত হিসেবে সংরক্ষণ করা যায়নি',
        LocaleKeys.unreadFailedMessage: 'অপঠিত হিসেবে সংরক্ষণ করা যায়নি',
        LocaleKeys.markedAsRead: 'পঠিত হিসেবে চিহ্নিত হয়েছে',
        LocaleKeys.markedAsUnread: 'অপঠিত হিসেবে চিহ্নিত হয়েছে',
        LocaleKeys.undo: 'পূর্বাবস্থায় ফিরুন',
        LocaleKeys.swipeMarkRead: 'পঠিত করুন',
        LocaleKeys.swipeMarkUnread: 'অপঠিত করুন',
        LocaleKeys.preferencesTitle: 'ভাষা, থিম ও ডিবাগ',
        LocaleKeys.languageLabel: 'ভাষা',
        LocaleKeys.languageEnglish: 'English',
        LocaleKeys.languageBangla: 'বাংলা',
        LocaleKeys.themeLabel: 'থিম',
        LocaleKeys.themeLight: 'লাইট',
        LocaleKeys.themeDark: 'ডার্ক',
        LocaleKeys.themeSystem: 'সিস্টেম',
        LocaleKeys.debugSectionTitle: 'মক এপিআই নিয়ন্ত্রণ',
        LocaleKeys.debugFailNextLoad: 'পরবর্তী লোড একবার ব্যর্থ করুন',
        LocaleKeys.debugFailNextLoadDesc:
            'পরবর্তী ফেচ বা রিফ্রেশে এরর স্টেট দেখাবে',
        LocaleKeys.debugFailNextSave: 'পরবর্তী সেভ একবার ব্যর্থ করুন',
        LocaleKeys.debugFailNextSaveDesc:
            'পরবর্তী মার্ক-রিড অ্যাকশনে রোলব্যাক দেখাবে',
        LocaleKeys.debugEmptyResponse: 'খালি রেসপন্স সিমুলেট করুন',
        LocaleKeys.debugEmptyResponseDesc:
            'GET /notices থেকে খালি তালিকা পাঠাবে',
        LocaleKeys.debugResetMock: 'মক ও লোকাল রিড স্টেট রিসেট করুন',
        LocaleKeys.debugResetDone: 'মক এপিআই ও লোকাল রিড স্টেট রিসেট হয়েছে',
        LocaleKeys.accessibilityUnread: 'অপঠিত নোটিশ',
        LocaleKeys.accessibilityRead: 'পঠিত নোটিশ',
        LocaleKeys.accessibilityControls: 'ভাষা, থিম এবং ডিবাগ নিয়ন্ত্রণ',
      };
    }
    return {
      LocaleKeys.appTitle: 'Notice 101',
      LocaleKeys.noticesTitle: 'Notices',
      LocaleKeys.markAllRead: 'Mark all read',
      LocaleKeys.filterAll: 'All',
      LocaleKeys.filterUnread: 'Unread',
      LocaleKeys.categoryExams: 'Exams',
      LocaleKeys.categoryClasses: 'Classes',
      LocaleKeys.categoryGeneral: 'General',
      LocaleKeys.badgeNew: 'New',
      LocaleKeys.openAttachment: 'Open attachment',
      LocaleKeys.attachmentOpenFailed: 'Could not open attachment link',
      LocaleKeys.emptyTitle: 'No notices yet',
      LocaleKeys.emptySubtitle: 'New notices from your school show up here',
      LocaleKeys.unreadEmptyTitle: "You're all caught up",
      LocaleKeys.unreadEmptySubtitle: 'You have read all notices in this view',
      LocaleKeys.errorTitle: "Couldn't load notices",
      LocaleKeys.errorSubtitle: 'Check your connection and try again.',
      LocaleKeys.retry: 'Retry',
      LocaleKeys.retryUpper: 'RETRY',
      LocaleKeys.saveFailedMessage: "Couldn't mark as read",
      LocaleKeys.saveAllFailedMessage: "Couldn't mark all as read",
      LocaleKeys.unreadFailedMessage: "Couldn't mark as unread",
      LocaleKeys.markedAsRead: 'Marked as read',
      LocaleKeys.markedAsUnread: 'Marked as unread',
      LocaleKeys.undo: 'Undo',
      LocaleKeys.swipeMarkRead: 'Mark read',
      LocaleKeys.swipeMarkUnread: 'Mark unread',
      LocaleKeys.preferencesTitle: 'Language, Theme & Debug',
      LocaleKeys.languageLabel: 'Language',
      LocaleKeys.languageEnglish: 'English',
      LocaleKeys.languageBangla: 'বাংলা',
      LocaleKeys.themeLabel: 'Appearance',
      LocaleKeys.themeLight: 'Light',
      LocaleKeys.themeDark: 'Dark',
      LocaleKeys.themeSystem: 'System',
      LocaleKeys.debugSectionTitle: 'Mock API Controls',
      LocaleKeys.debugFailNextLoad: 'Fail next load once',
      LocaleKeys.debugFailNextLoadDesc: 'Triggers error state',
      LocaleKeys.debugFailNextSave: 'Fail next save once',
      LocaleKeys.debugFailNextSaveDesc: 'Triggers rollback',
      LocaleKeys.debugEmptyResponse: 'Simulate empty response',
      LocaleKeys.debugEmptyResponseDesc: 'Empty list',
      LocaleKeys.debugResetMock: 'Reset mock & local read state',
      LocaleKeys.debugResetDone: 'Reset done',
      LocaleKeys.accessibilityUnread: 'Unread notice',
      LocaleKeys.accessibilityRead: 'Read notice',
      LocaleKeys.accessibilityControls: 'Controls',
    };
  }
}

List<Notice> _sampleNotices() => const [
  Notice(
    id: 'n_001',
    category: NoticeCategory.classes,
    titleEn: 'Class rescheduled',
    titleBn: 'ক্লাসের সময় পরিবর্তন',
    bodyEn: "Tomorrow's Math class moves from 4 PM to 5 PM.",
    bodyBn: 'আগামীকালের গণিত ক্লাস বিকাল ৪টার বদলে ৫টায় হবে।',
    publishedAt: '09:45:00',
    isRead: false,
  ),
  Notice(
    id: 'n_002',
    category: NoticeCategory.general,
    titleEn: 'Holiday notice',
    titleBn: 'ছুটির বিজ্ঞপ্তি',
    bodyEn: 'Classes will be off on Monday for the national holiday.',
    bodyBn: 'জাতীয় ছুটির কারণে সোমবার ক্লাস বন্ধ থাকবে।',
    publishedAt: '11:59:59',
    isRead: true,
  ),
  Notice(
    id: 'n_003',
    category: NoticeCategory.exams,
    titleEn: 'Exam reminder',
    titleBn: 'পরীক্ষার অনুস্মারক',
    bodyEn: 'Model Test 2 starts tomorrow at 10 AM.',
    bodyBn: 'মডেল টেস্ট ২ আগামীকাল সকাল ১০টায় শুরু হবে।',
    publishedAt: '16:00:01',
    isRead: false,
    attachmentUrl: 'https://10minuteschool.com/exams/model-test-2',
  ),
];

Future<void> _pumpNoticesApp(
  WidgetTester tester, {
  required _FakeNoticeRepository repository,
}) async {
  SharedPreferences.setMockInitialValues({});
  final prefs = await SharedPreferences.getInstance();

  await tester.pumpWidget(
    EasyLocalization(
      supportedLocales: const [Locale('en'), Locale('bn')],
      path: 'assets/translations',
      fallbackLocale: const Locale('en'),
      assetLoader: const _MapAssetLoader(),
      child: Builder(
        builder: (context) => ProviderScope(
          overrides: [
            sharedPreferencesProvider.overrideWithValue(prefs),
            noticeRepositoryProvider.overrideWithValue(repository),
          ],
          child: MaterialApp(
            theme: AppTheme.light,
            darkTheme: AppTheme.dark,
            localizationsDelegates: [
              ...context.localizationDelegates,
              ...GlobalMaterialLocalizations.delegates,
            ],
            supportedLocales: context.supportedLocales,
            locale: context.locale,
            home: const NoticesScreen(),
          ),
        ),
      ),
    ),
  );
  await tester.pump();
}

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  setUpAll(() async {
    SharedPreferences.setMockInitialValues({});
    await EasyLocalization.ensureInitialized();
  });

  testWidgets('displays skeleton loading during fetch then renders notices', (
    tester,
  ) async {
    final repo = _FakeNoticeRepository(_sampleNotices())
      ..loadDelay = const Duration(seconds: 2);

    await _pumpNoticesApp(tester, repository: repo);
    await tester.pump();

    expect(find.byType(NoticeSkeletonList), findsOneWidget);

    await tester.pump(const Duration(seconds: 2));
    await tester.pumpAndSettle();

    expect(find.byType(NoticeSkeletonList), findsNothing);
    expect(find.text('Class rescheduled'), findsOneWidget);
    expect(find.text('New'), findsNWidgets(2));
    expect(find.text('2'), findsOneWidget);
  });

  testWidgets(
    'tapping unread notice expands in place, shows attachment chip, and marks read',
    (tester) async {
      final repo = _FakeNoticeRepository(_sampleNotices());
      await _pumpNoticesApp(tester, repository: repo);
      await tester.pumpAndSettle();

      expect(find.text('Model Test 2 starts tomorrow at 10 AM.'), findsNothing);

      await tester.tap(find.text('Exam reminder'));
      await tester.pumpAndSettle();

      expect(
        find.text('Model Test 2 starts tomorrow at 10 AM.'),
        findsOneWidget,
      );
      expect(find.text('Open attachment'), findsOneWidget);
      expect(find.text('New'), findsOneWidget);
      expect(find.text('1'), findsOneWidget);
    },
  );

  testWidgets('protects against double taps while mark-as-read is in flight', (
    tester,
  ) async {
    final gate = Completer<void>();
    final repo = _FakeNoticeRepository(_sampleNotices())..saveGate = gate;

    await _pumpNoticesApp(tester, repository: repo);
    await tester.pumpAndSettle();

    await tester.tap(find.text('Class rescheduled'));
    await tester.pump();
    await tester.tap(find.text('Class rescheduled'));
    await tester.pump();

    expect(repo.markReadCalls, 1);
    gate.complete();
    await tester.pumpAndSettle();
  });

  testWidgets(
    'rolls back optimistic mark-read on failure and retries cleanly',
    (tester) async {
      final repo = _FakeNoticeRepository(_sampleNotices())..failSave = true;
      await _pumpNoticesApp(tester, repository: repo);
      await tester.pumpAndSettle();

      await tester.tap(find.text('Class rescheduled'));
      await tester.pumpAndSettle();

      expect(find.text("Couldn't mark as read"), findsOneWidget);
      expect(find.text('RETRY'), findsOneWidget);
      expect(find.text('New'), findsNWidgets(2));

      await tester.tap(find.text('RETRY'));
      await tester.pumpAndSettle();

      expect(find.text('New'), findsOneWidget);
    },
  );

  testWidgets('shows error state on load failure and recovers on Retry', (
    tester,
  ) async {
    final repo = _FakeNoticeRepository(_sampleNotices())..failLoad = true;
    await _pumpNoticesApp(tester, repository: repo);
    await tester.pumpAndSettle();

    expect(find.text("Couldn't load notices"), findsOneWidget);
    expect(find.text('Retry'), findsOneWidget);

    await tester.tap(find.text('Retry'));
    await tester.pumpAndSettle();

    expect(find.text('Class rescheduled'), findsOneWidget);
  });

  testWidgets('shows empty state when repository returns no notices', (
    tester,
  ) async {
    final emptyRepo = _FakeNoticeRepository(const []);
    await _pumpNoticesApp(tester, repository: emptyRepo);
    await tester.pumpAndSettle();

    expect(find.text('No notices yet'), findsOneWidget);
  });

  testWidgets('shows all caught up state when Unread filter has no items', (
    tester,
  ) async {
    final caughtUpRepo = _FakeNoticeRepository(_sampleNotices());
    await _pumpNoticesApp(tester, repository: caughtUpRepo);
    await tester.pumpAndSettle();

    await tester.tap(find.text('Mark all read'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Unread'));
    await tester.pumpAndSettle();

    expect(find.text("You're all caught up"), findsOneWidget);
  });

  testWidgets('swipe toggles read state and supports undo', (tester) async {
    final repo = _FakeNoticeRepository(_sampleNotices());
    await _pumpNoticesApp(tester, repository: repo);
    await tester.pumpAndSettle();

    expect(find.text('New'), findsNWidgets(2));

    await tester.drag(find.text('Class rescheduled'), const Offset(400, 0));
    await tester.pumpAndSettle();

    expect(find.text('Marked as read'), findsOneWidget);
    expect(find.text('Undo'), findsOneWidget);
    expect(find.text('New'), findsOneWidget);

    await tester.tap(find.text('Undo'));
    await tester.pumpAndSettle();

    expect(find.text('New'), findsNWidgets(2));
  });

  testWidgets('switches language between English and Bangla without crashing', (
    tester,
  ) async {
    final repo = _FakeNoticeRepository(_sampleNotices());
    await _pumpNoticesApp(tester, repository: repo);
    await tester.pumpAndSettle();

    expect(find.text('Notices'), findsOneWidget);
    expect(find.text('Class rescheduled'), findsOneWidget);

    await tester.tap(find.byIcon(Icons.tune_rounded));
    await tester.pumpAndSettle();

    await tester.tap(find.text('বাংলা'));
    await tester.pumpAndSettle();

    expect(find.text('নোটিশসমূহ'), findsOneWidget);
    expect(find.text('ক্লাসের সময় পরিবর্তন'), findsOneWidget);

    await tester.tap(find.text('English'));
    await tester.pumpAndSettle();

    expect(find.text('Notices'), findsOneWidget);
    expect(find.text('Class rescheduled'), findsOneWidget);
  });
}
