import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:signalr_netcore/signalr_client.dart';

import '../../../core/config/env.dart';
import '../../../core/storage/token_storage.dart';
import '../../auth/application/auth_controller.dart';
import './notification_repository.dart';

/// Realtime SignalR cho thông báo: chỉ dùng để báo "có thay đổi", REST là nguồn đúng.
final notificationRealtimeProvider = Provider<void>((ref) {
  final signedIn = ref.watch(
    authControllerProvider.select((s) => s is AuthSignedIn ? s.user.id : null),
  );
  if (signedIn == null) return;

  final storage = ref.read(tokenStorageProvider);
  final origin = Env.apiBaseUrl.replaceFirst(
    RegExp(r'/api/v1$', caseSensitive: false),
    '',
  );
  final url = '$origin/hubs/notifications';

  final connection = HubConnectionBuilder()
      .withUrl(
        url,
        options: HttpConnectionOptions(
          accessTokenFactory: () async => await storage.readAccessToken() ?? '',
        ),
      )
      .withAutomaticReconnect(retryDelays: [0, 2000, 10000, 30000])
      .build();

  bool disposed = false;
  Timer? retry;
  late Future<void> Function() start;

  void update() {
    if (disposed) return;
    ref.invalidate(unreadNotificationCountProvider);
    ref.invalidate(notificationsProvider);
  }

  void schedule() {
    if (!disposed && retry == null) {
      retry = Timer(const Duration(seconds: 30), () {
        retry = null;
        start();
      });
    }
  }

  start = () async {
    if (disposed) return;
    try {
      await connection.start();
      update();
    } catch (_) {
      schedule();
    }
  };

  connection.on('ReceiveNotification', (_) => update());
  connection.onreconnected(({connectionId}) => update());
  connection.onclose(({error}) => schedule());

  ref.onDispose(() {
    disposed = true;
    retry?.cancel();
    connection.stop().catchError((_) {});
  });

  unawaited(start());
});
