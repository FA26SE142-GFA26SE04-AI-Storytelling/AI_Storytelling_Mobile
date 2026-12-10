import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';

import '../../../core/theme/tt_colors.dart';
import '../../../core/widgets/kid_panel.dart';
import '../../../core/widgets/tt_frog.dart';
import 'kid_stage.dart';
import 'kid_stage_widgets.dart';
import 'kid_world.dart';

/// Đầu sân khấu: ếch + câu hỏi to (sáng theo giọng đọc) + loa nghe lại + nút X (Để sau).
/// Có thế giới ([KidWorldScope]): thêm huy hiệu thế giới, câu hỏi nằm trong bong bóng lời nói của ếch.
/// Không chia màn cho phản hồi: lời phản hồi ([note]) thay câu hỏi trong bong bóng (ếch nói với bé),
/// xong ([done]) thì nút X đổi thành "Đọc tiếp".
class KidInteractionPromptArea extends StatelessWidget {
  const KidInteractionPromptArea({
    super.key,
    required this.mood,
    required this.prompt,
    required this.onReplay,
    required this.onClose,
    required this.active,
    required this.position,
    this.timings,
    this.note,
    this.noteTone = KidNoteTone.hint,
    this.done = false,
  });

  final TtFrogMood mood;
  final String prompt;
  final VoidCallback? onReplay;
  /// X khi chưa xong (bỏ qua câu), "Đọc tiếp" khi xong: cả hai đều đóng và đọc tiếp.
  final VoidCallback onClose;
  final bool active;
  final Stream<Duration> position;
  final String? timings;
  final String? note;
  final KidNoteTone noteTone;
  final bool done;

  @override
  Widget build(BuildContext context) {
    final tt = context.tt;
    final size = MediaQuery.sizeOf(context);
    final compact = size.height < 700;
    final world = KidWorldScope.of(context);
    final speaker = onReplay != null ? KidSpeakerButton(onPressed: onReplay) : null;
    final Widget close = done
        ? KidBtn3D(label: 'Đọc tiếp', icon: Icons.arrow_forward_rounded, color: tt.primary, onPressed: onClose)
            .animate()
            .fadeIn(duration: 250.ms)
            .scale(begin: const Offset(0.8, 0.8), end: const Offset(1, 1), curve: Curves.easeOutBack)
        : IconButton(
            tooltip: 'Để sau',
            iconSize: 30,
            onPressed: onClose,
            icon: const Icon(Icons.close_rounded),
          );
    final (IconData noteIcon, Color noteInk) = switch (noteTone) {
      KidNoteTone.ok => (Icons.check_circle_rounded, tt.okInk),
      KidNoteTone.star => (Icons.star_rounded, tt.goldDeep),
      KidNoteTone.hint => (Icons.lightbulb_rounded, tt.goldDeep),
    };
    final border = note == null ? tt.goldDeep : noteInk;
    TextStyle question(double fontSize) => KidStageText.question(tt).copyWith(fontSize: fontSize);
    // Câu hỏi (sáng theo giọng đọc), hoặc lời phản hồi thay vào chỗ đó.
    Widget karaoke(double fontSize, {int? maxLines}) => AnimatedSwitcher(
      duration: 250.ms,
      child: note == null
          ? KidKaraokeText(
              key: const ValueKey('prompt'),
              maxLines: maxLines,
              text: prompt,
              active: active,
              position: position,
              timings: timings,
              textAlign: TextAlign.start,
              style: question(fontSize),
            )
          : Row(key: ValueKey('note-$note-$noteTone'), children: [
              Icon(noteIcon, color: noteInk, size: fontSize + 8),
              const SizedBox(width: 8),
              Expanded(
                child: Text(
                  note!,
                  maxLines: maxLines == null ? null : maxLines + 1,
                  overflow: maxLines == null ? null : TextOverflow.ellipsis,
                  style: question(fontSize),
                ),
              ),
            ]),
    );

    // Xoay ngang (màn thấp): một hàng gọn, chừa mép trên 10 cho mái của thế giới sân khấu / câu cá.
    if (kidIsShort(context)) {
      final topPad = world == KidWorld.stage || world == KidWorld.pond ? 10.0 : 4.0;
      final shortSpeaker = onReplay != null ? KidSpeakerButton(onPressed: onReplay, size: 48) : null;
      final text = karaoke(20, maxLines: 2);
      return Padding(
        padding: EdgeInsets.fromLTRB(12, topPad, 6, 4),
        child: Row(crossAxisAlignment: CrossAxisAlignment.center, children: [
          TtFrog(key: ValueKey(mood), mood: mood, size: 40),
          SizedBox(width: world == null ? 10 : 16),
          Expanded(child: world == null ? text : _SpeechBubble(tailUp: false, compact: true, border: border, child: text)),
          if (world != null) ...[
            const SizedBox(width: 8),
            // Thiếu chỗ thì huy hiệu tự thu nhỏ.
            Flexible(flex: 0, child: FittedBox(fit: BoxFit.scaleDown, child: KidWorldBadge(world: world))),
          ],
          const SizedBox(width: 6),
          ?shortSpeaker,
          close,
        ]),
      );
    }

    if (world == null) {
      return Padding(
        padding: const EdgeInsets.fromLTRB(12, 6, 6, 6),
        child: Row(crossAxisAlignment: CrossAxisAlignment.center, children: [
          TtFrog(key: ValueKey(mood), mood: mood, size: compact ? 56 : 72),
          const SizedBox(width: 10),
          Expanded(child: karaoke(compact ? 19 : 26)),
          const SizedBox(width: 8),
          ?speaker,
          close,
        ]),
      );
    }

    // Chừa mép trên cho mái thủy đình và phần đầu ếch nhô lên khi nhún.
    final top = world == KidWorld.stage ? 18.0 : compact ? 8.0 : 14.0;
    if (size.width < 600) {
      return Padding(
        padding: EdgeInsets.fromLTRB(12, top, 6, compact ? 4 : 6),
        child: Column(mainAxisSize: MainAxisSize.min, children: [
          Row(children: [
            TtFrog(key: ValueKey(mood), mood: mood, size: compact ? 40 : 48),
            const SizedBox(width: 10),
            // Màn rất hẹp: huy hiệu thu nhỏ lại thay vì đẩy loa/nút đóng ra ngoài.
            Expanded(
              child: Align(
                alignment: Alignment.centerLeft,
                child: FittedBox(fit: BoxFit.scaleDown, child: KidWorldBadge(world: world)),
              ),
            ),
            ?speaker,
            close,
          ]),
          SizedBox(height: compact ? 8 : 12),
          Padding(
            padding: const EdgeInsets.only(right: 6),
            child: _SpeechBubble(tailUp: true, compact: compact, border: border, child: karaoke(compact ? 19 : 22)),
          ),
        ]),
      );
    }
    return Padding(
      padding: EdgeInsets.fromLTRB(12, top, 6, 6),
      child: Row(crossAxisAlignment: CrossAxisAlignment.center, children: [
        TtFrog(key: ValueKey(mood), mood: mood, size: compact ? 56 : 72),
        const SizedBox(width: 18),
        Expanded(child: _SpeechBubble(tailUp: false, border: border, child: karaoke(compact ? 22 : 26))),
        const SizedBox(width: 10),
        KidWorldBadge(world: world),
        const SizedBox(width: 6),
        ?speaker,
        close,
      ]),
    );
  }
}

