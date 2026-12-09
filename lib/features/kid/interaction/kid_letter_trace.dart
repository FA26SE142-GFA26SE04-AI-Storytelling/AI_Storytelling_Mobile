import 'dart:math' as math;

import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';

import '../../../core/theme/tt_colors.dart';
import '../../../core/widgets/kid_panel.dart';
import 'kid_stage_widgets.dart';

/// Vẽ chữ theo nét mờ có mũi tên. Đi lệch thì gọi [onOff] (gợi ý "đi theo mũi tên nhé") rồi vẽ lại, không báo sai.
/// shortcut: chỉ so nét bé vẽ với khung chữ (không có dữ liệu thứ tự nét từng chữ); có dữ liệu nét thì chấm theo nét.
class KidLetterTrace extends StatefulWidget {
  const KidLetterTrace({super.key, required this.letter, required this.onDone, required this.onOff});
  final String letter;
  /// tried = bé đã vẽ; false khi bấm Bỏ qua mà chưa vẽ.
  final void Function(bool tried) onDone;
  final VoidCallback onOff;

  @override
  State<KidLetterTrace> createState() => _KidLetterTraceState();
}

/// Bé vẽ đủ dài và phần lớn nét nằm trong khung chữ thì coi là đi đúng nét.
bool kidTraceFollows(List<List<Offset>> strokes, Rect glyph) {
  final points = [for (final s in strokes) ...s];
  if (points.length < 8) return false;
  final box = glyph.inflate(glyph.shortestSide * 0.15);
  final inside = points.where(box.contains).length / points.length;
  var length = 0.0;
  for (final s in strokes) {
    for (var i = 1; i < s.length; i++) {
      length += (s[i] - s[i - 1]).distance;
    }
  }
  return inside >= 0.7 && length >= glyph.height * 0.8;
}

class _KidLetterTraceState extends State<KidLetterTrace> {
  final List<List<Offset>> _strokes = [];
  int _offs = 0;
  Rect _glyph = Rect.zero;

  void _check() {
    if (kidTraceFollows(_strokes, _glyph) || _offs >= 1) {
      widget.onDone(true);
      return;
    }
    setState(() {
      _offs++;
      _strokes.clear();
    });
    widget.onOff();
  }

  @override
  Widget build(BuildContext context) {
    final tt = context.tt;
    final size = MediaQuery.sizeOf(context);
    // Xoay ngang (màn thấp): ô vẽ nhỏ lại để còn chỗ cho nút.
    final side = math.min(math.min(size.width - 64, 340.0), kidIsShort(context) ? size.height * 0.55 : 340.0);
    return KidPanel(
      borderColor: tt.gold,
      child: Column(mainAxisSize: MainAxisSize.min, children: [
        SizedBox(
          width: side,
          height: side,
          // Giành cử chỉ ngay khi chạm để khung cuộn không cướp nét vẽ dọc.
          child: RawGestureDetector(
            gestures: {
              EagerGestureRecognizer: GestureRecognizerFactoryWithHandlers<EagerGestureRecognizer>(
                EagerGestureRecognizer.new, (_) {},
              ),
            },
            child: Listener(
            onPointerDown: (e) => setState(() => _strokes.add([e.localPosition])),
            onPointerMove: (e) {
              if (_strokes.isNotEmpty) setState(() => _strokes.last.add(e.localPosition));
            },
            child: CustomPaint(
              painter: _TracePainter(
                letter: widget.letter,
                strokes: _strokes,
                guide: tt.gold.withValues(alpha: 0.35),
                arrow: tt.goldDeep,
                ink: tt.primary,
                onGlyph: (r) => _glyph = r,
              ),
            ),
            ),
          ),
        ),
        const SizedBox(height: 12),
        Wrap(spacing: 12, runSpacing: 12, alignment: WrapAlignment.center, children: [
          KidBtn3D(
            label: 'Vẽ lại', icon: Icons.refresh_rounded, color: tt.sky,
            onPressed: _strokes.isEmpty ? null : () => setState(_strokes.clear),
          ),
          KidBtn3D(label: 'Xong', icon: Icons.check_rounded, color: tt.primary, onPressed: _strokes.isEmpty ? null : _check),
          KidBtn3D(
            label: 'Bỏ qua', icon: Icons.skip_next_rounded, color: tt.surface2, foregroundColor: tt.text,
            onPressed: () => widget.onDone(_strokes.isNotEmpty || _offs > 0),
          ),
        ]),
      ]),
    );
  }
}

class _TracePainter extends CustomPainter {
  _TracePainter({
    required this.letter, required this.strokes, required this.guide, required this.arrow,
    required this.ink, required this.onGlyph,
  });
  final String letter;
  final List<List<Offset>> strokes;
  final Color guide, arrow, ink;
  final ValueChanged<Rect> onGlyph;

  @override
  void paint(Canvas canvas, Size size) {
    final tp = TextPainter(
      text: TextSpan(
        text: letter,
        style: TextStyle(fontFamily: 'Nunito', fontSize: size.height * 0.72, fontWeight: FontWeight.w800, color: guide, height: 1),
      ),
      textDirection: TextDirection.ltr,
    )..layout();
    final origin = Offset((size.width - tp.width) / 2, (size.height - tp.height) / 2);
    tp.paint(canvas, origin);
    final glyph = Rect.fromLTWH(origin.dx, origin.dy + tp.height * 0.12, tp.width, tp.height * 0.8);
    onGlyph(glyph);

    // Mũi tên chỉ hướng: chấm bắt đầu ở góc trên-trái của chữ, đi xuống.
    final start = Offset(glyph.left + glyph.width * 0.2, glyph.top + 6);
    final end = Offset(start.dx, glyph.top + glyph.height * 0.55);
    final pen = Paint()..color = arrow..strokeWidth = 5..strokeCap = StrokeCap.round..style = PaintingStyle.stroke;
    canvas.drawCircle(start, 10, Paint()..color = arrow);
    canvas.drawLine(start, end, pen);
    canvas.drawPath(Path()..moveTo(end.dx - 12, end.dy - 14)..lineTo(end.dx, end.dy)..lineTo(end.dx + 12, end.dy - 14), pen);

    final line = Paint()..color = ink..strokeWidth = 14..strokeCap = StrokeCap.round..strokeJoin = StrokeJoin.round
      ..style = PaintingStyle.stroke;
    for (final s in strokes) {
      if (s.length == 1) canvas.drawCircle(s.first, 7, Paint()..color = ink);
      canvas.drawPath(Path()..addPolygon(s, false), line);
    }
  }

  @override
  bool shouldRepaint(covariant _TracePainter old) => true;
}
