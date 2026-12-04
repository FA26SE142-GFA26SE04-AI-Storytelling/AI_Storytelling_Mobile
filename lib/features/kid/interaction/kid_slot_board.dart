import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';

import '../../../core/theme/tt_colors.dart';
import 'kid_stage_widgets.dart';
import 'kid_world.dart';

/// Trạng thái xếp thẻ vào ô (EventOrdering, SentenceBuilder): kéo thả, hoặc chạm thẻ để chọn rồi chạm ô;
/// chạm lại thẻ đang chọn thì vào ô trống đầu tiên; chạm ô đã có thẻ (khi chưa chọn thẻ) thì trả thẻ về.
class KidSlots {
  KidSlots(int count) : slots = List<int?>.filled(count, null);
  final List<int?> slots;
  int? selected;

  bool get full => slots.every((e) => e != null);
  List<int> get ids => [for (final e in slots) e!];
  bool placed(int id) => slots.contains(id);

  void place(int slot, int id) {
    final from = slots.indexOf(id);
    if (from >= 0) slots[from] = slots[slot];
    slots[slot] = id;
    selected = null;
  }

  void tapCard(int id) {
    final empty = slots.indexOf(null);
    if (selected == id && empty >= 0) {
      place(empty, id);
    } else {
      selected = id;
    }
  }

  void tapSlot(int slot) {
    if (selected != null) {
      place(slot, selected!);
    } else {
      slots[slot] = null;
    }
  }

  void fill(List<int> order) {
    for (var i = 0; i < slots.length; i++) {
      slots[i] = i < order.length ? order[i] : null;
    }
    selected = null;
  }

  void clear() => fill(const []);
}

/// Bảng ô + kho thẻ. [card] vẽ một thẻ theo id; [slotTone] tông của ô (xanh khi đúng).
/// [flow]: các ô nối nhau bằng mũi tên chỉ chiều diễn biến thay cho số thứ tự (Sắp xếp sự kiện).
class KidSlotBoard extends StatelessWidget {
  const KidSlotBoard({
    super.key,
    required this.state,
    required this.pool,
    required this.card,
    required this.onChanged,
    required this.enabled,
    this.slotTone,
    this.columns,
    this.onCardTap,
    this.slotMinHeight = 72,
    this.flow = false,
  });

  final KidSlots state;

  /// Id các thẻ theo thứ tự Backend trả (đã xáo).
  final List<int> pool;
  final Widget Function(int id, KidCardTone tone) card;
  final VoidCallback onChanged;
  final bool enabled;
  final KidCardTone Function(int slot)? slotTone;

  /// Số cột của hàng ô (thẻ tranh); null: ô xếp theo hàng chữ (Wrap).
  final int? columns;

  /// Chạm thẻ (vd. đọc to thẻ chữ).
  final void Function(int id)? onCardTap;
  final double slotMinHeight;
  final bool flow;

