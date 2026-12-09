import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';

import '../../../core/theme/tt_colors.dart';
import '../../../core/widgets/tt_network_image.dart';
import '../../../models/child_interaction_dto.dart';
import 'kid_stage.dart';
import 'kid_stage_widgets.dart';

/// PictureSearch (tuổi 7): chạm vào vật trong tranh. Gửi x,y 0–1 theo khung ẢNH THỰC (HotspotBox của Backend
/// tính theo tranh hiển thị, gốc trái-trên). Chưa đúng: gợi ý, chọn lại 1 lần; hết lượt: khung vật đúng nhấp nháy.
/// Tranh không có hoặc không tải được thì không tìm được: ếch nói một câu rồi cho đọc tiếp (không gửi câu trả lời).
class KidInteractionPictureSearchBody extends StatefulWidget {
  const KidInteractionPictureSearchBody({super.key, required this.stage});
  final KidStage stage;

  @override
  State<KidInteractionPictureSearchBody> createState() => _KidInteractionPictureSearchBodyState();
}

class _KidInteractionPictureSearchBodyState extends State<KidInteractionPictureSearchBody> {
  Offset? _tap;
  KidStage get _s => widget.stage;

  void _onTap(Offset rel) {
    if (_s.busy || _s.done) return;
    setState(() => _tap = rel);
    _s.submit(ListeningAttemptRequest(x: rel.dx, y: rel.dy));
  }

  void _onBroken() {
    if (_s.done) return;
    _s.say('Tranh chưa hiện được rồi. Mình đọc tiếp truyện nhé!');
    _s.finish();
  }

  @override
  Widget build(BuildContext context) {
    final tt = context.tt;
    final r = _s.result;
    final target = _s.interaction.searchTarget?.trim() ?? '';
    return Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
      if (target.isNotEmpty)
        Center(
          child: Container(
            margin: const EdgeInsets.only(bottom: 12),
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
            decoration: BoxDecoration(
              color: tt.gold.withValues(alpha: 0.25),
              borderRadius: BorderRadius.circular(999),
              border: Border.all(color: tt.goldDeep, width: 2),
            ),
            child: Row(mainAxisSize: MainAxisSize.min, children: [
              Icon(Icons.search_rounded, color: tt.goldDeep, size: 28),
              const SizedBox(width: 8),
              Flexible(child: Text(target, style: KidStageText.card(tt))),
            ]),
          ),
        ),
      KidTapPicture(
        url: _s.interaction.searchImageUrl,
        maxHeight: (MediaQuery.sizeOf(context).height * (kidIsShort(context) ? 0.45 : 0.55)).clamp(kidIsShort(context) ? 120.0 : 220.0, 620.0),
        onTap: _s.busy || _s.done ? null : _onTap,
        onBroken: _onBroken,
        marks: [
          if (_tap != null && r != null) KidPictureMark.point(_tap!, ok: r.matched == true),
          if (r?.revealHotspot != null) KidPictureMark.box(r!.revealHotspot!),
        ],
      ),
    ]);
  }
}

/// Dấu vẽ trên tranh: điểm bé chạm hoặc khung vật đúng (0–1 theo ảnh).
class KidPictureMark {
  const KidPictureMark.point(this.at, {this.ok = false}) : box = null;
  const KidPictureMark.box(this.box) : at = null, ok = true;
  final Offset? at;
  final ListeningHotspot? box;
  final bool ok;
}

/// Tranh giữ đúng tỉ lệ ảnh để toạ độ chạm 0–1 khớp ảnh thật; ảnh mặc định khi lỗi.
class KidTapPicture extends StatefulWidget {
  const KidTapPicture({super.key, required this.url, required this.maxHeight, this.onTap, this.marks = const [], this.ratio, this.onBroken});
  final String? url;
  final double maxHeight;
  final void Function(Offset relative)? onTap;
  final List<KidPictureMark> marks;
  /// Tỉ lệ ảnh đã biết (bỏ qua bước đo ảnh), dùng cho test.
  final double? ratio;
  /// Tranh không có đường dẫn hoặc tải lỗi (trò cần tranh thật thì bỏ qua).
  final VoidCallback? onBroken;

