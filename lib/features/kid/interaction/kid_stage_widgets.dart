import 'dart:convert';
import 'dart:math' as math;


import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';

import '../../../core/theme/tt_colors.dart';
import '../../../core/widgets/tt_network_image.dart';
import 'kid_world.dart';

/// Cỡ chữ dùng chung của "sân khấu tương tác" để mọi loại đồng bộ.
abstract final class KidStageText {
  static TextStyle question(TtColors tt) => TextStyle(
    fontFamily: 'Baloo2', fontSize: 26, fontWeight: FontWeight.w800, height: 1.2, color: tt.text,
  );
  static TextStyle card(TtColors tt) => TextStyle(
    fontFamily: 'Nunito', fontSize: 20, fontWeight: FontWeight.w700, height: 1.3, color: tt.text,
  );
  static TextStyle big(TtColors tt) => TextStyle(
    fontFamily: 'Nunito', fontSize: 24, fontWeight: FontWeight.w800, height: 1.45, color: tt.text,
  );
}

/// Trạng thái hiển thị của một thẻ đáp án: không bao giờ tô đỏ/hiện chữ "sai".
enum KidCardTone { idle, selected, ok, hint, star, dim }

/// [world]: đổi hình dáng/màu thẻ theo thế giới (cá, manh mối, cảnh diễn); null = thẻ chung.
/// Tông ok/chọn/gợi ý giữ nguyên màu cũ ở mọi thế giới.
BoxDecoration kidCardDecoration(TtColors tt, KidCardTone tone, {double radius = 20, KidWorld? world}) {
  var (Color bg, Color border) = switch (tone) {
    KidCardTone.ok => (tt.okInk.withValues(alpha: 0.16), tt.okInk),
    KidCardTone.selected => (tt.gold.withValues(alpha: 0.22), tt.goldDeep),
    KidCardTone.hint => (tt.gold.withValues(alpha: 0.12), tt.gold),
    KidCardTone.star => (tt.gold.withValues(alpha: 0.22), tt.gold),
    KidCardTone.dim || KidCardTone.idle => (tt.surface.withValues(alpha: 0.92), tt.line2),
  };
  var width = tone == KidCardTone.idle ? 2.5 : 3.5;
  var shape = BorderRadius.circular(radius);
  if (world != null) {
    if (tone == KidCardTone.idle || tone == KidCardTone.dim) {
      (bg, border) = switch (world) {
        KidWorld.pond => (Color.alphaBlend(tt.sky.withValues(alpha: 0.16), tt.paper).withValues(alpha: 0.94), tt.sky),
        KidWorld.detective => (tt.paper.withValues(alpha: 0.94), tt.line2),
        KidWorld.stage => (tt.paper.withValues(alpha: 0.94), tt.goldDeep),
      };
      width = 3;
    }
    shape = switch (world) {
      KidWorld.pond => BorderRadius.horizontal(left: Radius.circular(radius + 10), right: Radius.circular(radius * 0.6)),
      KidWorld.detective => BorderRadius.circular(6),
      KidWorld.stage => BorderRadius.circular(radius * 0.7),
    };
  }
  return BoxDecoration(
    color: bg,
    borderRadius: shape,
    border: Border.all(color: border, width: width),
    boxShadow: [BoxShadow(color: tt.text.withValues(alpha: 0.10), offset: const Offset(0, 4))],
  );
}

/// Đuôi cá (tam giác, đỉnh hướng vào thân) và tua rèm vỏ sò của thẻ theo thế giới.
class _CardOrnamentPainter extends CustomPainter {
  _CardOrnamentPainter(this.world, this.color);
  final KidWorld world;
  final Color color;

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()..color = color;
    if (world == KidWorld.pond) {
      canvas.drawPath(
        Path()..moveTo(0, size.height / 2)..lineTo(size.width, 0)..lineTo(size.width, size.height)..close(),
        paint,
      );
    } else {
      final n = (size.width / 14).floor().clamp(1, 60);
      final d = size.width / n;
      for (var i = 0; i < n; i++) {
        canvas.drawArc(Rect.fromLTWH(i * d, -size.height, d, size.height * 2), 0, math.pi, true, paint);
      }
    }
  }

  @override
  bool shouldRepaint(_CardOrnamentPainter old) => old.world != world || old.color != color;
}

/// Thẻ chạm được (chữ, có thể kèm hình) dùng cho mọi loại chọn đáp án.
class KidChoiceCard extends StatelessWidget {
  const KidChoiceCard({
    super.key,
    required this.label,
    this.imageUrl,
    this.showImage = false,
    this.tone = KidCardTone.idle,
    this.onTap,
    this.leading,
    this.imageHeight = 130,
    this.centered = false,
    this.labelStyle,
  });

