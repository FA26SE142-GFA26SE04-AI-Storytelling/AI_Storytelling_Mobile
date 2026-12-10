import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:image_picker/image_picker.dart';

import 'package:ai_storytelling_mobile/core/network/api_exception.dart';
import 'package:ai_storytelling_mobile/core/theme/tt_colors.dart';
import 'package:ai_storytelling_mobile/core/theme/tt_radius.dart';
import 'package:ai_storytelling_mobile/core/widgets/tt_confirm_dialog.dart';
import 'package:ai_storytelling_mobile/core/widgets/tt_network_image.dart';
import 'package:ai_storytelling_mobile/core/widgets/tt_toast.dart';
import 'package:ai_storytelling_mobile/features/account/data/account_repository.dart';
import 'package:ai_storytelling_mobile/features/auth/application/auth_controller.dart';
import 'package:ai_storytelling_mobile/features/auth/data/auth_models.dart';

/// Giống web: JPG/PNG/WebP, tối đa 2 MB.
const _maxAvatarBytes = 2 * 1024 * 1024;
const _extToMime = {
  'jpg': 'image/jpeg',
  'jpeg': 'image/jpeg',
  'png': 'image/png',
  'webp': 'image/webp',
};

enum _AvatarAction { gallery, camera, remove }

/// Ảnh đại diện bấm được: mở bảng chọn thư viện / chụp ảnh / gỡ ảnh, rồi gọi API.
class AccountAvatarEditor extends ConsumerStatefulWidget {
  const AccountAvatarEditor({super.key, required this.user, this.size = 56});

  final UserProfile user;
  final double size;

  @override
  ConsumerState<AccountAvatarEditor> createState() =>
      _AccountAvatarEditorState();
}

class _AccountAvatarEditorState extends ConsumerState<AccountAvatarEditor> {
  bool _busy = false;

  bool get _hasAvatar => (widget.user.avatarUrl ?? '').trim().isNotEmpty;

  Future<void> _open() async {
    if (_busy) return;
    final action = await showModalBottomSheet<_AvatarAction>(
      context: context,
      backgroundColor: Colors.transparent,
      constraints: const BoxConstraints(maxWidth: 720),
      builder: (_) => _AvatarSheet(hasAvatar: _hasAvatar),
    );
    if (action == null || !mounted) return;
    switch (action) {
      case _AvatarAction.gallery:
        await _pick(ImageSource.gallery);
      case _AvatarAction.camera:
        await _pick(ImageSource.camera);
      case _AvatarAction.remove:
        await _remove();
    }
  }

  Future<void> _pick(ImageSource source) async {
    final XFile? file;
    try {
      file = await ImagePicker().pickImage(
        source: source,
        maxWidth: 1024,
        maxHeight: 1024,
        imageQuality: 85,
      );
    } catch (_) {
      if (mounted) {
        showTtToast(
          context,
          source == ImageSource.camera
              ? 'Chưa mở được máy ảnh. Bạn kiểm tra quyền truy cập nhé.'
              : 'Chưa mở được thư viện ảnh. Bạn kiểm tra quyền truy cập nhé.',
          type: TtToastType.error,
        );
      }
      return;
    }
    if (file == null || !mounted) return; // người dùng huỷ chọn

    final name = file.name.isNotEmpty ? file.name : file.path;
    final ext = name.contains('.') ? name.split('.').last.toLowerCase() : '';
    final mime = _extToMime.containsValue(file.mimeType)
        ? file.mimeType!
        : _extToMime[ext];
    if (mime == null) {
      showTtToast(
        context,
        'Ảnh đại diện chỉ nhận JPG, PNG hoặc WebP.',
        type: TtToastType.error,
      );
      return;
    }

    final bytes = await file.readAsBytes();
    if (!mounted) return;
    if (bytes.length > _maxAvatarBytes) {
      showTtToast(
        context,
        'Ảnh đại diện phải nhỏ hơn 2 MB.',
        type: TtToastType.error,
      );
      return;
    }

    await _run(
      () => ref
          .read(accountRepositoryProvider)
          .uploadAvatar(
            bytes: bytes,
            filename: name.split(RegExp(r'[\\/]')).last,
            mimeType: mime,
          ),
      'Đã cập nhật ảnh đại diện.',
    );
  }

