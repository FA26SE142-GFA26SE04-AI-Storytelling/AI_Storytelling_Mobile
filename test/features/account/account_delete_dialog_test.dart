import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:ai_storytelling_mobile/core/theme/app_theme.dart';
import 'package:ai_storytelling_mobile/features/account/data/account_repository.dart';
import 'package:ai_storytelling_mobile/features/account/presentation/account_delete_dialog.dart';

class _FakeRepo implements AccountRepository {
  _FakeRepo(this.children);

  final List<DeleteAccountChild> children;

  @override
  Future<List<DeleteAccountChild>> deleteAccountPreview() async => children;

  @override
  dynamic noSuchMethod(Invocation invocation) => throw UnimplementedError();
}

Future<void> _open(WidgetTester tester, List<DeleteAccountChild> children) async {
  await tester.pumpWidget(
    ProviderScope(
      overrides: [
        accountRepositoryProvider.overrideWithValue(_FakeRepo(children)),
      ],
      child: MaterialApp(
        theme: AppTheme.light(),
        home: Consumer(
          builder: (context, ref, _) => Scaffold(
            body: TextButton(
              onPressed: () => showDeleteAccountDialog(context, ref),
              child: const Text('mở'),
            ),
          ),
        ),
      ),
    ),
  );
  await tester.tap(find.text('mở'));
  await tester.pumpAndSettle();
}

void main() {
  testWidgets('Có hồ sơ bé: liệt kê, phải tick và nhập mật khẩu mới xoá được',
      (tester) async {
    await _open(tester, const [
      DeleteAccountChild(nickname: 'Bin', status: 'Active'),
    ]);

    expect(find.text('• Bin (Đang hoạt động)'), findsOneWidget);
    expect(find.text('Xoá cả 1 hồ sơ bé'), findsOneWidget);

    await tester.enterText(find.byType(TextField), 'matkhau123');
    await tester.pump();
    // Chưa tick: nút Xoá vẫn tắt, bấm không hiện hộp xác nhận.
    await tester.tap(find.text('Xoá').last);
    await tester.pump();
    expect(find.text('Xoá tài khoản?'), findsNothing);

    await tester.tap(find.text('Xoá cả 1 hồ sơ bé'));
    await tester.pump();
    await tester.tap(find.text('Xoá').last);
    await tester.pumpAndSettle();
    expect(find.text('Xoá tài khoản?'), findsOneWidget);
  });

  testWidgets('Không có hồ sơ bé: chỉ cần mật khẩu', (tester) async {
    await _open(tester, const []);

    expect(find.textContaining('Xoá cả'), findsNothing);
    await tester.enterText(find.byType(TextField), 'matkhau123');
    await tester.pump();
    await tester.tap(find.text('Xoá').last);
    await tester.pumpAndSettle();
    expect(find.text('Xoá tài khoản?'), findsOneWidget);
  });
}
