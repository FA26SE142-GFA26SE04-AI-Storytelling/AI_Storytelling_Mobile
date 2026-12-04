import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';

import '../../../core/theme/tt_colors.dart';
import 'kid_stage_widgets.dart';

/// Ba "thế giới chơi" của màn tương tác (giống worlds.ts của web):
/// pond = nhớ/ghép (câu cá), detective = suy luận (vụ án), stage = nói/sáng tạo (sân khấu rối nước).
enum KidWorld {
  pond('Câu cá', Icons.phishing_rounded),
  detective('Vụ án nhỏ', Icons.search_rounded),
  stage('Sân khấu', Icons.theater_comedy_rounded);

  const KidWorld(this.label, this.icon);
  final String label;
  final IconData icon;
}

const _worldByType = <String, KidWorld>{
  'Checkpoint': KidWorld.pond, 'WhoSaidIt': KidWorld.pond, 'EventOrdering': KidWorld.pond,
  'PicturePrediction': KidWorld.pond, 'FillBlank': KidWorld.pond, 'TrueFalse': KidWorld.pond,
  'FollowAction': KidWorld.pond, 'SentenceBuilder': KidWorld.pond, 'SceneTitle': KidWorld.pond,
  'ThoughtBubble': KidWorld.pond,
  'InferenceQuestion': KidWorld.detective, 'FindWrongDetail': KidWorld.detective,
  'PictureSearch': KidWorld.detective, 'CauseEffect': KidWorld.detective,
  'CharacterTrial': KidWorld.detective, 'RelationshipMap': KidWorld.detective,
  'LogicPuzzle': KidWorld.detective, 'CompareTable': KidWorld.detective,
  'ProblemPlan': KidWorld.detective, 'ConsequenceChain': KidWorld.detective,
  'ParallelTracks': KidWorld.detective,
  'RolePlay': KidWorld.stage, 'AlternateReading': KidWorld.stage, 'CharacterLetter': KidWorld.stage,
  'WhatIf': KidWorld.stage, 'StoryEditor': KidWorld.stage,
};

/// Thế giới của một loại tương tác; null nếu chưa xếp (giao diện chung như cũ).
KidWorld? kidWorldOf(String type) => _worldByType[type];

/// Cho mọi thẻ/ô con biết đang ở thế giới nào để đổi hình dáng.
class KidWorldScope extends InheritedWidget {
  const KidWorldScope({super.key, required this.world, required super.child});
  final KidWorld? world;

  static KidWorld? of(BuildContext context) =>
      context.dependOnInheritedWidgetOfExactType<KidWorldScope>()?.world;

  @override
  bool updateShouldNotify(KidWorldScope old) => old.world != world;
}

/// Huy hiệu tên thế giới cạnh ếch: viên thuốc viền vàng đậm.
class KidWorldBadge extends StatelessWidget {
  const KidWorldBadge({super.key, required this.world});
  final KidWorld world;

  @override
  Widget build(BuildContext context) {
    final tt = context.tt;
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
      decoration: BoxDecoration(
        color: Color.lerp(tt.paper, tt.gold, 0.45),
        borderRadius: BorderRadius.circular(999),
        border: Border.all(color: tt.goldDeep, width: 3),
      ),
      child: Row(mainAxisSize: MainAxisSize.min, children: [
        Icon(world.icon, size: 20, color: tt.goldDeep),
        const SizedBox(width: 5),
        Text(world.label, style: KidStageText.card(tt).copyWith(fontSize: 16, fontWeight: FontWeight.w800, height: 1.1)),
      ]),
    );
  }
}

/// Nền của thế giới, vẽ sau toàn màn; chỉ dùng màu của theme (có alpha để chữ dễ đọc).
class KidWorldBackdrop extends StatelessWidget {
  const KidWorldBackdrop({super.key, required this.world});
  final KidWorld world;

  @override
  Widget build(BuildContext context) {
    final tt = context.tt;
    final inset = MediaQuery.paddingOf(context).top;
    return IgnorePointer(
      child: RepaintBoundary(
        child: SizedBox.expand(child: CustomPaint(painter: _BackdropPainter(world, tt, inset))),
      ),
    );
  }
}

class _BackdropPainter extends CustomPainter {
  _BackdropPainter(this.world, this.tt, this.inset);
  final KidWorld world;
  final TtColors tt;
  final double inset;

  @override
  void paint(Canvas canvas, Size size) {
    switch (world) {
      case KidWorld.pond:
        _pond(canvas, size);
      case KidWorld.detective:
        _case(canvas, size);
      case KidWorld.stage:
        _stage(canvas, size);
    }
  }