  Widget _slot(BuildContext context, int i) {
    final tt = context.tt;
    final id = state.slots[i];
    // Câu cá: ô đánh số là cái xô (miệng rộng, đáy bo tròn, vành vàng đậm trên đầu).
    final bucket = KidWorldScope.of(context) == KidWorld.pond;
    return KidDropSlot<int>(
      onAccept: enabled
          ? (v) {
              state.place(i, v);
              onChanged();
            }
          : null,
      onTap: enabled && (id != null || state.selected != null)
          ? () {
              state.tapSlot(i);
              onChanged();
            }
          : null,
      builder: (context, hovering) {
        final tone = slotTone?.call(i) ?? KidCardTone.idle;
        final number = Container(
          width: bucket && id != null ? 24 : 34,
          height: bucket && id != null ? 24 : 34,
          alignment: Alignment.center,
          decoration: BoxDecoration(
            color: tt.gold,
            shape: BoxShape.circle,
            border: Border.all(color: tt.goldDeep, width: 2),
          ),
          child: Text(
            '${i + 1}',
            style: KidStageText.card(tt).copyWith(
              fontSize: id == null ? 20 : 15,
              fontWeight: FontWeight.w800,
              height: 1,
              color: TtColors.light.inkWarm,
            ),
          ),
        );
        final filled = id == null
            ? null
            : card(
                id,
                tone == KidCardTone.idle ? KidCardTone.selected : tone,
              ).animate().scale(
                begin: const Offset(0.85, 0.85),
                end: const Offset(1, 1),
                duration: 220.ms,
                curve: Curves.easeOutBack,
              );
        return AnimatedContainer(
          duration: 200.ms,
          constraints: BoxConstraints(
            minHeight: slotMinHeight,
            minWidth: columns == null ? 96 : 0,
          ),
          padding: EdgeInsets.all(bucket ? 8 : 6),
          decoration: BoxDecoration(
            color:
                (hovering || state.selected != null && id == null
                        ? tt.gold
                        : tt.surface2)
                    .withValues(alpha: hovering ? 0.35 : 0.5),
            borderRadius: bucket
                ? const BorderRadius.only(
                    topLeft: Radius.circular(8),
                    topRight: Radius.circular(8),
                    bottomLeft: Radius.circular(28),
                    bottomRight: Radius.circular(28),
                  )
                : BorderRadius.circular(20),
            border: Border.all(
              color: tone == KidCardTone.ok
                  ? tt.okInk
                  : hovering
                  ? tt.goldDeep
                  : tt.gold,
              width: 3,
            ),
          ),
          child: bucket
              ? Stack(
                  alignment: Alignment.center,
                  clipBehavior: Clip.none,
                  children: [
                    if (filled == null)
                      flow
                          ? Icon(
                              Icons.add_rounded,
                              size: 30,
                              color: tt.goldDeep,
                            )
                          : number
                    else if (flow)
                      filled
                    else ...[
                      // Chừa lề trái cho số để không đè chữ của thẻ.
                      Padding(
                        padding: const EdgeInsets.only(left: 30),
                        child: filled,
                      ),
                      Positioned(
                        left: 0,
                        top: 0,
                        bottom: 0,
                        child: Center(child: number),
                      ),
                    ],
                    Positioned(
                      top: -11,
                      left: -8,
                      right: -8,
                      height: 6,
                      child: DecoratedBox(
                        decoration: BoxDecoration(
                          color: tt.goldDeep,
                          borderRadius: BorderRadius.circular(3),
                        ),
                      ),
                    ),
                  ],
                )
              : filled ??
                    Center(
                      child: flow
                          ? Icon(
                              Icons.add_rounded,
                              size: 30,
                              color: tt.goldDeep,
                            )
                          : Text(
                              '${i + 1}',
                              style: KidStageText.question(tt)
                                  .copyWith(color: tt.goldDeep),
                            ),
                    ),
        );
      },
    );
  }

  /// Các ô nối bằng mũi tên: một cột thì xếp dọc, mũi tên chỉ xuống; nhiều cột thì một hàng, mũi tên chỉ sang phải.
  Widget _flowRow(BuildContext context, List<Widget> slots) {
    final down = (columns ?? 1) <= 1;
    final arrow = Padding(
      padding: const EdgeInsets.all(2),
      child: Icon(
        down ? Icons.arrow_downward_rounded : Icons.arrow_forward_rounded,
        size: down ? 26 : 30,
        color: context.tt.goldDeep,
      ),
    );
    if (down) {
      return Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          for (var i = 0; i < slots.length; i++) ...[
            if (i > 0) Center(child: arrow),
            slots[i],
          ],
        ],
      );
    }
    return IntrinsicHeight(
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          for (var i = 0; i < slots.length; i++) ...[
            if (i > 0) Center(child: arrow),
            Expanded(child: slots[i]),
          ],
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final slots = [
      for (var i = 0; i < state.slots.length; i++) _slot(context, i),
    ];
    final free = [
      for (final id in pool)
        if (!state.placed(id)) id,
    ];
    final cards = [
      for (final id in free)
        KidDragCard<int>(
          data: id,
          enabled: enabled,
          onTap: () {
            onCardTap?.call(id);
            state.tapCard(id);
            onChanged();
          },
          child: card(
            id,
            state.selected == id ? KidCardTone.selected : KidCardTone.idle,
          ),
        ),
    ];
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        if (flow)
          _flowRow(context, slots)
        else if (columns != null)
          KidGrid(columns: columns!, spacing: 10, children: slots)
        else
          Wrap(
            spacing: 10,
            runSpacing: 10,
            alignment: WrapAlignment.center,
            children: slots,
          ),
        if (cards.isNotEmpty) ...[
          const SizedBox(height: 18),
          if (columns != null)
            KidGrid(columns: columns!, spacing: 10, children: cards)
          else
            Wrap(
              spacing: 10,
              runSpacing: 10,
              alignment: WrapAlignment.center,
              children: cards,
            ),
        ],
      ],
    );
  }
}