  @override
  State<KidTapPicture> createState() => _KidTapPictureState();
}

class _KidTapPictureState extends State<KidTapPicture> {
  late double _ratio = widget.ratio ?? 4 / 3;
  // Chưa tải xong ảnh thì chưa biết tỉ lệ thật: chưa nhận chạm để toạ độ không lệch.
  late bool _loaded = widget.ratio != null || splitCover(widget.url).src.isEmpty;
  ImageStream? _stream;
  late final _listener = ImageStreamListener((info, _) {
    if (mounted) {
      setState(() {
        _ratio = info.image.width / info.image.height;
        _loaded = true;
      });
    }
  }, onError: (_, _) {
    // Ảnh lỗi: hiện ảnh mặc định; trò không chơi được trên ảnh mặc định thì tự xử lý qua onBroken.
    if (mounted) setState(() => _loaded = true);
    widget.onBroken?.call();
  });

  String get _src => splitCover(widget.url).src;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    _resolve();
  }

  @override
  void didUpdateWidget(covariant KidTapPicture old) {
    super.didUpdateWidget(old);
    if (old.url != widget.url) _resolve();
  }

  void _resolve() {
    _stream?.removeListener(_listener);
    _stream = null;
    if (_src.isEmpty && widget.ratio == null && widget.onBroken != null) {
      WidgetsBinding.instance.addPostFrameCallback((_) { if (mounted) widget.onBroken!(); });
    }
    if (_src.isEmpty || widget.ratio != null) return;
    _stream = NetworkImage(_src).resolve(createLocalImageConfiguration(context))..addListener(_listener);
  }

  @override
  void dispose() {
    _stream?.removeListener(_listener);
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final tt = context.tt;
    return Center(
      child: ConstrainedBox(
        constraints: BoxConstraints(maxHeight: widget.maxHeight),
        child: AspectRatio(
          aspectRatio: _ratio,
          child: LayoutBuilder(builder: (context, c) {
            final size = c.biggest;
            return GestureDetector(
              behavior: HitTestBehavior.opaque,
              onTapUp: widget.onTap == null || !_loaded ? null : (d) => widget.onTap!(Offset(
                (d.localPosition.dx / size.width).clamp(0.0, 1.0),
                (d.localPosition.dy / size.height).clamp(0.0, 1.0),
              )),
              child: Container(
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(22),
                  border: Border.all(color: tt.gold, width: 3),
                ),
                child: ClipRRect(
                  borderRadius: BorderRadius.circular(19),
                  child: Stack(fit: StackFit.expand, children: [
                    TtNetworkImage(url: _src, fit: BoxFit.fill, radius: BorderRadius.zero),
                    for (final m in widget.marks) _mark(m, size, tt),
                  ]),
                ),
              ),
            );
          }),
        ),
      ),
    );
  }

  Widget _mark(KidPictureMark m, Size size, TtColors tt) {
    if (m.box != null) {
      final b = m.box!;
      return Positioned(
        left: b.x * size.width, top: b.y * size.height, width: b.w * size.width, height: b.h * size.height,
        child: IgnorePointer(
          child: Container(
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(14),
              border: Border.all(color: tt.gold, width: 5),
              color: tt.gold.withValues(alpha: 0.18),
            ),
          ).animate(onPlay: (c) => c.repeat(reverse: true)).fade(begin: 0.35, end: 1, duration: 450.ms),
        ),
      );
    }
    const d = 56.0;
    final color = m.ok ? tt.okInk : tt.gold;
    return Positioned(
      left: m.at!.dx * size.width - d / 2, top: m.at!.dy * size.height - d / 2, width: d, height: d,
      child: IgnorePointer(
        child: Container(
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            border: Border.all(color: color, width: 5),
            color: color.withValues(alpha: 0.25),
          ),
        ).animate().scale(begin: const Offset(0.4, 0.4), end: const Offset(1, 1), duration: 250.ms, curve: Curves.easeOutBack),
      ),
    );
  }
}
