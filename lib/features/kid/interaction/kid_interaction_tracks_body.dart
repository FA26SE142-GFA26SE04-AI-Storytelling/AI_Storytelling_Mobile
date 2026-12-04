import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';

import '../../../core/theme/tt_colors.dart';
import '../../../core/widgets/kid_panel.dart';
import '../../../models/child_interaction_dto.dart';
import 'kid_interaction_compare_body.dart' show KidSubjectBadge;
import 'kid_stage.dart';
import 'kid_stage_widgets.dart';
import 'kid_world.dart';

/// ParallelTracks (tuổi 10): hai hàng hành trình của hai nhân vật; sự kiện điền sẵn là thẻ chữ có loa, ô trống
/// (slotKey "track:r:p") nhận thẻ từ khay (kéo, hoặc chạm thẻ rồi chạm ô), giữa hai hàng là ô "Điểm gặp nhau" ("meet").
/// Điền đủ mọi ô mới gửi; ô đúng khoá lại (lần 2 giữ nguyên, nếu không Backend từ chối), ô chưa đúng trống lại;
/// hết lượt thì xếp theo mẫu. Điện thoại: mỗi hàng cuộn ngang.
class KidInteractionTracksBody extends StatefulWidget {
  const KidInteractionTracksBody({super.key, required this.stage});
  final KidStage stage;

  @override
  State<KidInteractionTracksBody> createState() =>
      _KidInteractionTracksBodyState();
}

class _KidInteractionTracksBodyState extends State<KidInteractionTracksBody> {
  final Map<String, int> _placed = {};
  final Set<String> _locked = {};
  int? _selected;

  KidStage get _s => widget.stage;
  bool get _busy => _s.busy || _s.done;
  List<InteractionOption> get _cards => _s.interaction.cards ?? const [];
  String get _meet => _s.interaction.meetingSlot ?? 'meet';

  /// Mọi ô phải điền: ô trống của các hàng + ô gặp nhau.
  List<String> get _keys => [
    for (final t in _s.interaction.tracks ?? const <InteractionTrack>[])
      for (final e in t.events)
        if (e.slotKey != null) e.slotKey!,
    _meet,
  ];

  void _put(String key, int card) {
    if (_busy || _locked.contains(key)) return;
    setState(() {
      _placed.removeWhere((_, v) => v == card);
      _placed[key] = card;
      _selected = null;
    });
  }

  void _tapSlot(String key) {
    if (_busy || _locked.contains(key)) return;
    if (_selected != null) {
      _put(key, _selected!);
    } else if (_placed.containsKey(key)) {
      setState(() => _placed.remove(key));
    }
  }

  Future<void> _send() async {
    final r = await _s.submit(
      ListeningAttemptRequest(
        placements: [
          for (final k in _keys)
            InteractionPlacement(
              edgeIndex: 0,
              cardOptionId: _placed[k]!,
              slotKey: k,
            ),
        ],
      ),
      then: (r) => [('cross', r.crossExplanationAudioUrl)],
    );
    if (r == null || !mounted) return;
    setState(() {
      if (r.revealed) {
        _placed.clear();
        for (final p in r.modelPlacements ?? const <ListeningPlacement>[]) {
          if (p.slotKey != null) _placed[p.slotKey!] = p.cardOptionId;
        }
        _locked.addAll(_keys);
        return;
      }
      for (final x in r.slotResults ?? const <ListeningSlotResult>[]) {
        if (x.matched) {
          _locked.add(x.slotKey);
        } else if (r.canRetry) {
          _placed.remove(x.slotKey);
        }
      }
    });
  }