  void _pond(Canvas canvas, Size size) {
    final rect = Offset.zero & size;
    canvas.drawRect(
      rect,
      Paint()..shader = LinearGradient(
        begin: Alignment.topCenter, end: Alignment.bottomCenter,
        colors: [tt.sky.withValues(alpha: 0.10), tt.mint.withValues(alpha: 0.12)],
      ).createShader(rect),
    );
    final ring = Paint()..style = PaintingStyle.stroke..strokeWidth = 1.5;
    final spots = [
      (Offset(size.width * 0.84, size.height * 0.24), 1.0),
      (Offset(size.width * 0.12, size.height * 0.60), 0.8),
      (Offset(size.width * 0.72, size.height * 0.86), 0.7),
    ];
    for (final (c, k) in spots) {
      for (var i = 1; i <= 3; i++) {
        ring.color = tt.sky.withValues(alpha: 0.34 - i * 0.07);
        canvas.drawCircle(c, 16.0 * i * k, ring);
      }
    }
  }

  void _case(Canvas canvas, Size size) {
    canvas.drawRect(
      Offset.zero & size,
      Paint()..color = Color.lerp(tt.paper, tt.gold, 0.28)!.withValues(alpha: 0.55),
    );
    final rule = Paint()..color = tt.goldDeep.withValues(alpha: 0.14)..strokeWidth = 1;
    for (var y = inset + 56; y < size.height; y += 34) {
      canvas.drawLine(Offset(0, y), Offset(size.width, y), rule);
    }
    // Thẻ tab "HỒ SƠ VỤ ÁN" ở mép trên trái.
    final tp = TextPainter(
      text: TextSpan(
        text: 'HỒ SƠ VỤ ÁN',
        style: KidStageText.card(tt).copyWith(fontSize: 11, fontWeight: FontWeight.w800, height: 1, color: TtColors.light.inkWarm),
      ),
      textDirection: TextDirection.ltr,
    )..layout();
    final tab = RRect.fromRectAndCorners(
      Rect.fromLTWH(14, inset, tp.width + 20, 19),
      bottomLeft: const Radius.circular(8), bottomRight: const Radius.circular(8),
    );
    canvas.drawRRect(tab, Paint()..color = tt.gold.withValues(alpha: 0.9));
    canvas.drawRRect(tab, Paint()..style = PaintingStyle.stroke..strokeWidth = 1.5..color = tt.goldDeep.withValues(alpha: 0.8));
    tp.paint(canvas, Offset(24, inset + (19 - tp.height) / 2));
  }

  void _stage(Canvas canvas, Size size) {
    // Rèm tre: sọc dọc rất mờ.
    final bamboo = Paint()..color = tt.goldDeep.withValues(alpha: 0.07)..strokeWidth = 2;
    for (var x = 11.0; x < size.width; x += 22) {
      canvas.drawLine(Offset(x, 0), Offset(x, size.height), bamboo);
    }
    // Dải nước gợn sóng ở đáy (nằm sau thanh phản hồi).
    const waveH = 90.0;
    final top = size.height - waveH;
    final water = Path()..moveTo(0, size.height)..lineTo(0, top);
    for (var x = 0.0; x <= size.width; x += 4) {
      water.lineTo(x, top + math.sin(x / size.width * math.pi * 6) * 5);
    }
    water..lineTo(size.width, size.height)..close();
    final area = Rect.fromLTWH(0, top - 6, size.width, waveH + 6);
    canvas.drawPath(
      water,
      Paint()..shader = LinearGradient(
        begin: Alignment.topCenter, end: Alignment.bottomCenter,
        colors: [tt.sky.withValues(alpha: 0.16), tt.mint.withValues(alpha: 0.22)],
      ).createShader(area),
    );
    // Mái thủy đình: sơn son, hai đầu hất lên.
    final w = size.width;
    final roof = Path()
      ..moveTo(0, inset)..lineTo(w, inset)..lineTo(w, inset + 4)
      ..quadraticBezierTo(w / 2, inset + 38, 0, inset + 4)..close();
    canvas.drawPath(roof, Paint()..color = Color.lerp(tt.lotusDeep, tt.goldDeep, 0.5)!.withValues(alpha: 0.5));
    final eave = Path()..moveTo(0, inset + 4)..quadraticBezierTo(w / 2, inset + 38, w, inset + 4);
    canvas.drawPath(eave, Paint()..style = PaintingStyle.stroke..strokeWidth = 3..color = tt.goldDeep.withValues(alpha: 0.7));
  }

  @override
  bool shouldRepaint(_BackdropPainter old) => old.world != world || old.tt != tt || old.inset != inset;
}

/// Hiệu ứng thưởng khi bé làm đúng (lớp phủ không chặn chạm, tự mờ sau ~1,7s).
/// Đặt trong Stack, phủ kín. Không hiện khi hệ thống tắt hoạt ảnh.
class KidWorldReward extends StatelessWidget {
  const KidWorldReward({super.key, required this.world});
  final KidWorld world;

