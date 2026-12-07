import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'package:ai_storytelling_mobile/core/network/api_exception.dart';
import 'package:ai_storytelling_mobile/core/theme/tt_colors.dart';
import 'package:ai_storytelling_mobile/core/theme/tt_radius.dart';
import 'package:ai_storytelling_mobile/core/widgets/tt_button.dart';
import 'package:ai_storytelling_mobile/core/widgets/tt_confirm_dialog.dart';
import 'package:ai_storytelling_mobile/core/widgets/tt_text_field.dart';
import 'package:ai_storytelling_mobile/core/widgets/tt_toast.dart';
import 'package:ai_storytelling_mobile/features/account/data/account_repository.dart';
import 'package:ai_storytelling_mobile/features/auth/application/auth_controller.dart';

const _childStatusLabel = <String, String>{
  'Draft': 'Chưa kích hoạt',
  'Active': 'Đang hoạt động',
  'Suspended': 'Tạm dừng',
  'Archived': 'Đã lưu trữ',
};

/// Popup xoá tài khoản (giống web DeleteAccountSection): xem hồ sơ bé bị ảnh hưởng,
/// nhập mật khẩu, xác nhận rồi xoá và đăng xuất.
Future<void> showDeleteAccountDialog(BuildContext context, WidgetRef ref) {
  return showDialog<void>(
    context: context,
    builder: (_) => DeleteAccountDialog(rootContext: context, ref: ref),
  );
}

class DeleteAccountDialog extends StatefulWidget {
  const DeleteAccountDialog({
    super.key,
    required this.rootContext,
    required this.ref,
  });

  final BuildContext rootContext;
  final WidgetRef ref;

  @override
  State<DeleteAccountDialog> createState() => _DeleteAccountDialogState();
}

class _DeleteAccountDialogState extends State<DeleteAccountDialog> {
  final _password = TextEditingController();
  List<DeleteAccountChild>? _children; // null = đang kiểm tra tài khoản
  bool _confirmChildren = false;
  bool _busy = false;

  @override
  void initState() {
    super.initState();
    _password.addListener(() => setState(() {}));
    _loadPreview();
  }

  @override
  void dispose() {
    _password.dispose();
    super.dispose();
  }

  Future<void> _loadPreview() async {
    try {
      final list =
          await widget.ref.read(accountRepositoryProvider).deleteAccountPreview();
      if (mounted) setState(() => _children = list);
    } on ApiException catch (e) {
      _failPreview(e.message);
    } catch (_) {
      _failPreview('Không kiểm tra được tài khoản.');
    }
  }

  void _failPreview(String message) {
    if (!mounted) return;
    Navigator.of(context).pop();
    if (widget.rootContext.mounted) {
      showTtToast(widget.rootContext, message, type: TtToastType.error);
    }
  }

  bool get _hasChildren => (_children ?? const []).isNotEmpty;

  bool get _canDelete =>
      _children != null &&
      !_busy &&
      _password.text.isNotEmpty &&
      (!_hasChildren || _confirmChildren);

  Future<void> _delete() async {
    if (!_canDelete) return;
    final ok = await showConfirmDialog(
      context,
      title: 'Xoá tài khoản?',
      message: 'Thao tác này không hoàn tác được.',
      confirmLabel: 'Xoá',
      destructive: true,
    );
    if (!ok || !mounted) return;
    setState(() => _busy = true);
    try {
      await widget.ref.read(accountRepositoryProvider).deleteAccount(
            currentPassword: _password.text,
            deleteChildProfiles: _hasChildren && _confirmChildren,
          );
    } on ApiException catch (e) {
      _failDelete(e.message);
      return;
    } catch (_) {
      _failDelete('Không xoá được tài khoản.');
      return;
    }
    if (!mounted) return;
    Navigator.of(context).pop();
    if (widget.rootContext.mounted) {
      showTtToast(
        widget.rootContext,
        'Đã xoá tài khoản của bạn.',
        type: TtToastType.success,
      );
    }
    await widget.ref.read(authControllerProvider.notifier).logout();
  }

  void _failDelete(String message) {
    if (!mounted) return;
    setState(() => _busy = false);
    showTtToast(context, message, type: TtToastType.error);
  }

  @override
  Widget build(BuildContext context) {
    final tt = context.tt;
    final textTheme = Theme.of(context).textTheme;
    final children = _children;

    return Dialog(
      backgroundColor: tt.panel,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(TtRadius.xl),
        side: BorderSide(color: tt.line2, width: 1.5),
      ),
      child: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Text(
                'Xoá tài khoản',
                style: textTheme.titleMedium?.copyWith(color: tt.text),
              ),
              const SizedBox(height: 16),
              if (children == null)
                const Padding(
                  padding: EdgeInsets.symmetric(vertical: 24),
                  child: Center(child: CircularProgressIndicator()),
                )
              else ...[
                if (children.isNotEmpty) ...[
                  Text(
                    'Các hồ sơ bé sau sẽ bị xoá vĩnh viễn cùng tài khoản:',
                    style: textTheme.bodyMedium?.copyWith(color: tt.text),
                  ),
                  const SizedBox(height: 8),
                  for (final c in children)
                    Padding(
                      padding: const EdgeInsets.only(bottom: 4),
                      child: Text(
                        '• ${c.nickname} (${_childStatusLabel[c.status] ?? c.status})',
                        style: textTheme.bodyMedium?.copyWith(color: tt.muted),
                      ),
                    ),
                  const SizedBox(height: 8),
                  InkWell(
                    borderRadius: BorderRadius.circular(TtRadius.sm),
                    onTap: _busy
                        ? null
                        : () =>
                            setState(() => _confirmChildren = !_confirmChildren),
                    child: Row(
                      children: [
                        Checkbox(
                          value: _confirmChildren,
                          activeColor: tt.primary,
                          onChanged: _busy
                              ? null
                              : (v) =>
                                  setState(() => _confirmChildren = v ?? false),
                        ),
                        Expanded(
                          child: Text(
                            'Xoá cả ${children.length} hồ sơ bé',
                            style: textTheme.bodyMedium?.copyWith(color: tt.text),
                          ),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 16),
                ],
                TtTextField(
                  label: 'Mật khẩu hiện tại',
                  controller: _password,
                  obscure: true,
                  enabled: !_busy,
                  autofocus: true,
                  textInputAction: TextInputAction.done,
                  onSubmitted: (_) => _delete(),
                ),
                const SizedBox(height: 24),
                Row(
                  children: [
                    Expanded(
                      child: TtButton(
                        label: 'Huỷ',
                        variant: TtButtonVariant.secondary,
                        onPressed:
                            _busy ? null : () => Navigator.of(context).pop(),
                      ),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: TtButton(
                        label: 'Xoá',
                        icon: Icons.delete_rounded,
                        variant: TtButtonVariant.danger,
                        isLoading: _busy,
                        onPressed: _canDelete ? _delete : null,
                      ),
                    ),
                  ],
                ),
              ],
            ],
          ),
        ),
      ),
    );
  }
}
