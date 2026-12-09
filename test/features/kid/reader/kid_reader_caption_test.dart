import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:ai_storytelling_mobile/core/theme/app_theme.dart';
import 'package:ai_storytelling_mobile/core/theme/tt_colors.dart';
import 'package:ai_storytelling_mobile/features/kid/reader/kid_reader_caption.dart';
import 'package:ai_storytelling_mobile/features/kid/reader/kid_reader_pages.dart';

void main() {
  // Giá trị mong đợi tính bằng captions.ts của web (node), không tính tay.
  group('splitCaptionChunks (port từ web)', () {
    List<(String, int, int)> run(String t, int m) => [
      for (final c in splitCaptionChunks(t, maxLen: m)) (c.text, c.start, c.end),
    ];

    test('tách theo câu', () {
      expect(run('Bé Na đi học. Mèo ăn cá.', 90), [
        ('Bé Na đi học.', 0, 13),
        ('Mèo ăn cá.', 14, 24),
      ]);
    });

    test('câu dài cắt ở dấu phẩy rồi ở khoảng trắng', () {
      expect(
        run(
          'Ngày xửa ngày xưa, có một chú thỏ nhỏ rất thích nhảy múa trong khu rừng xanh mát, và chú luôn vui vẻ.',
          60,
        ),
        [
          ('Ngày xửa ngày xưa,', 0, 18),
          ('có một chú thỏ nhỏ rất thích nhảy múa trong khu rừng xanh', 19, 76),
          ('mát, và chú luôn vui vẻ.', 77, 101),
        ],
      );
    });

    test('không có khoảng trắng thì cắt cứng theo maxLen', () {
      expect(run('aaaaaaaaaa', 4), [('aaaa', 0, 4), ('aaaa', 4, 8), ('aa', 8, 10)]);
    });

    test('tách ở dấu chấm lửng, xuống dòng; bỏ khoảng trắng hai đầu', () {
      expect(run('Một…\nHai ba bốn năm sáu bảy tám chín mười', 12), [
        ('Một…', 0, 4),
        ('Hai ba bốn', 5, 15),
        ('năm sáu bảy', 16, 27),
        ('tám chín', 28, 36),
        ('mười', 37, 41),
      ]);
      expect(run('  Xin chào!  Bạn khỏe không?  ', 90), [
        ('Xin chào!', 2, 11),
        ('Bạn khỏe không?', 13, 28),
      ]);
      expect(splitCaptionChunks('   '), isEmpty);
    });

    test('chunkAt', () {
      final ch = splitCaptionChunks('Bé Na đi học. Mèo ăn cá.');
      expect([0, 5, 13, 14, 15, 16, 24, 99].map((o) => chunkAt(ch, o)), [
        0, 0, 0, 1, 1, 1, 1, 1, //
      ]);
      expect(chunkAt(const [], 3), -1);
      expect(
        chunkAt(splitCaptionChunks('  Xin chào!  Bạn khỏe không?  '), 0),
        0,
      );
    });
  });

  group('KidCaptionStage', () {
    const text = 'Bé Na đi học. Mèo ăn cá.';
    const timings =
        '[{"word":"Bé","start":0,"end":0.3},{"word":"Na","start":0.4,"end":0.6},'
        '{"word":"đi","start":0.7,"end":0.8},{"word":"học.","start":0.9,"end":1.2},'
        '{"word":"Mèo","start":2.0,"end":2.3},{"word":"ăn","start":2.4,"end":2.6},'
        '{"word":"cá.","start":2.7,"end":3.0}]';

    Widget host(Widget child) => MaterialApp(
      theme: AppTheme.light(),
      home: Scaffold(body: Align(alignment: Alignment.bottomCenter, child: child)),
    );

    testWidgets('đang phát: đổi khúc theo vị trí giọng kể, chữ đang đọc tô vàng', (
      tester,
    ) async {
      final pos = StreamController<Duration>();
      addTearDown(pos.close);
      await tester.pumpWidget(
        host(
          KidCaptionStage(
            text: text,
            segment: (id: 1, start: 0, end: text.length, timings: timings),
            playing: true,
            position: pos.stream,
          ),
        ),
      );
      pos.add(const Duration(milliseconds: 450));
      await tester.pump(const Duration(milliseconds: 300));
      expect(find.text('Bé Na đi học.'), findsOneWidget);
      expect(find.text('Mèo ăn cá.'), findsNothing);

      // Chữ đang đọc ("Na") là span vàng.
      final rich = tester.widget<RichText>(find.byType(RichText).last);
      final spans = <TextSpan>[];
      void walk(InlineSpan s) {
        if (s is TextSpan) {
          if (s.text != null) spans.add(s);
          s.children?.forEach(walk);
        }
      }
      walk(rich.text);
      final gold = tester.element(find.byType(KidCaptionStage)).tt.gold;
      expect(
        spans.where((s) => s.style?.color == gold).map((s) => s.text),
        ['Na'],
      );

      pos.add(const Duration(milliseconds: 2500));
      await tester.pump(const Duration(milliseconds: 300));
      await tester.pump(const Duration(milliseconds: 300));
      expect(find.text('Mèo ăn cá.'), findsOneWidget);
      expect(find.text('Bé Na đi học.'), findsNothing);
    });

    testWidgets('không có mốc thời gian: ước lượng theo position/duration', (
      tester,
    ) async {
      final pos = StreamController<Duration>();
      addTearDown(pos.close);
      await tester.pumpWidget(
        host(
          KidCaptionStage(
            text: text,
            segment: (id: 1, start: 0, end: text.length, timings: null),
            playing: true,
            position: pos.stream,
            duration: () => const Duration(seconds: 10),
          ),
        ),
      );
      pos.add(const Duration(seconds: 1));
      await tester.pump(const Duration(milliseconds: 300));
      expect(find.text('Bé Na đi học.'), findsOneWidget);
      pos.add(const Duration(seconds: 9));
      await tester.pump(const Duration(milliseconds: 300));
      await tester.pump(const Duration(milliseconds: 300));
      expect(find.text('Mèo ăn cá.'), findsOneWidget);
    });

    testWidgets('không phát: chạm sang khúc kế, hết khúc thì sang trang kế', (
      tester,
    ) async {
      var nextPage = 0;
      await tester.pumpWidget(
        host(KidCaptionStage(text: text, onNextPage: () => nextPage++)),
      );
      expect(find.text('Bé Na đi học.'), findsOneWidget);
      await tester.tap(find.text('Bé Na đi học.'));
      await tester.pump(const Duration(milliseconds: 300));
      await tester.pump(const Duration(milliseconds: 300));
      expect(find.text('Mèo ăn cá.'), findsOneWidget);
      expect(nextPage, 0);
      await tester.tap(find.text('Mèo ăn cá.'));
      await tester.pump(const Duration(milliseconds: 300));
      expect(nextPage, 1);
    });

    testWidgets('đang phát thì chạm không đổi khúc (nhường cho thanh ẩn/hiện)', (
      tester,
    ) async {
      var nextPage = 0;
      await tester.pumpWidget(
        host(
          KidCaptionStage(
            text: text,
            segment: (id: 1, start: 0, end: text.length, timings: null),
            playing: true,
            onNextPage: () => nextPage++,
          ),
        ),
      );
      await tester.tap(find.text('Bé Na đi học.'));
      await tester.pump(const Duration(milliseconds: 300));
      expect(find.text('Bé Na đi học.'), findsOneWidget);
      expect(nextPage, 0);
    });

    testWidgets('điện thoại cỡ chữ 17, máy tính bảng 22', (tester) async {
      Future<double?> sizeAt(Size size) async {
        tester.view.devicePixelRatio = 1;
        tester.view.physicalSize = size;
        addTearDown(tester.view.reset);
        await tester.pumpWidget(host(const KidCaptionStage(text: text)));
        final span =
            tester.widget<RichText>(find.byType(RichText).last).text as TextSpan;
        return (span.children!.first as TextSpan).style?.fontSize;
      }

      expect(await sizeAt(const Size(844, 390)), 17);
      expect(await sizeAt(const Size(1280, 800)), 22);
    });
  });
}
