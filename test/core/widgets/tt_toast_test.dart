import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:ai_storytelling_mobile/core/theme/app_theme.dart';
import 'package:ai_storytelling_mobile/core/widgets/tt_toast.dart';

void main() {
  testWidgets('toast gọi từ trong popup form nổi trên popup, nằm trên bàn phím, tự ẩn', (tester) async {
    tester.view.physicalSize = const Size(390, 844);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.reset);
    await tester.pumpWidget(MaterialApp(
      theme: AppTheme.light(),
      home: Builder(
        builder: (context) => Scaffold(
          body: TextButton(
            onPressed: () => showDialog<void>(
              context: context,
              builder: (dialogContext) => AlertDialog(
                content: TextButton(
                  onPressed: () => showTtToast(dialogContext, 'Chưa lưu được, thử lại nhé', type: TtToastType.error),
                  child: const Text('Lưu'),
                ),
              ),
            ),
            child: const Text('Sửa'),
          ),
        ),
      ),
    ));
    await tester.tap(find.text('Sửa'));
    await tester.pumpAndSettle();
    // Bàn phím đang mở 300px.
    tester.view.viewInsets = const FakeViewPadding(bottom: 300);
    await tester.tap(find.text('Lưu'));
    await tester.pump(const Duration(milliseconds: 300));

    final toast = find.text('Chưa lưu được, thử lại nhé');
    expect(toast, findsOneWidget);
    // Không nằm trong cây của popup (SnackBar cũ nằm dưới lớp mờ của popup nên bị che).
    expect(find.ancestor(of: toast, matching: find.byType(AlertDialog)), findsNothing);
    final overlay = tester.state<OverlayState>(find.byType(Overlay).first);
    expect(find.descendant(of: find.byWidget(overlay.widget), matching: toast), findsOneWidget);
    expect(tester.getRect(toast).bottom, lessThan(844 - 300));
    expect(find.byType(AlertDialog), findsOneWidget);

    await tester.pump(const Duration(seconds: 5));
    expect(toast, findsNothing);
  });
}