  final String label;
  final String? imageUrl;
  /// true: luôn chừa ô hình (ảnh mặc định khi thiếu/lỗi).
  final bool showImage;
  final KidCardTone tone;
  final VoidCallback? onTap;
  final Widget? leading;
  final double imageHeight;
  final bool centered;
  final TextStyle? labelStyle;

  @override
  Widget build(BuildContext context) {
    final tt = context.tt;
    // Thẻ chữ hẹp (căn giữa) chỉ đổi màu viền, không chồng icon lên chữ.
    final icon = centered ? null : switch (tone) {
      KidCardTone.ok => Icon(Icons.check_circle_rounded, color: tt.okInk, size: 30),
      KidCardTone.star => Icon(Icons.star_rounded, color: tt.goldDeep, size: 30),
      _ => null,
    };
    final world = KidWorldScope.of(context);
    final deco = kidCardDecoration(tt, tone, world: world);
    final text = Text(label, textAlign: showImage || centered ? TextAlign.center : TextAlign.start, style: labelStyle ?? KidStageText.card(tt));
    // Cá: thẻ chữ chừa lề trái cho mắt, lề phải cho đuôi để không đè chữ. Thẻ có hình thì mắt/đuôi nằm cạnh hình
    // nên chữ dùng hết bề ngang (thẻ hẹp trên điện thoại nhỏ không bị bẻ chữ).
    final fish = world == KidWorld.pond && !showImage;
    final fishPad = fish ? const EdgeInsets.only(left: 16, right: 22) : EdgeInsets.zero;
    Widget body = showImage
        ? Column(mainAxisSize: MainAxisSize.min, crossAxisAlignment: CrossAxisAlignment.stretch, children: [
            SizedBox(height: imageHeight, child: TtNetworkImage(url: imageUrl, fit: BoxFit.cover, radius: BorderRadius.circular(14))),
            if (label.isNotEmpty) ...[const SizedBox(height: 8), Padding(padding: fishPad, child: text)],
          ])
        : Padding(
            padding: fishPad,
            child: Row(children: [
              if (leading != null) ...[leading!, const SizedBox(width: 12)],
              Expanded(child: text),
            ]),
          );
    // Vị trí mắt/đuôi: giữa thẻ chữ; thẻ có hình thì ngang giữa hình (padding trên 10 + nửa hình − nửa đuôi 11).
    Widget onSide(Widget w, {double? left, double? right}) => showImage
        ? Positioned(left: left, right: right, top: 10 + imageHeight / 2 - 11, child: w)
        : Positioned(left: left, right: right, top: 0, bottom: 0, child: Center(child: w));
    final ornament = switch (world) {
      KidWorld.pond => [
          onSide(Container(width: 8, height: 8, decoration: BoxDecoration(color: tt.text, shape: BoxShape.circle)), left: 10),
          onSide(
            CustomPaint(size: const Size(14, 22), painter: _CardOrnamentPainter(KidWorld.pond, tt.sky)),
            right: 2,
          ),
        ],
      KidWorld.detective => [
          Positioned(
            top: -6, left: 0, right: 0,
            child: Center(
              child: Container(
                width: 12, height: 12,
                decoration: BoxDecoration(color: tt.rose, shape: BoxShape.circle, border: Border.all(color: tt.goldDeep, width: 2)),
              ),
            ),
          ),
        ],
      KidWorld.stage => [
          Positioned(
            top: 0, left: 10, right: 10, height: 7,
            child: CustomPaint(painter: _CardOrnamentPainter(KidWorld.stage, tt.goldDeep.withValues(alpha: 0.75))),
          ),
        ],
      null => const <Widget>[],
    };
    body = Stack(clipBehavior: Clip.none, children: [
      Padding(
        padding: world == KidWorld.stage ? const EdgeInsets.fromLTRB(10, 16, 10, 10) : const EdgeInsets.all(10),
        child: body,
      ),
      ...ornament,
      if (icon != null) Positioned(top: 4, right: 4, child: icon.animate().scale(duration: 250.ms, curve: Curves.easeOutBack)),
    ]);
    Widget card = Opacity(
      opacity: tone == KidCardTone.dim ? 0.45 : 1,
      child: Semantics(
        button: onTap != null,
        child: Material(
          color: Colors.transparent,
          child: InkWell(
            borderRadius: deco.borderRadius as BorderRadius?,
            onTap: onTap,
            child: AnimatedContainer(
              duration: 200.ms,
              constraints: const BoxConstraints(minHeight: 72),
              // Chữ nằm giữa theo chiều dọc của thẻ (thẻ hẹp căn giữa cả ngang).
              alignment: showImage ? null : centered ? Alignment.center : Alignment.centerLeft,
              decoration: deco,
              child: body,
            ),
          ),
        ),
      ),
    );
    // Thẻ manh mối hơi nghiêng, xen kẽ trái/phải.
    if (world == KidWorld.detective) card = Transform.rotate(angle: (label.length.isEven ? 1 : -1) * math.pi / 180, child: card);
    return card;
  }
}

