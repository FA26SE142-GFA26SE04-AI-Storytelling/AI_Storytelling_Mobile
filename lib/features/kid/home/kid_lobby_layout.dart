import 'dart:math' as math;

import 'package:flutter/material.dart';

/// Đường kính nút tròn trên sảnh.
const double kKidLobbyButton = 64;

/// Đường kính cúp / Cây ở góc trên (nhỏ hơn hàng nút chính).
const double kKidLobbyChip = 48;

const double _maxWidth = 520;

/// Cao một nút tròn kèm nhãn (vòng tròn + bóng + nhãn).
const double _rowHeight = kKidLobbyButton + 36;

/// Cao cúp / Cây nhỏ kèm nhãn.
const double _chipHeight = kKidLobbyChip + 36;

/// Cao nút ĐỌC NGAY (KidBtn3D big) kèm bóng.
const double _goHeight = 84;

/// Màn ngang thấp hơn mức này thì tách ếch (trái) và hàng nút (phải).
const double _tallLandscape = 520;

/// Bề rộng cột bên phải (hàng nút + ĐỌC NGAY) ở màn ngang thấp.
const double _sideColumn = 340;

/// Các khối của sảnh, dựng một lần rồi xếp theo khổ màn.
class KidLobbyParts {
  const KidLobbyParts({
    required this.frog,
    required this.buttons,
    required this.badges,
    required this.tree,
    required this.go,
  });

  final Widget Function(double size) frog;

  /// Hàng 3 nút dưới ếch: Hành trình, Kho truyện, Sổ tay.
  final List<Widget> buttons;

  /// Cúp (góc trái) và Cây (góc phải), nhỏ.
  final Widget badges, tree;

  /// Nút chính ĐỌC NGAY / CHỌN TRUYỆN.
  final Widget go;
}

/// Xếp sảnh theo khung [c]: một cột (dọc, máy tính bảng) hoặc tách đôi (điện thoại xoay ngang).
Widget kidLobbyLayout(BoxConstraints c, KidLobbyParts p) =>
    c.maxWidth > c.maxHeight * 1.15 && c.maxHeight < _tallLandscape
        ? _landscapeShort(c, p)
        : _column(c, p);

Widget _buttonRow(KidLobbyParts p) => Row(
  mainAxisAlignment: MainAxisAlignment.spaceEvenly,
  crossAxisAlignment: CrossAxisAlignment.start,
  children: p.buttons,
);

Widget _corners(KidLobbyParts p) => Row(
  crossAxisAlignment: CrossAxisAlignment.start,
  children: [p.badges, const Spacer(), p.tree],
);

/// Một cột: cúp | Cây ở trên, ếch giữa, hàng 3 nút, ĐỌC NGAY dưới cùng.
Widget _column(BoxConstraints c, KidLobbyParts p) {
  final width = math.min(c.maxWidth, _maxWidth) - 32;
  const fixed = _chipHeight + _rowHeight + _goHeight + 32 + 12 + 16;
  // Sân khấu ếch cao ~1.2 lần bề rộng (kể cả chỗ nhảy).
  final size = math
      .min(width * 0.64, (c.maxHeight - fixed) / 1.2)
      .clamp(100.0, 340.0);
  return Center(
    child: ConstrainedBox(
      constraints: const BoxConstraints(maxWidth: _maxWidth),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            _corners(p),
            Expanded(child: Center(child: p.frog(size))),
            const SizedBox(height: 12),
            _buttonRow(p),
            const SizedBox(height: 16),
            p.go,
          ],
        ),
      ),
    ),
  );
}

/// Ngang, thấp (điện thoại xoay ngang): ếch + cúp/Cây ở góc bên trái, hàng nút và ĐỌC NGAY bên phải.
Widget _landscapeShort(BoxConstraints c, KidLobbyParts p) {
  final stageWidth = math.min(c.maxWidth, 900) - 32 - _sideColumn - 24;
  final size = math
      .min(stageWidth / 1.6, (c.maxHeight - 24) / 1.2)
      .clamp(100.0, 300.0);
  return Center(
    child: ConstrainedBox(
      constraints: const BoxConstraints(maxWidth: 900),
      child: Padding(
        padding: const EdgeInsets.fromLTRB(16, 4, 16, 12),
        child: Row(
          children: [
            Expanded(
              child: Stack(
                children: [
                  Center(
                    child: FittedBox(fit: BoxFit.scaleDown, child: p.frog(size)),
                  ),
                  Align(alignment: Alignment.topLeft, child: p.badges),
                  Align(alignment: Alignment.topRight, child: p.tree),
                ],
              ),
            ),
            const SizedBox(width: 24),
            SizedBox(
              width: _sideColumn,
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [_buttonRow(p), const SizedBox(height: 16), p.go],
              ),
            ),
          ],
        ),
      ),
    ),
  );
}