  Future<void> _remove() async {
    final ok = await showConfirmDialog(
      context,
      title: 'Gỡ ảnh đại diện?',
      message: 'Ảnh đại diện sẽ được thay bằng hình mặc định.',
      confirmLabel: 'Gỡ ảnh',
      destructive: true,
    );
    if (!ok || !mounted) return;
    await _run(
      () => ref.read(accountRepositoryProvider).removeAvatar(),
      'Đã gỡ ảnh đại diện.',
    );
  }

  Future<void> _run(
    Future<UserProfile> Function() call,
    String okMessage,
  ) async {
    setState(() => _busy = true);
    try {
      final updated = await call();
      ref.read(authControllerProvider.notifier).updateUser(updated);
      if (mounted) showTtToast(context, okMessage, type: TtToastType.success);
    } on ApiException catch (e) {
      if (mounted) showTtToast(context, e.message, type: TtToastType.error);
    } catch (_) {
      if (mounted) {
        showTtToast(
          context,
          'Chưa kết nối được máy chủ. Bạn thử lại sau ít phút nhé.',
          type: TtToastType.error,
        );
      }
    } finally {
      if (mounted) setState(() => _busy = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final tt = context.tt;
    final size = widget.size;

    return Semantics(
      button: true,
      label: 'Đổi ảnh đại diện',
      child: Tooltip(
        message: 'Đổi ảnh đại diện',
        child: InkWell(
          customBorder: const CircleBorder(),
          onTap: _busy ? null : _open,
          child: SizedBox(
            width: size + 8,
            height: size + 8, // vùng chạm lớn hơn ảnh một chút
            child: Stack(
              alignment: Alignment.center,
              children: [
                Container(
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    border: Border.all(color: tt.gold, width: 2.5),
                  ),
                  child: ClipOval(
                    child: TtNetworkImage(
                      url: widget.user.avatarUrl,
                      width: size,
                      height: size,
                      radius: BorderRadius.circular(size / 2),
                    ),
                  ),
                ),
                if (_busy)
                  Container(
                    width: size,
                    height: size,
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      color: Colors.black.withValues(alpha: 0.45),
                    ),
                    child: const Padding(
                      padding: EdgeInsets.all(14),
                      child: CircularProgressIndicator(
                        strokeWidth: 3,
                        color: Colors.white,
                      ),
                    ),
                  ),
                Positioned(
                  right: 0,
                  bottom: 0,
                  child: Container(
                    padding: const EdgeInsets.all(4),
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      color: tt.gold,
                      border: Border.all(color: tt.panel, width: 2),
                    ),
                    child: Icon(
                      Icons.photo_camera_rounded,
                      size: 14,
                      color: tt.goldDeep,
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _AvatarSheet extends StatelessWidget {
  const _AvatarSheet({required this.hasAvatar});

  final bool hasAvatar;

  @override
  Widget build(BuildContext context) {
    final tt = context.tt;
    final textTheme = Theme.of(context).textTheme;

    Widget tile(
      IconData icon,
      String label,
      _AvatarAction action, {
      bool danger = false,
    }) {
      final color = danger ? tt.danger : tt.text;
      return ListTile(
        minVerticalPadding: 14,
        leading: Icon(icon, color: danger ? tt.danger : tt.goldDeep),
        title: Text(
          label,
          style: textTheme.bodyLarge?.copyWith(
            color: color,
            fontWeight: FontWeight.w600,
          ),
        ),
        onTap: () => Navigator.of(context).pop(action),
      );
    }

    return SafeArea(
      child: Padding(
        padding: const EdgeInsets.fromLTRB(12, 0, 12, 12),
        child: Material(
          color: tt.panel,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(TtRadius.xl),
            side: BorderSide(color: tt.line2, width: 1.5),
          ),
          clipBehavior: Clip.antiAlias,
          child: Padding(
            padding: const EdgeInsets.symmetric(vertical: 8),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Padding(
                  padding: const EdgeInsets.fromLTRB(16, 8, 16, 4),
                  child: Align(
                    alignment: Alignment.centerLeft,
                    child: Text(
                      'Ảnh đại diện',
                      style: textTheme.titleMedium?.copyWith(color: tt.text),
                    ),
                  ),
                ),
                tile(
                  Icons.photo_library_rounded,
                  'Chọn từ thư viện',
                  _AvatarAction.gallery,
                ),
                tile(
                  Icons.photo_camera_rounded,
                  'Chụp ảnh',
                  _AvatarAction.camera,
                ),
                if (hasAvatar)
                  tile(
                    Icons.delete_rounded,
                    'Gỡ ảnh',
                    _AvatarAction.remove,
                    danger: true,
                  ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
