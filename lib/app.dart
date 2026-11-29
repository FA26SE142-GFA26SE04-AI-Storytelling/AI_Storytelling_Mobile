import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:ai_storytelling_mobile/core/theme/app_theme.dart';
import 'package:ai_storytelling_mobile/core/router/app_router.dart';
import 'package:ai_storytelling_mobile/features/kid/data/kid_session_controller.dart';
import 'package:ai_storytelling_mobile/features/notifications/data/notification_realtime.dart';

/// Flutter web/desktop mặc định không cho kéo bằng chuột → danh sách ngang không cuộn được.
final appScrollBehavior = const MaterialScrollBehavior().copyWith(
  dragDevices: PointerDeviceKind.values.toSet(),
);

class TaleTaleApp extends ConsumerWidget {
  const TaleTaleApp({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final router = ref.watch(appRouterProvider);
    // Giữ kết nối thông báo realtime ở gốc: luôn có người nghe nên đăng xuất/đổi tài khoản là đóng/mở lại ngay.
    ref.watch(notificationRealtimeProvider);
    return MaterialApp.router(
      title: 'Taletale',
      debugShowCheckedModeBanner: false,
      // Luôn dùng theme sáng, không theo chế độ tối của máy.
      theme: AppTheme.light(),
      themeMode: ThemeMode.light,
      scrollBehavior: appScrollBehavior,
      routerConfig: router,
      // Mỗi lần chạm màn hình tính là bé còn đang dùng (phiên bé hết hạn sau 20 phút không hoạt động).
      builder: (context, child) => Listener(
        onPointerDown: (_) => ref.read(kidSessionProvider.notifier).touch(),
        // Android 15 vẽ tràn dưới thanh điều hướng của máy: chừa đáy cho mọi màn.
        child: ColoredBox(
          color: Theme.of(context).scaffoldBackgroundColor,
          child: SafeArea(
            top: false,
            left: false,
            right: false,
            child: child ?? const SizedBox.shrink(),
          ),
        ),
      ),
    );
  }
}
