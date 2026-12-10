import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:ai_storytelling_mobile/core/network/api_exception.dart';
import 'package:ai_storytelling_mobile/core/theme/app_theme.dart';
import 'package:ai_storytelling_mobile/core/widgets/tt_button.dart';
import 'package:ai_storytelling_mobile/features/auth/data/auth_repository.dart';
import 'package:ai_storytelling_mobile/features/auth/presentation/login_screen.dart';
import 'package:ai_storytelling_mobile/features/auth/presentation/verify_email_screen.dart';
import 'package:go_router/go_router.dart';

import '../../support/fake_auth_repository.dart';

void main() {
  testWidgets('mất mạng hiện thông báo lỗi trên màn đăng nhập', (tester) async {
    tester.view.physicalSize = const Size(390, 844);
    tester.view.devicePixelRatio = 1.0;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);

    final fakeRepo = FakeAuthRepository()
      ..loginError = const ApiException(
        statusCode: 0,
        message: 'Không có kết nối mạng. Kiểm tra mạng rồi thử lại.',
      );

    await tester.pumpWidget(
      ProviderScope(
        overrides: [
          authRepositoryProvider.overrideWithValue(fakeRepo),
        ],
        child: MaterialApp(
          theme: AppTheme.light(),
          home: const LoginScreen(),
        ),
      ),
    );
    await tester.pumpAndSettle();

    await tester.enterText(find.byType(TextFormField).at(0), 'ph@example.com');
    await tester.enterText(find.byType(TextFormField).at(1), '12345678');

    await tester.tap(find.byType(TtButton).first);
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 500));

    expect(
      find.text('Không có kết nối mạng. Kiểm tra mạng rồi thử lại.'),
      findsOneWidget,
    );
  });

  testWidgets('tài khoản chưa xác thực email thì mở màn nhập mã, điền sẵn email',
      (tester) async {
    tester.view.physicalSize = const Size(390, 844);
    tester.view.devicePixelRatio = 1.0;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);

    final fakeRepo = FakeAuthRepository()
      ..loginError = const ApiException(
        statusCode: 403,
        message: 'Vui lòng xác thực email trước khi đăng nhập. Kiểm tra hộp thư của bạn để lấy mã xác thực.',
      );
    final router = GoRouter(initialLocation: '/login', routes: [
      GoRoute(path: '/login', builder: (_, _) => const LoginScreen()),
      GoRoute(
        path: '/verify-email',
        builder: (_, state) => VerifyEmailScreen(initialEmail: (state.extra as String?) ?? ''),
      ),
    ]);

    await tester.pumpWidget(
      ProviderScope(
        overrides: [authRepositoryProvider.overrideWithValue(fakeRepo)],
        child: MaterialApp.router(theme: AppTheme.light(), routerConfig: router),
      ),
    );
    await tester.pumpAndSettle();

    await tester.enterText(find.byType(TextFormField).at(0), 'ph@example.com');
    await tester.enterText(find.byType(TextFormField).at(1), '12345678');
    await tester.tap(find.widgetWithText(TtButton, 'Đăng nhập'));
    await tester.pumpAndSettle(const Duration(seconds: 5));

    expect(find.byType(VerifyEmailScreen), findsOneWidget);
    expect(find.widgetWithText(TextFormField, 'ph@example.com'), findsOneWidget);
  });
}