/// Bong bóng lời nói: nền paper, viền 3px ([border]: goldDeep khi hỏi, xanh khi khen), bo 22,
/// đuôi tam giác chỉ về ếch (lên hoặc sang trái).
class _SpeechBubble extends StatelessWidget {
  const _SpeechBubble({required this.child, required this.tailUp, required this.border, this.compact = false});
  final Widget child;
  final bool tailUp;
  final Color border;
  final bool compact;

  @override
  Widget build(BuildContext context) {
    final tt = context.tt;
    return Stack(clipBehavior: Clip.none, children: [
      AnimatedContainer(
        duration: 250.ms,
        width: double.infinity,
        padding: EdgeInsets.symmetric(horizontal: 16, vertical: compact ? 4 : 10),
        decoration: BoxDecoration(
          color: tt.paper,
          borderRadius: BorderRadius.circular(22),
          border: Border.all(color: border, width: 3),
        ),
        child: child,
      ),
      // Đáy tam giác đè lên viền bong bóng để liền nét.
      if (tailUp)
        Positioned(
          top: -11, left: 20,
          child: CustomPaint(size: const Size(22, 14), painter: _TailPainter(tt.paper, border, up: true)),
        )
      else
        Positioned(
          left: -11, top: 18,
          child: CustomPaint(size: const Size(14, 22), painter: _TailPainter(tt.paper, border, up: false)),
        ),
    ]);
  }
}

class _TailPainter extends CustomPainter {
  _TailPainter(this.fill, this.stroke, {required this.up});
  final Color fill;
  final Color stroke;
  final bool up;

  @override
  void paint(Canvas canvas, Size size) {
    final w = size.width, h = size.height;
    final (a, apex, b) = up
        ? (Offset(0, h), Offset(w / 2, 0), Offset(w, h))
        : (Offset(w, 0), Offset(0, h / 2), Offset(w, h));
    canvas.drawPath(Path()..moveTo(a.dx, a.dy)..lineTo(apex.dx, apex.dy)..lineTo(b.dx, b.dy)..close(), Paint()..color = fill);
    canvas.drawPath(
      Path()..moveTo(a.dx, a.dy)..lineTo(apex.dx, apex.dy)..lineTo(b.dx, b.dy),
      Paint()
        ..style = PaintingStyle.stroke
        ..strokeWidth = 3
        ..strokeJoin = StrokeJoin.round
        ..color = stroke,
    );
  }

  @override
  bool shouldRepaint(_TailPainter old) => old.fill != fill || old.stroke != stroke || old.up != up;
}
