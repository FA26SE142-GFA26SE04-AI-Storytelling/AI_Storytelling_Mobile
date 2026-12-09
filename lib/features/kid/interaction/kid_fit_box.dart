import 'dart:math' as math;

import 'package:flutter/rendering.dart';
import 'package:flutter/widgets.dart';

/// Màn ngang thấp: thu cả phần chơi vừa chiều cao còn lại ([maxHeight]) thay vì bắt bé cuộn.
/// Con được bố trí ở bề ngang `maxWidth / scale` rồi vẽ thu lại [scale] (≥ [minScale]); chạm, kéo thả,
/// toạ độ chạm tranh đều đi qua phép thu nên vẫn đúng. Cần quá nhỏ hơn [minScale] thì dừng ở [minScale]
/// và chiều cao vượt [maxHeight] (đặt trong SingleChildScrollView để cuộn).
class KidFitBox extends SingleChildRenderObjectWidget {
  const KidFitBox({super.key, required this.maxHeight, this.minScale = 0.75, super.child});
  final double maxHeight;
  final double minScale;

  @override
  RenderObject createRenderObject(BuildContext context) => RenderKidFitBox(maxHeight, minScale);

  @override
  void updateRenderObject(BuildContext context, RenderKidFitBox renderObject) {
    renderObject
      ..maxHeight = maxHeight
      ..minScale = minScale;
  }
}

class RenderKidFitBox extends RenderBox with RenderObjectWithChildMixin<RenderBox> {
  RenderKidFitBox(this._maxHeight, this._minScale);

  double _maxHeight;
  double _minScale;
  double _scale = 1;

  /// Tỉ lệ thu đang dùng (1 = không thu); test đọc để kiểm tra.
  double get scale => _scale;

  set maxHeight(double v) {
    if (v == _maxHeight) return;
    _maxHeight = v;
    markNeedsLayout();
  }

  set minScale(double v) {
    if (v == _minScale) return;
    _minScale = v;
    markNeedsLayout();
  }

  @override
  void performLayout() {
    final w = constraints.maxWidth;
    final c = child;
    if (c == null) {
      size = constraints.constrain(Size(w, 0));
      return;
    }
    BoxConstraints at(double width) => BoxConstraints(minWidth: width, maxWidth: width);
    c.layout(at(w), parentUsesSize: true);
    var s = 1.0;
    if (c.size.height > _maxHeight && _maxHeight > 0) {
      s = math.max(_minScale, _maxHeight / c.size.height);
      // Rộng ra 1/s để nội dung vẫn đầy bề ngang sau khi thu (ít xuống dòng hơn → thấp hơn, luôn vừa).
      c.layout(at(w / s), parentUsesSize: true);
    }
    _scale = s;
    size = constraints.constrain(Size(w, c.size.height * s));
  }

  Matrix4 get _transform => Matrix4.identity()..scaleByDouble(_scale, _scale, 1, 1);

  @override
  void applyPaintTransform(RenderBox child, Matrix4 transform) => transform.multiply(_transform);

  @override
  void paint(PaintingContext context, Offset offset) {
    final c = child;
    if (c == null) return;
    if (_scale == 1) {
      context.paintChild(c, offset);
      return;
    }
    layer = context.pushTransform(needsCompositing, offset, _transform, (ctx, o) => ctx.paintChild(c, o), oldLayer: layer as TransformLayer?);
  }

  @override
  bool hitTestChildren(BoxHitTestResult result, {required Offset position}) {
    final c = child;
    if (c == null) return false;
    return result.addWithPaintTransform(
      transform: _transform,
      position: position,
      hitTest: (r, p) => c.hitTest(r, position: p),
    );
  }

  @override
  double computeMinIntrinsicHeight(double width) => (child?.getMinIntrinsicHeight(width) ?? 0) * _scale;
  @override
  double computeMaxIntrinsicHeight(double width) => (child?.getMaxIntrinsicHeight(width) ?? 0) * _scale;
  @override
  double computeMinIntrinsicWidth(double height) => child?.getMinIntrinsicWidth(height) ?? 0;
  @override
  double computeMaxIntrinsicWidth(double height) => child?.getMaxIntrinsicWidth(height) ?? 0;

  @override
  Size computeDryLayout(BoxConstraints constraints) {
    final w = constraints.maxWidth;
    final c = child;
    if (c == null) return constraints.constrain(Size(w, 0));
    final h = c.getDryLayout(BoxConstraints(minWidth: w, maxWidth: w)).height;
    if (h <= _maxHeight || _maxHeight <= 0) return constraints.constrain(Size(w, h));
    final s = math.max(_minScale, _maxHeight / h);
    return constraints.constrain(Size(w, c.getDryLayout(BoxConstraints(minWidth: w / s, maxWidth: w / s)).height * s));
  }
}