  static const _total = 1700.0; // ms

  @override
  Widget build(BuildContext context) {
    if (MediaQuery.disableAnimationsOf(context)) return const SizedBox.shrink();
    final tt = context.tt;
    return IgnorePointer(
      child: SizedBox.expand(
        child: const SizedBox.shrink().animate().custom(
          duration: _total.ms,
          builder: (context, t, _) {
            if (t >= 1) return const SizedBox.shrink();
            final ms = t * _total;
            final fade = t < 0.8 ? 1.0 : 1 - (t - 0.8) / 0.2;
            return Align(
              alignment: const Alignment(0, -0.1),
              child: Opacity(
                opacity: fade.clamp(0.0, 1.0),
                child: switch (world) {
                  KidWorld.pond => _pond(tt, ms),
                  KidWorld.detective => _stamp(tt, ms),
                  KidWorld.stage => _drum(tt, ms),
                },
              ),
            );
          },
        ),
      ),
    );
  }

  static double _span(double ms, double delay, double len) => ((ms - delay) / len).clamp(0.0, 1.0);

  Widget _pond(TtColors tt, double ms) {
    return SizedBox(
      width: 300, height: 300,
      child: Stack(alignment: Alignment.center, clipBehavior: Clip.none, children: [
        for (var i = 0; i < 3; i++)
          if (_span(ms, i * 220, 700) case final p when p > 0)
            Container(
              width: 40 + 260 * p, height: 40 + 260 * p,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                border: Border.all(color: tt.gold.withValues(alpha: 1 - p), width: 5),
              ),
            ),
        for (var j = 0; j < 4; j++)
          if (_span(ms, j * 120, 1100) case final p when p > 0)
            Transform.translate(
              offset: Offset((j - 1.5) * 46, -150 * p),
              child: Opacity(
                opacity: 1 - p * p,
                child: Container(
                  width: 30, height: 30,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle, color: tt.gold,
                    border: Border.all(color: tt.goldDeep, width: 3),
                  ),
                  child: Icon(Icons.star_rounded, size: 16, color: tt.goldDeep),
                ),
              ),
            ),
      ]),
    );
  }

  Widget _stamp(TtColors tt, double ms) {
    final p = _span(ms, 0, 260);
    return Transform.rotate(
      angle: -8 * math.pi / 180,
      child: Transform.scale(
        scale: 1.6 - 0.6 * Curves.easeIn.transform(p),
        child: Opacity(
          opacity: p,
          child: Container(
            padding: const EdgeInsets.all(4),
            decoration: BoxDecoration(
              color: tt.paper.withValues(alpha: 0.92),
              borderRadius: BorderRadius.circular(16),
              border: Border.all(color: tt.gold, width: 3),
            ),
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 8),
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(11),
                border: Border.all(color: tt.gold, width: 2),
              ),
              child: Text(
                'ĐÃ TÌM RA!',
                style: KidStageText.big(tt).copyWith(fontWeight: FontWeight.w900, color: tt.goldDeep, letterSpacing: 1, height: 1.2),
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget _drum(TtColors tt, double ms) {
    final beat = ms / 300; // hai nhịp nảy trong 0,6s đầu
    final scale = beat < 2 ? 1 + 0.2 * math.sin(beat * math.pi) : 1.0;
    return SizedBox(
      width: 260, height: 260,
      child: Stack(alignment: Alignment.center, clipBehavior: Clip.none, children: [
        for (var k = 0; k < 6; k++)
          if (_span(ms, 200 + k * 60, 450) case final p when p > 0)
            Transform.translate(
              offset: Offset.fromDirection(k * math.pi / 3, 52 + 48 * p),
              child: Transform.rotate(
                angle: k * math.pi / 3 - math.pi / 2,
                child: Transform.scale(
                  scale: p,
                  child: Container(
                    width: 22, height: 44,
                    decoration: BoxDecoration(
                      color: tt.lotusLight,
                      borderRadius: BorderRadius.circular(22),
                      border: Border.all(color: tt.lotusDeep, width: 2),
                    ),
                  ),
                ),
              ),
            ),
        Transform.scale(
          scale: scale,
          child: Container(
            width: 96, height: 96,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              color: Color.lerp(tt.rose, tt.lotus, 0.5),
              border: Border.all(color: tt.goldDeep, width: 5),
            ),
            child: Center(
              child: Container(
                width: 60, height: 60,
                decoration: BoxDecoration(
                  shape: BoxShape.circle, color: tt.lotusLight,
                  border: Border.all(color: tt.lotusDeep, width: 3),
                ),
              ),
            ),
          ),
        ),
      ]),
    );
  }
}
