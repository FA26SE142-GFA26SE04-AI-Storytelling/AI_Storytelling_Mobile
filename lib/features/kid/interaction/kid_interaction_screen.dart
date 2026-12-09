import 'dart:async';

import 'package:flutter/material.dart';

import '../../../core/theme/tt_colors.dart';
import '../../../core/widgets/tt_frog.dart';
import '../../../core/widgets/tt_toast.dart';
import '../../../models/child_interaction_dto.dart';
import '../reader/kid_reader_audio.dart';
import 'kid_fit_box.dart';
import 'kid_interaction_alternate_body.dart';
import 'kid_interaction_chain_body.dart';
import 'kid_interaction_cause_effect_body.dart';
import 'kid_interaction_choice_body.dart';
import 'kid_interaction_compare_body.dart';
import 'kid_interaction_feedback_bar.dart';
import 'kid_interaction_fillblank_body.dart';
import 'kid_interaction_follow_action_body.dart';
import 'kid_interaction_letter_body.dart';
import 'kid_interaction_ordering_body.dart';
import 'kid_interaction_picture_search_body.dart';
import 'kid_interaction_plan_body.dart';
import 'kid_interaction_prompt_area.dart';
import 'kid_interaction_puzzle_body.dart';
import 'kid_interaction_reasoning_body.dart';
import 'kid_interaction_relationship_body.dart';
import 'kid_interaction_roleplay_body.dart';
import 'kid_interaction_sentence_body.dart';
import 'kid_interaction_story_editor_body.dart';
import 'kid_interaction_tracks_body.dart';
import 'kid_interaction_trial_body.dart';
import 'kid_interaction_true_false_body.dart';
import 'kid_interaction_what_if_body.dart';
import 'kid_interaction_who_said_body.dart';
import 'kid_interaction_wrong_detail_body.dart';
import 'kid_mic_coach.dart';
import 'kid_stage.dart';
import 'kid_stage_widgets.dart';
import 'kid_world.dart';

export 'kid_stage.dart' show KidInteractionActions, KidInteractionResult;

/// Sau khi hết tiếng phản hồi: chờ thêm rồi tự đọc tiếp (như web). Không có tiếng thì chờ lâu hơn.
const kKidAutoContinueAfterAudio = Duration(milliseconds: 1500);
const kKidAutoContinueSilent = Duration(milliseconds: 4000);
const kKidAutoContinueTick = Duration(milliseconds: 250);

/// "Sân khấu tranh": màn tương tác gần toàn màn hình. Trên: ếch + câu hỏi + loa + đóng;
/// giữa: thân theo loại (một file mỗi loại); dưới: dải phản hồi + Để sau / Đọc tiếp.
/// Thêm loại mới: viết file thân nhận [KidStage] rồi thêm một dòng vào [_body].
class KidInteractionScreen extends StatefulWidget {
  const KidInteractionScreen({
    super.key,
    required this.interaction,
    required this.actions,
    required this.audio,
    this.pictureUrl,
    this.recorder,
  });

  final ReadingInteraction interaction;
  final KidInteractionActions actions;
  /// Dùng chung player của màn đọc: đóng/bỏ qua thì dừng mọi tiếng.
  final KidReaderAudio audio;
  /// Tranh của đoạn vừa nghe.
  final String? pictureUrl;
  final KidMicRecorder? recorder;

  @override
  State<KidInteractionScreen> createState() => _KidInteractionScreenState();
}

/// Câu hỏi hiện ở đầu sân khấu và khoá audio của nó (web `questionOf` / `heading`).
/// Loại có `heading: 'instruction'` ở web (CharacterTrial, WhatIf, FindWrongDetail, StoryEditor, ProblemPlan):
/// prompt/câu hỏi là nội dung dài nằm trong thân, nên đầu khung chỉ hiện hướng dẫn.
(String text, String key) kidQuestionOf(ReadingInteraction it) {
  final candidates = switch (it.type) {
    'CharacterTrial' || 'FindWrongDetail' || 'ProblemPlan' || 'StoryEditor' || 'WhatIf' => [(it.instruction, 'instruction')],
    _ => [(it.prompt, 'prompt'), (it.instruction, 'instruction'), (it.question, 'prompt')],
  };
  for (final (text, key) in candidates) {
    if ((text ?? '').trim().isNotEmpty) return (text!.trim(), key);
  }
  return ('', 'prompt');
}