/// Lưới thẻ chia đều [columns] cột, chiều cao theo nội dung (không tràn chữ như GridView tỉ lệ cố định).
class KidGrid extends StatelessWidget {
  const KidGrid({super.key, required this.columns, required this.children, this.spacing = 14});
  final int columns;
  final List<Widget> children;
  final double spacing;

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(builder: (context, c) {
      final w = (c.maxWidth - spacing * (columns - 1)) / columns;
      return Wrap(
        spacing: spacing,
        runSpacing: spacing,
        alignment: WrapAlignment.center,
        children: [for (final child in children) SizedBox(width: w, child: child)],
      );
    });
  }
}

/// Tranh lớn giữa sân khấu, luôn có ảnh mặc định khi thiếu/lỗi.
class KidStagePicture extends StatelessWidget {
  const KidStagePicture({super.key, required this.url, this.overlay});
  final String? url;
  final Widget? overlay;

  static double heightOf(BuildContext context) {
    final h = MediaQuery.sizeOf(context).height;
    if (kidIsShort(context)) return (h * 0.45).clamp(120.0, 460.0);
    // Điện thoại nhỏ để dọc: tranh thấp lại để nút trả lời không bị đẩy khỏi màn.
    if (kidIsCompact(context)) return (h * 0.24).clamp(120.0, 460.0);
    return (h * 0.34).clamp(160.0, 460.0);
  }

  @override
  Widget build(BuildContext context) {
    final tt = context.tt;
    return Container(
      height: heightOf(context),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(24),
        border: Border.all(color: tt.gold, width: 3),
      ),
      child: Stack(fit: StackFit.expand, children: [
        TtWholeImage(url: url, radius: BorderRadius.circular(21)),
        ?overlay,
      ]),
    ).animate().fadeIn(duration: 300.ms).scale(begin: const Offset(0.97, 0.97), end: const Offset(1, 1));
  }
}

/// Mốc thời gian từng chữ `[{word, start, end}]` (giây), như parseWordTimings của web.
List<({String word, double start})> parseWordTimings(String? json) {
  if (json == null || json.trim().isEmpty) return const [];
  try {
    final raw = jsonDecode(json);
    if (raw is! List) return const [];
    return [
      for (final t in raw)
        if (t is Map && t['word'] is String && t['start'] is num)
          (word: t['word'] as String, start: (t['start'] as num).toDouble()),
    ];
  } catch (_) {
    return const [];
  }
}

/// Vị trí ký tự đã đọc tới (hết chữ đang đọc) theo mốc thời gian; -1 khi chưa tới chữ nào.
int litEndAt(String text, List<({String word, double start})> timings, double seconds) {
  var cursor = 0, lit = -1;
  for (final t in timings) {
    final at = text.indexOf(t.word, cursor);
    if (at < 0) continue;
    cursor = at + t.word.length;
    if (t.start <= seconds) lit = cursor;
  }
  return lit;
}

/// Chữ sáng dần theo giọng đọc khi [active]; không có mốc thì sáng cả câu một lần.
class KidKaraokeText extends StatelessWidget {
  const KidKaraokeText({
    super.key,
    required this.text,
    required this.active,
    required this.position,
    this.timings,
    this.style,
    this.textAlign = TextAlign.center,
    this.maxLines,
  });

  final String text;
  final bool active;
  final Stream<Duration> position;
  final String? timings;
  final TextStyle? style;
  final TextAlign textAlign;
  /// Quá số dòng thì cắt "…" (màn thấp).
  final int? maxLines;

