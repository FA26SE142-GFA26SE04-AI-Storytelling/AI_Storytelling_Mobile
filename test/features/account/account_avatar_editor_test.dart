import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:ai_storytelling_mobile/core/theme/app_theme.dart';
import 'package:ai_storytelling_mobile/features/account/data/account_repository.dart';
import 'package:ai_storytelling_mobile/features/account/presentation/account_avatar_editor.dart';
import 'package:ai_storytelling_mobile/features/auth/application/auth_controller.dart';
import 'package:ai_storytelling_mobile/features/auth/data/auth_models.dart';

UserProfile _user(String? avatarUrl) => UserProfile(
      id: 1,
      username: 'an',
      email: 'an@example.com',
      fullName: 'An',
      role: 'User',
      status: 'Active',
      avatarUrl: avatarUrl,
    );

class _FakeRepo implements AccountRepository {
  int removeCalls = 0;

  @override
  Future<UserProfile> removeAvatar() async {
    removeCalls++;
    return _user(null);
  }

  @override
  dynamic noSuchMethod(Invocation invocation) => throw UnimplementedError();
}

class _FakeAuth extends AuthController {
  _FakeAuth(this.initial);

  final UserProfile initial;

  @override
  AuthState build() => AuthSignedIn(initial);
}

Future<_FakeRepo> _pump(WidgetTester tester, UserProfile user) async {
  final repo = _FakeRepo();
  await tester.pumpWidget(
    ProviderScope(
      overrides: [
        accountRepositoryProvider.overrideWithValue(repo),
        authControllerProvider.overrideWith(() => _FakeAuth(user)),
      ],
      child: MaterialApp(
        theme: AppTheme.light(),
        home: Scaffold(
          body: Center(
            child: Consumer(
              builder: (_, ref, _) {
                final s = ref.watch(authControllerProvider);
                return AccountAvatarEditor(
                  user: s is AuthSignedIn ? s.user : user,
                );
              },
            ),
          ),
        ),
      ),
    ),
  );
  return repo;
}

void main() {
  testWidgets('Bấm avatar mở bảng chọn; chưa có ảnh thì không có Gỡ ảnh',
      (tester) async {
    await _pump(tester, _user(null));
    await tester.tap(find.byTooltip('Đổi ảnh đại diện'));
    await tester.pumpAndSettle();

    expect(find.text('Chọn từ thư viện'), findsOneWidget);
    expect(find.text('Chụp ảnh'), findsOneWidget);
    expect(find.text('Gỡ ảnh'), findsNothing);
  });

  testWidgets('Có ảnh: Gỡ ảnh -> xác nhận -> gọi removeAvatar và cập nhật user',
      (tester) async {
    final repo = await _pump(tester, _user('https://x.test/a.png'));
    await tester.tap(find.byTooltip('Đổi ảnh đại diện'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Gỡ ảnh'));
    await tester.pumpAndSettle();

    // Popup xác nhận, chưa gọi API.
    expect(find.text('Gỡ ảnh đại diện?'), findsOneWidget);
    expect(repo.removeCalls, 0);

    await tester.tap(find.text('Gỡ ảnh'));
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 500));

    expect(repo.removeCalls, 1);
    final container = ProviderScope.containerOf(
      tester.element(find.byType(AccountAvatarEditor)),
    );
    final state = container.read(authControllerProvider) as AuthSignedIn;
    expect(state.user.avatarUrl, isNull);
    expect(find.text('Đã gỡ ảnh đại diện.'), findsOneWidget);
    await tester.pumpAndSettle(const Duration(seconds: 6));
  });

  testWidgets('Huỷ xác nhận thì không gọi removeAvatar', (tester) async {
    final repo = await _pump(tester, _user('https://x.test/a.png'));
    await tester.tap(find.byTooltip('Đổi ảnh đại diện'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Gỡ ảnh'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Huỷ'));
    await tester.pumpAndSettle();

    expect(repo.removeCalls, 0);
  });
}