/// Tiếng tự đọc khi mở = `intro` của từng loại ở web (đúng thứ tự, đúng điều kiện). Khoá giữ như bên thân dùng
/// để tô sáng chữ; clip câu hỏi dùng khoá của [kidQuestionOf] để câu ở đầu khung sáng theo giọng.
List<(String, String?)> kidIntroAudio(ReadingInteraction it) {
  final u = it.audioUrls;
  final key = kidQuestionOf(it).$2;
  String? nonEmpty(String? s) => (s ?? '').trim().isEmpty ? null : s;
  // questionClip: có tiếng prompt thì đọc prompt, không thì đọc hướng dẫn (chỉ một trong hai).
  final question = (key, nonEmpty(u['prompt']) ?? u['instruction']);
  final instruction = ('instruction', u['instruction']);
  final text = ('text', u['text']);
  List<(String, String?)> opts(Iterable<InteractionOption> list) => [for (final o in list) ('opt:${o.id}', o.audioUrl)];
  return switch (it.type) {
    'Checkpoint' || 'PicturePrediction' || 'SceneTitle' || 'ThoughtBubble' => [question, ...opts(kidShownOptions(it))],
    'InferenceQuestion' => [question, text, ...opts(kidShownOptions(it))],
    'WhoSaidIt' => [question, text],
    'CharacterLetter' => [question, ('name', u['name'])],
    'TrueFalse' => [question, ('statement', it.statements?.firstOrNull?.audioUrl)],
    'RolePlay' => [question, if (it.maxVoiceRetries != null) ('text', it.modelAudioUrl)],
    'CauseEffect' || 'RelationshipMap' => [(key, u['instruction'])],
    'CharacterTrial' || 'WhatIf' || 'FindWrongDetail' => [instruction, text],
    'StoryEditor' => [instruction, for (final s in it.editSentences ?? const <InteractionOption>[]) ('sentence:${s.id}', s.audioUrl)],
    'LogicPuzzle' => [
      question,
      for (final f in it.facts ?? const <InteractionFact>[]) ('fact_${f.id}', f.audioUrl),
      ...opts(it.options),
    ],
    'ProblemPlan' => [instruction, ('prompt', u['prompt'])],
    'ConsequenceChain' => [question, ('start', u['text'])],
    'CompareTable' || 'ParallelTracks' => [question],
    _ => [question, ...opts(it.options)],
  };
}

class _KidInteractionScreenState extends State<KidInteractionScreen> {
  late final KidMicRecorder _recorder = widget.recorder ?? KidMicRecorder();
  late final KidStage _stage = KidStage(
    interaction: widget.interaction,
    actions: widget.actions,
    audio: widget.audio,
    recorder: _recorder,
    pictureUrl: widget.pictureUrl,
    onError: (m) {
      if (mounted) showTtToast(context, m, type: TtToastType.error);
    },
  )..addListener(_rebuild);

  /// Bé vừa làm đúng: bật thưởng một lần cho cả lần mở này.
  bool _won = false;

  void _rebuild() {
    if (!mounted) return;
    setState(() {
      if (_stage.done && _stage.noteTone == KidNoteTone.ok) _won = true;
    });
    if (_stage.done) _watchAutoContinue();
  }

  Timer? _auto;
  int _idleMs = 0;
  bool _heard = false;
  bool _closed = false;
  final _playKey = GlobalKey();

