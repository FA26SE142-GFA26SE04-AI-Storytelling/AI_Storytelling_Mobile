import 'dart:async';

import 'package:flutter/material.dart';

import '../../../core/theme/tt_colors.dart';
import '../../../core/widgets/tt_frog.dart';
import '../../../core/widgets/tt_toast.dart';
import '../../../models/child_interaction_dto.dart';
import '../reader/kid_reader_audio.dart';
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
import 'kid_world.dart';

export 'kid_stage.dart' show KidInteractionActions, KidInteractionResult;

/// Sau khi hết tiếng phản hồi: chờ thêm rồi tự đọc tiếp (như web). Không có tiếng thì chờ lâu hơn.
const kKidAutoContinueAfterAudio = Duration(milliseconds: 1500);
const kKidAutoContinueSilent = Duration(milliseconds: 4000);
const kKidAutoContinueTick = Duration(milliseconds: 250);

/// "Sân khấu tranh": màn tương tác gần toàn màn hình. Trên: ếch + câu hỏi + loa + đóng;
/// giữa: thân theo loại (một file mỗi loại); dưới: dải phản hồi + Bỏ qua / Đọc tiếp.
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

/// Câu hỏi hiện ở đầu sân khấu và khoá audio của nó.
/// CharacterTrial/FindWrongDetail: prompt là tình huống / đoạn kể lại (hiện trong thân) nên đầu khung là hướng dẫn.
(String text, String key) kidQuestionOf(ReadingInteraction it) {
  final candidates = switch (it.type) {
    'CharacterTrial' || 'FindWrongDetail' || 'ProblemPlan' => [(it.instruction, 'instruction')],
    'WhatIf' => [(it.question, 'text'), (it.instruction, 'instruction')],
    _ => [(it.prompt, 'prompt'), (it.instruction, 'instruction')],
  };
  for (final (text, key) in candidates) {
    if ((text ?? '').trim().isNotEmpty) return (text!.trim(), key);
  }
  return ('', 'prompt');
}

/// Tiếng tự đọc khi mở: hướng dẫn, (đoạn cần nghe), câu hỏi, rồi câu/thẻ cần nghe của từng loại.
List<(String, String?)> kidIntroAudio(ReadingInteraction it) {
  final u = it.audioUrls;
  final instruction = ('instruction', u['instruction']);
  final prompt = ('prompt', u['prompt']);
  final text = ('text', u['text']);
  return switch (it.type) {
    'InferenceQuestion' => [instruction, text, prompt],
    'CharacterTrial' || 'FindWrongDetail' || 'StoryEditor' || 'WhatIf' => [instruction, text],
    'WhoSaidIt' || 'FillBlank' => [instruction, prompt, text],
    'RolePlay' => [instruction, prompt, ('text', it.modelAudioUrl ?? u['text'])],
    'TrueFalse' => [instruction, prompt, ('statement', it.statements?.firstOrNull?.audioUrl)],
    'Checkpoint' || 'PicturePrediction' => [instruction, prompt, for (final o in it.options) ('opt:${o.id}', o.audioUrl)],
    'LogicPuzzle' => [instruction, prompt, for (final f in it.facts ?? const <InteractionFact>[]) ('fact_${f.id}', f.audioUrl)],
    _ => [instruction, prompt],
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
    return KidWorldScope(
      world: world,
      child: PopScope(
        canPop: false,
        onPopInvokedWithResult: (didPop, _) {
          if (!didPop) _close();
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
                  onClose: _close,
                ),
                Expanded(
                  child: SingleChildScrollView(
                    padding: const EdgeInsets.fromLTRB(16, 4, 16, 16),
                    child: Center(
                      child: ConstrainedBox(
                        constraints: const BoxConstraints(maxWidth: 760),
                        child: _body(),
                      ),
                    ),
                  ),
                ),
                KidInteractionFeedbackBar(
                  note: _stage.note,
                  tone: _stage.noteTone,
                  done: _stage.done,
                  onSkip: _close,
                  onContinue: _close,
                ),
              ]),
            ),
            if (world != null && _won) KidWorldReward(world: world),
          ]),
        ),
      ),
    );
  }
}
