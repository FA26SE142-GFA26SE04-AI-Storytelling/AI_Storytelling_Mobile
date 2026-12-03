import 'package:ai_storytelling_mobile/core/theme/app_theme.dart';
import 'package:ai_storytelling_mobile/features/kid/library/kid_story_popup.dart';
import 'package:ai_storytelling_mobile/models/child_reading_dto.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  Future<void> openPopup(
    WidgetTester tester,
    ChildStory story,
    void Function(KidStoryChoice? choice) onResult,
  ) async {
    await tester.pumpWidget(
      MaterialApp(
        theme: AppTheme.light(),
        home: Scaffold(
          body: Builder(
            builder: (context) => ElevatedButton(
              onPressed: () async {
                final choice = await showKidStoryPopup(context, story);
                onResult(choice);
              },
              child: const Text('Mở popup'),
            ),
          ),
        ),
      ),
    );
    await tester.tap(find.text('Mở popup'));
    await tester.pumpAndSettle();
  }

  testWidgets(
    'Đang đọc dở hiện Đọc từ đầu và Đọc tiếp, bấm Đọc từ đầu trả về fromStart',
    (tester) async {
      KidStoryChoice? result;
      var completed = false;
      const story = ChildStory(
        storyId: 1,
        title: 'Chú Ếch Con',
        source: 'library',
        inProgress: true,
        lastPage: 3,
        totalPages: 30,
        completionPercent: 40,
      );

      await openPopup(tester, story, (choice) {
        completed = true;
        result = choice;
      });

      expect(find.text('Đọc từ đầu'), findsOneWidget);
      expect(find.text('Đọc tiếp'), findsOneWidget);
      expect(find.text('Đọc truyện'), findsNothing);

      await tester.tap(find.text('Đọc từ đầu'));
      await tester.pumpAndSettle();

      expect(completed, isTrue);
      expect(result, KidStoryChoice.fromStart);
    },
  );

  testWidgets('Đang đọc dở bấm Đọc tiếp trả về continueReading', (
    tester,
  ) async {
    KidStoryChoice? result;
    var completed = false;
    const story = ChildStory(
      storyId: 2,
      title: 'Thỏ Và Rùa',
      source: 'library',
      inProgress: true,
    );

    await openPopup(tester, story, (choice) {
      completed = true;
      result = choice;
    });

    await tester.tap(find.text('Đọc tiếp'));
    await tester.pumpAndSettle();

    expect(completed, isTrue);
    expect(result, KidStoryChoice.continueReading);
  });

  testWidgets(
    'Chưa đọc dở hiện đúng 1 nút Đọc truyện, không có Đọc từ đầu, bấm trả về continueReading',
    (tester) async {
      KidStoryChoice? result;
      var completed = false;
      const story = ChildStory(
        storyId: 3,
        title: 'Cây Tre Trăm Đốt',
        source: 'library',
        inProgress: false,
      );

      await openPopup(tester, story, (choice) {
        completed = true;
        result = choice;
      });

      expect(find.text('Đọc truyện'), findsOneWidget);
      expect(find.text('Đọc từ đầu'), findsNothing);

      await tester.tap(find.text('Đọc truyện'));
      await tester.pumpAndSettle();

      expect(completed, isTrue);
      expect(result, KidStoryChoice.continueReading);
    },
  );

  testWidgets('completionPercent null thì không hiển thị text Hoàn thành', (
    tester,
  ) async {
    const story = ChildStory(
      storyId: 4,
      title: 'Sự Tích Dưa Hấu',
      source: 'library',
      completionPercent: null,
    );

    await openPopup(tester, story, (_) {});

    expect(find.textContaining('Hoàn thành'), findsNothing);
  });

  testWidgets('completionPercent 100 hiển thị text ⭐ Hoàn thành 100%', (
    tester,
  ) async {
    const story = ChildStory(
      storyId: 5,
      title: 'Tấm Cám',
      source: 'library',
      completionPercent: 100,
    );

    await openPopup(tester, story, (_) {});

    expect(find.text('⭐ Hoàn thành 100%'), findsOneWidget);
  });

  testWidgets(
    'inProgress true nhưng thiếu lastPage hoặc totalPages thì không hiện Trang',
    (tester) async {
      const story = ChildStory(
        storyId: 6,
        title: 'Sơn Tinh Thủy Tinh',
        source: 'library',
        inProgress: true,
        lastPage: null,
        totalPages: 30,
      );

      await openPopup(tester, story, (_) {});

      expect(find.textContaining(RegExp('^Trang')), findsNothing);
    },
  );

  testWidgets(
    'Hiện Trang 3/30 và không overflow trên màn hình nhỏ 320x640',
    (tester) async {
      tester.view.physicalSize = const Size(320, 640);
      tester.view.devicePixelRatio = 1.0;
      addTearDown(() {
        tester.view.resetPhysicalSize();
        tester.view.resetDevicePixelRatio();
      });

      const story = ChildStory(
        storyId: 7,
        title: 'Thánh Gióng',
        source: 'library',
        inProgress: true,
        lastPage: 3,
        totalPages: 30,
      );

      await openPopup(tester, story, (_) {});

      expect(find.text('Trang 3/30'), findsOneWidget);
      expect(tester.takeException(), isNull);
    },
  );

  testWidgets('Bấm nút đóng (Icons.close) trả về null', (tester) async {
    KidStoryChoice? result = KidStoryChoice.fromStart;
    var completed = false;
    const story = ChildStory(
      storyId: 8,
      title: 'Cô Bé Quàng Khăn Đỏ',
      source: 'library',
    );

    await openPopup(tester, story, (choice) {
      completed = true;
      result = choice;
    });

    await tester.tap(find.byIcon(Icons.close));
    await tester.pumpAndSettle();

    expect(completed, isTrue);
    expect(result, isNull);
  });

  testWidgets('Bấm ra ngoài dialog trả về null', (tester) async {
    KidStoryChoice? result = KidStoryChoice.continueReading;
    var completed = false;
    const story = ChildStory(
      storyId: 9,
      title: 'Nàng Tiên Ốc',
      source: 'library',
    );

    await openPopup(tester, story, (choice) {
      completed = true;
      result = choice;
    });

    await tester.tapAt(const Offset(5, 5));
    await tester.pumpAndSettle();

    expect(completed, isTrue);
    expect(result, isNull);
  });
}