  /// Bé xong thì tự đọc tiếp (như web): chờ tiếng phản hồi / giải thích phát hết rồi thêm một nhịp cho bé nhìn kết quả;
  /// chưa có tiếng nào thì chờ lâu hơn. Bé bấm nghe lại giữa chừng thì tính nhịp lại; nút "Đọc tiếp" vẫn dùng được.
  void _watchAutoContinue() {
    if (_auto != null || _closed) return;
    _auto = Timer.periodic(kKidAutoContinueTick, (_) {
      if (!mounted) return;
      if (widget.audio.isPlaying || _stage.playingKey != null) {
        _heard = true;
        _idleMs = 0;
        return;
      }
      _idleMs += kKidAutoContinueTick.inMilliseconds;
      final wait = _heard ? kKidAutoContinueAfterAudio : kKidAutoContinueSilent;
      if (_idleMs >= wait.inMilliseconds) _close();
    });
  }

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (mounted) _stage.play(kidIntroAudio(widget.interaction));
    });
  }

  @override
  void dispose() {
    _auto?.cancel();
    _stage.removeListener(_rebuild);
    _stage.dispose();
    if (widget.recorder == null) _recorder.dispose();
    super.dispose();
  }

  void _close([KidInteractionResult result = const KidInteractionResult(resume: true)]) {
    if (_closed) return; // hẹn giờ tự đọc tiếp và nút đóng không được pop hai lần
    _auto?.cancel();
    _closed = true;
    _stage.stop();
    Navigator.of(context).pop(result);
  }

  TtFrogMood get _mood {
    final r = _stage.result;
    if (r == null) return TtFrogMood.idle;
    return r.matched == false ? TtFrogMood.think : TtFrogMood.happy;
  }

  Widget _body() {
    final s = _stage;
    void replay(int scene) => _close(KidInteractionResult(replaySceneIndex: scene));
    return switch (widget.interaction.type) {
      'Checkpoint' || 'PicturePrediction' => KidInteractionChoiceBody(stage: s),
      'RolePlay' => KidInteractionRolePlayBody(stage: s),
      'FillBlank' => KidInteractionFillBlankBody(stage: s),
      'EventOrdering' => KidInteractionOrderingBody(stage: s, onReplayScene: replay),
      'CharacterLetter' => KidInteractionLetterBody(stage: s),
      'WhoSaidIt' => KidInteractionWhoSaidBody(stage: s),
      'PictureSearch' => KidInteractionPictureSearchBody(stage: s),
      'TrueFalse' => KidInteractionTrueFalseBody(stage: s),
      'FollowAction' => KidInteractionFollowActionBody(stage: s),
      'SentenceBuilder' => KidInteractionSentenceBody(stage: s),
      'AlternateReading' => KidInteractionAlternateBody(stage: s),
      'InferenceQuestion' || 'SceneTitle' || 'ThoughtBubble' => KidInteractionReasoningBody(stage: s),
      'CauseEffect' => KidInteractionCauseEffectBody(stage: s),
      'CharacterTrial' => KidInteractionTrialBody(stage: s),
      'FindWrongDetail' => KidInteractionWrongDetailBody(stage: s),
      'RelationshipMap' => KidInteractionRelationshipBody(stage: s),
      'StoryEditor' => KidInteractionStoryEditorBody(stage: s),
      'WhatIf' => KidInteractionWhatIfBody(stage: s),
      'LogicPuzzle' => KidInteractionPuzzleBody(stage: s),
      'CompareTable' => KidInteractionCompareBody(stage: s),
      'ProblemPlan' => KidInteractionPlanBody(stage: s),
      'ConsequenceChain' => KidInteractionChainBody(stage: s),
      'ParallelTracks' => KidInteractionTracksBody(stage: s),
      _ => const SizedBox.shrink(),
    };
  }

  @override
  Widget build(BuildContext context) {
    final tt = context.tt;
    final (question, key) = kidQuestionOf(widget.interaction);
    final intro = kidIntroAudio(widget.interaction).any((e) => (e.$2 ?? '').isNotEmpty);
    final world = kidWorldOf(widget.interaction.type);
    final size = MediaQuery.sizeOf(context);
    final short = kidIsShort(context);
    // GlobalKey: xoay máy giữa chừng thì thân (trạng thái từng loại) được giữ nguyên khi đổi bố cục.
    final content = KeyedSubtree(
      key: _playKey,
      child: Center(
        child: ConstrainedBox(
          // Màn thấp: cho thân rộng hơn để thẻ xếp nhiều cột, ít xuống dòng (rồi thu vừa chiều cao).
          constraints: BoxConstraints(maxWidth: kidIsShort(context) ? 1100 : 760),
          child: _body(),
        ),
      ),
    );
    // Xoay ngang (màn thấp): thu phần chơi vừa chiều cao còn lại để bé không phải cuộn; cần thu quá nhỏ thì cuộn.
    final play = short
        ? Padding(
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
            child: LayoutBuilder(
              builder: (context, c) => SingleChildScrollView(child: KidFitBox(maxHeight: c.maxHeight, child: content)),
            ),
          )
        : SingleChildScrollView(padding: const EdgeInsets.fromLTRB(16, 4, 16, 16), child: content);
    final bar = KidInteractionFeedbackBar(
      note: _stage.note,
      tone: _stage.noteTone,
      done: _stage.done,
      onSkip: _close,
      onContinue: _close,
      vertical: short,
    );
    return KidWorldScope(
      world: world,
      child: PopScope(
        canPop: false,
        onPopInvokedWithResult: (didPop, _) {
          if (!didPop) _close(const KidInteractionResult(resume: false));
        },
        child: Scaffold(
          // Có thế giới thì nền gần đục để chữ trang truyện phía sau không lẫn vào thẻ.
          backgroundColor: tt.bg.withValues(alpha: world != null ? 0.97 : 0.88),
          body: Stack(fit: StackFit.expand, children: [
            if (world != null) KidWorldBackdrop(world: world),
            SafeArea(
              bottom: false,
              child: Column(children: [
                KidInteractionPromptArea(
                  mood: _mood,
                  prompt: question,
                  active: _stage.playingKey == key,
                  position: _stage.position,
                  timings: widget.interaction.audioWordTimings[key],
                  onReplay: intro ? () => _stage.play(kidIntroAudio(widget.interaction)) : null,
                  onClose: () => _close(const KidInteractionResult(resume: false)),
                ),
                if (short)
                  // Xoay ngang: phần chơi bên trái, cột phản hồi bên phải.
                  Expanded(
                    child: Row(children: [
                      Expanded(child: play),
                      SizedBox(width: (size.width * 0.24).clamp(180.0, 240.0), child: bar),
                    ]),
                  )
                else ...[
                  Expanded(child: play),
                  bar,
                ],
              ]),
            ),
            if (world != null && _won) KidWorldReward(world: world),
          ]),
        ),
      ),
    );
  }
}