  @override
  Widget build(BuildContext context) {
    final tt = context.tt;
    final base = style ?? KidStageText.big(tt);
    final lit = base.copyWith(color: tt.goldDeep, backgroundColor: tt.gold.withValues(alpha: 0.22));
    if (!active) return Text(text, style: base, textAlign: textAlign, maxLines: maxLines, overflow: maxLines == null ? null : TextOverflow.ellipsis);
    final parsed = parseWordTimings(timings);
    if (parsed.isEmpty) return Text(text, style: lit, textAlign: textAlign, maxLines: maxLines, overflow: maxLines == null ? null : TextOverflow.ellipsis);
    return StreamBuilder<Duration>(
      stream: position,
      builder: (context, snap) {
        final end = litEndAt(text, parsed, (snap.data ?? Duration.zero).inMilliseconds / 1000);
        if (end <= 0) return Text(text, style: base, textAlign: textAlign, maxLines: maxLines, overflow: maxLines == null ? null : TextOverflow.ellipsis);
        return Text.rich(
          TextSpan(children: [
            TextSpan(text: text.substring(0, end), style: lit),
            TextSpan(text: text.substring(end)),
          ]),
          style: base,
          textAlign: textAlign,
          maxLines: maxLines,
          overflow: maxLines == null ? null : TextOverflow.ellipsis,
        );
      },
    );
  }
}

/// Nút loa tròn nghe lại.
class KidSpeakerButton extends StatelessWidget {
  const KidSpeakerButton({super.key, required this.onPressed, this.tooltip = 'Nghe lại', this.size = 52});
  final VoidCallback? onPressed;
  final String tooltip;
  final double size;

  @override
  Widget build(BuildContext context) {
    final tt = context.tt;
    return Tooltip(
      message: tooltip,
      child: IconButton(
        onPressed: onPressed,
        icon: Icon(Icons.volume_up_rounded, size: size * 0.5),
        style: IconButton.styleFrom(
          backgroundColor: tt.gold,
          foregroundColor: TtColors.light.inkWarm,
          disabledBackgroundColor: tt.gold.withValues(alpha: 0.4),
          shape: const CircleBorder(),
          fixedSize: Size(size, size),
          minimumSize: Size(size, size),
          side: BorderSide(color: tt.goldDeep, width: 2),
        ),
      ),
    );
  }
}

/// Thẻ kéo được; chạm để chọn (cách thay thế cho kéo).
class KidDragCard<T extends Object> extends StatelessWidget {
  const KidDragCard({super.key, required this.data, required this.child, this.onTap, this.enabled = true});
  final T data;
  final Widget child;
  final VoidCallback? onTap;
  final bool enabled;

  @override
  Widget build(BuildContext context) {
    final tappable = GestureDetector(onTap: enabled ? onTap : null, child: child);
    if (!enabled) return tappable;
    return Draggable<T>(
      data: data,
      feedback: Material(
        color: Colors.transparent,
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 220),
          child: Transform.scale(scale: 1.06, child: child),
        ),
      ),
      childWhenDragging: Opacity(opacity: 0.3, child: child),
      child: tappable,
    );
  }
}

/// Ô thả nhận thẻ kéo hoặc chạm (sau khi đã chọn thẻ).
class KidDropSlot<T extends Object> extends StatelessWidget {
  const KidDropSlot({super.key, required this.builder, this.onAccept, this.onTap});
  final Widget Function(BuildContext context, bool hovering) builder;
  final void Function(T data)? onAccept;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    return DragTarget<T>(
      onWillAcceptWithDetails: (_) => onAccept != null,
      onAcceptWithDetails: (d) => onAccept?.call(d.data),
      builder: (context, candidates, _) => GestureDetector(
        behavior: HitTestBehavior.opaque,
        onTap: onTap,
        child: builder(context, candidates.isNotEmpty),
      ),
    );
  }
}

/// Lắc đầu nhẹ (chưa đúng) hoặc nhảy mừng (đúng); [nonce] đổi thì chạy lại.
Widget kidReact(Widget child, {required bool? happy, int nonce = 0}) {
  if (happy == null) return child;
  final key = ValueKey('react-$nonce-$happy');
  return happy
      ? child.animate(key: key).moveY(begin: 0, end: -18, duration: 220.ms, curve: Curves.easeOut)
          .then().moveY(begin: 0, end: 18, duration: 260.ms, curve: Curves.bounceOut)
      : child.animate(key: key).shakeX(hz: 3, amount: 6, duration: 500.ms);
}