  Widget _drop(
    String key,
    Map<int, InteractionOption> byId,
    TtColors tt, {
    double minHeight = 76,
    Widget? title,
  }) {
    final card = byId[_placed[key]];
    final locked = _locked.contains(key);
    final arm = _selected != null && card == null;
    return KidDropSlot<int>(
      onAccept: _busy || locked ? null : (v) => _put(key, v),
      onTap: _busy || locked || (card == null && _selected == null)
          ? null
          : () => _tapSlot(key),
      builder: (context, hovering) => AnimatedContainer(
        duration: 200.ms,
        constraints: BoxConstraints(minHeight: minHeight),
        padding: const EdgeInsets.all(8),
        decoration: BoxDecoration(
          color:
              (locked
                      ? tt.okInk
                      : hovering || arm
                      ? tt.gold
                      : tt.surface2)
                  .withValues(
                    alpha: locked
                        ? 0.16
                        : hovering
                        ? 0.4
                        : arm
                        ? 0.2
                        : 0.5,
                  ),
          borderRadius: BorderRadius.circular(18),
          border: Border.all(
            color: locked
                ? tt.okInk
                : hovering
                ? tt.goldDeep
                : tt.gold,
            width: 3,
          ),
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            ?title,
            if (card == null)
              Icon(
                Icons.add_rounded,
                color: tt.goldDeep.withValues(alpha: 0.5),
                size: 30,
              )
            else
              Text(
                    card.text,
                    textAlign: TextAlign.center,
                    style: KidStageText.card(tt).copyWith(fontSize: 17),
                  )
                  .animate(key: ValueKey(card.id))
                  .scale(begin: const Offset(0.85, 0.85), duration: 200.ms),
          ],
        ),
      ),
    );
  }

  Widget _event(
    int row,
    InteractionTrackEvent e,
    Map<int, InteractionOption> byId,
    TtColors tt,
    double? width,
  ) {
    if (e.slotKey != null) {
      return SizedBox(width: width, child: _drop(e.slotKey!, byId, tt, minHeight: 80));
    }
    final text = (e.text ?? '').trim();
    return Container(
      width: width,
      padding: const EdgeInsets.fromLTRB(10, 8, 6, 6),
      decoration: kidCardDecoration(tt, KidCardTone.idle, radius: 18, world: KidWorldScope.of(context)),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          KidKaraokeText(
            text: text,
            active: _s.playingKey == 'track:$row:${e.position}',
            position: _s.position,
            timings: e.wordTimings,
            textAlign: TextAlign.start,
            style: KidStageText.card(tt).copyWith(fontSize: 17),
          ),
          if ((e.audioUrl ?? '').isNotEmpty)
            Align(
              alignment: Alignment.centerRight,
              child: KidSpeakerButton(
                onPressed: () =>
                    _s.playUrl(e.audioUrl, 'track:$row:${e.position}'),
                tooltip: 'Nghe sự kiện',
                size: 38,
              ),
            ),
        ],
      ),
    );
  }

  Widget _track(
    InteractionTrack t,
    Map<int, InteractionActionItem> subjects,
    Map<int, InteractionOption> byId,
    TtColors tt,
    double width,
  ) => KidPanel(
    borderColor: tt.gold,
    padding: const EdgeInsets.all(10),
    child: Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        KidSubjectBadge(
          subject: subjects[t.subjectOptionId],
          size: 44,
          horizontal: true,
        ),
        const SizedBox(height: 10),
        LayoutBuilder(
          builder: (context, c) {
            final n = t.events.length;
            // Đủ chỗ thì các ô chia đều bề ngang; không thì mỗi ô rộng [width] và hàng cuộn ngang.
            final fits = n * width + (n - 1) * 32 <= c.maxWidth;
            final row = IntrinsicHeight(
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  for (var i = 0; i < n; i++) ...[
                    if (i > 0)
                      Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 4),
                        child: Icon(Icons.arrow_forward_rounded, color: tt.goldDeep, size: 24),
                      ),
                    if (fits)
                      Expanded(child: _event(t.row, t.events[i], byId, tt, null))
                    else
                      _event(t.row, t.events[i], byId, tt, width),
                  ],
                ],
              ),
            );
            return fits ? row : SingleChildScrollView(scrollDirection: Axis.horizontal, child: row);
          },
        ),
      ],
    ),
  );

  @override
  Widget build(BuildContext context) {
    final tt = context.tt;
    final it = _s.interaction;
    final byId = {for (final c in _cards) c.id: c};
    final subjects = {
      for (final s in it.subjects ?? const <InteractionActionItem>[]) s.id: s,
    };
    final tracks = it.tracks ?? const <InteractionTrack>[];
    final width = MediaQuery.sizeOf(context).width >= 680 ? 170.0 : 150.0;
    final pool = [
      for (final c in _cards)
        if (!_placed.containsValue(c.id)) c,
    ];
    final r = _s.busy ? null : _s.result;
    final links = r?.crossLinks ?? const <ListeningCrossLink>[];
    final cross = (r?.crossExplanation ?? '').trim();

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        if (tracks.isNotEmpty) _track(tracks.first, subjects, byId, tt, width),
        const SizedBox(height: 12),
        _drop(
          _meet,
          byId,
          tt,
          minHeight: 92,
          title: Padding(
            padding: const EdgeInsets.only(bottom: 6),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                Icon(Icons.place_rounded, color: tt.goldDeep, size: 24),
                const SizedBox(width: 6),
                Text(
                  'Điểm gặp nhau',
                  style: KidStageText.card(tt)
                      .copyWith(fontWeight: FontWeight.w800),
                ),
              ],
            ),
          ),
        ),
        if (links.isNotEmpty) ...[
          const SizedBox(height: 10),
          Wrap(
            spacing: 10,
            runSpacing: 8,
            alignment: WrapAlignment.center,
            children: [
              for (final l in links)
                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 12,
                    vertical: 6,
                  ),
                  decoration: BoxDecoration(
                    color: tt.gold.withValues(alpha: 0.22),
                    borderRadius: BorderRadius.circular(20),
                    border: Border.all(color: tt.goldDeep, width: 2.5),
                  ),
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Text(
                        'Hàng ${l.fromRow}',
                        style: KidStageText.card(tt).copyWith(fontSize: 16),
                      ),
                      Icon(
                        Icons.arrow_forward_rounded,
                        color: tt.goldDeep,
                        size: 22,
                      ),
                      Text(
                        'Hàng ${l.toRow}',
                        style: KidStageText.card(tt).copyWith(fontSize: 16),
                      ),
                    ],
                  ),
                ).animate().fadeIn(duration: 300.ms),
            ],
          ),
        ],
        for (final t in tracks.skip(1)) ...[
          const SizedBox(height: 12),
          _track(t, subjects, byId, tt, width),
        ],
        if (pool.isNotEmpty) ...[
          const SizedBox(height: 16),
          Wrap(
            spacing: 10,
            runSpacing: 10,
            alignment: WrapAlignment.center,
            children: [
              for (final c in pool)
                KidDragCard<int>(
                  data: c.id,
                  enabled: !_busy,
                  onTap: () => setState(
                    () => _selected = _selected == c.id ? null : c.id,
                  ),
                  child: ConstrainedBox(
                    constraints: const BoxConstraints(maxWidth: 300),
                    child: IntrinsicWidth(
                      child: KidChoiceCard(
                        label: c.text,
                        centered: true,
                        tone: _selected == c.id
                            ? KidCardTone.selected
                            : KidCardTone.idle,
                      ),
                    ),
                  ),
                ),
            ],
          ),
        ],
        if (!_s.done) ...[
          const SizedBox(height: 16),
          Center(
            child: KidBtn3D(
              label: 'Xong',
              icon: Icons.check_rounded,
              color: tt.primary,
              onPressed: _keys.every(_placed.containsKey) && !_busy
                  ? _send
                  : null,
            ),
          ),
        ],
        if (cross.isNotEmpty) ...[
          const SizedBox(height: 16),
          KidExplainPanel(
            text: cross,
            onListen: (r?.crossExplanationAudioUrl ?? '').isEmpty
                ? null
                : () => _s.playUrl(r!.crossExplanationAudioUrl, 'cross'),
          ),
        ],
      ],
    );
  }
}