/// ThoughtBubble: thẻ dạng bong bóng suy nghĩ (bo tròn + hai chấm nhỏ dẫn về nhân vật).
class KidThoughtBubble extends StatelessWidget {
  const KidThoughtBubble({super.key, required this.label, required this.tone, this.onTap});
  final String label;
  final KidCardTone tone;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    final tt = context.tt;
    final deco = kidCardDecoration(tt, tone, radius: 40, world: KidWorldScope.of(context));
    Widget dot(double size) => Container(
      width: size, height: size,
      decoration: BoxDecoration(color: deco.color, shape: BoxShape.circle, border: deco.border),
    );
    return Opacity(
      opacity: tone == KidCardTone.dim ? 0.45 : 1,
      child: GestureDetector(
        onTap: onTap,
        child: Column(crossAxisAlignment: CrossAxisAlignment.start, mainAxisSize: MainAxisSize.min, children: [
          Container(
            width: double.infinity,
            padding: const EdgeInsets.symmetric(horizontal: 22, vertical: 16),
            decoration: deco,
            child: Row(children: [
              Icon(Icons.cloud_rounded, color: tt.goldDeep, size: 28),
              const SizedBox(width: 10),
              Expanded(child: Text(label, style: KidStageText.card(tt))),
              if (tone == KidCardTone.ok) Icon(Icons.check_circle_rounded, color: tt.okInk, size: 28),
            ]),
          ),
          Padding(padding: const EdgeInsets.only(left: 28, top: 4), child: dot(14)),
          Padding(padding: const EdgeInsets.only(left: 18, top: 2), child: dot(9)),
        ]),
      ),
    );
  }
}

/// Khung lời giải thích (đọc to được), dùng khi đúng hoặc khi lộ đáp án.
class KidExplainPanel extends StatelessWidget {
  const KidExplainPanel({super.key, required this.text, this.onListen, this.icon = Icons.lightbulb_rounded, this.color});
  final String text;
  final VoidCallback? onListen;
  final IconData icon;
  final Color? color;

  @override
  Widget build(BuildContext context) {
    final tt = context.tt;
    final c = color ?? tt.gold;
    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: c.withValues(alpha: 0.16),
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: c, width: 2.5),
      ),
      child: Row(children: [
        Icon(icon, color: tt.goldDeep, size: 30),
        const SizedBox(width: 10),
        Expanded(child: Text(text, style: KidStageText.card(tt))),
        if (onListen != null) KidSpeakerButton(onPressed: onListen, size: 44),
      ]),
    ).animate().fadeIn(duration: 300.ms).slideY(begin: 0.15, end: 0);
  }
}

/// Đoạn chữ có tô các vùng [marks] (manh mối, đoạn gốc); vị trí ký tự [start, end).
class KidMarkedText extends StatelessWidget {
  const KidMarkedText({super.key, required this.text, required this.marks, this.style});
  final String text;
  final List<({int start, int end})> marks;
  final TextStyle? style;

  @override
  Widget build(BuildContext context) {
    final tt = context.tt;
    final sorted = [
      for (final m in marks)
        if (m.start >= 0 && m.end <= text.length && m.start < m.end) m,
    ]..sort((a, b) => a.start.compareTo(b.start));
    final spans = <InlineSpan>[];
    var pos = 0;
    for (final m in sorted) {
      if (m.start < pos) continue;
      if (m.start > pos) spans.add(TextSpan(text: text.substring(pos, m.start)));
      spans.add(TextSpan(
        text: text.substring(m.start, m.end),
        style: TextStyle(backgroundColor: tt.gold.withValues(alpha: 0.55), color: tt.inkWarm, fontWeight: FontWeight.w800),
      ));
      pos = m.end;
    }
    if (pos < text.length) spans.add(TextSpan(text: text.substring(pos)));
    return Text.rich(TextSpan(children: spans), style: style ?? KidStageText.card(tt));
  }
}

/// Cảm xúc của ThoughtBubble (danh sách ThoughtEmotions của Backend) → biểu cảm hiện trên tranh.
String kidEmotionEmoji(String? emotion) => switch ((emotion ?? '').trim().toLowerCase()) {
  'vui' => '😊',
  'buồn' => '😢',
  'sợ' => '😨',
  'ngạc nhiên' => '😮',
  'giận' => '😠',
  'lo lắng' => '😟',
  'tự hào' => '😌',
  'háo hức' => '🤩',
  _ => '💭',
};

/// Điện thoại xoay ngang (màn thấp): sân khấu chuyển sang bố cục gọn, phản hồi ở cột phải.
bool kidIsShort(BuildContext context) {
  final s = MediaQuery.sizeOf(context);
  return s.width > s.height && s.height < 500;
}

/// Điện thoại nhỏ để dọc (iPhone SE, Android 360x640…): thu gọn đầu/đáy sân khấu và cho phần chơi tự thu vừa màn.
bool kidIsCompact(BuildContext context) {
  final s = MediaQuery.sizeOf(context);
  return s.height < 700 && !kidIsShort(context);
}
