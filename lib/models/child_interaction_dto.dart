import 'package:freezed_annotation/freezed_annotation.dart';

part 'child_interaction_dto.freezed.dart';
part 'child_interaction_dto.g.dart';

/// Thẻ đáp án của tương tác lúc nghe (Backend không trả đáp án đúng).
/// Dùng cho options, reasons, cards, editSentences, outcomes.
@freezed
abstract class InteractionOption with _$InteractionOption {
  const factory InteractionOption({
    required int id,
    @Default('') String text,
    String? imageUrl,
    String? audioUrl,
    String? feedback,
    String? feedbackAudioUrl,
  }) = _InteractionOption;

  factory InteractionOption.fromJson(Map<String, dynamic> json) =>
      _$InteractionOptionFromJson(json);
}

/// Thẻ chỉ có chữ + tiếng: statements (TrueFalse), wordCards (SentenceBuilder), effects/causes (CauseEffect).
@freezed
abstract class InteractionCard with _$InteractionCard {
  const factory InteractionCard({
    required int id,
    @Default('') String text,
    String? audioUrl,
  }) = _InteractionCard;

  factory InteractionCard.fromJson(Map<String, dynamic> json) =>
      _$InteractionCardFromJson(json);
}

/// Vật có tên + hình: actionItems/actionTarget (FollowAction), nodes (RelationshipMap).
@freezed
abstract class InteractionActionItem with _$InteractionActionItem {
  const factory InteractionActionItem({
    required int id,
    @Default('') String name,
    String? imageUrl,
    String? audioUrl,
  }) = _InteractionActionItem;

  factory InteractionActionItem.fromJson(Map<String, dynamic> json) =>
      _$InteractionActionItemFromJson(json);
}

/// WhoSaidIt: nhân vật có thể đã nói câu thoại.
@freezed
abstract class InteractionSpeaker with _$InteractionSpeaker {
  const factory InteractionSpeaker({
    required int id,
    @Default('') String name,
    String? imageUrl,
    String? nameAudioUrl,
  }) = _InteractionSpeaker;

  factory InteractionSpeaker.fromJson(Map<String, dynamic> json) =>
      _$InteractionSpeakerFromJson(json);
}

/// CharacterLetter: một chữ để chọn, kèm audio âm của chữ.
@freezed
abstract class InteractionLetterOption with _$InteractionLetterOption {
  const factory InteractionLetterOption({
    required int id,
    @Default('') String text,
    String? soundAudioUrl,
  }) = _InteractionLetterOption;

  factory InteractionLetterOption.fromJson(Map<String, dynamic> json) =>
      _$InteractionLetterOptionFromJson(json);
}

/// AlternateReading: một lượt thoại; wordTimings cùng định dạng wordTimingsJson của đoạn truyện.
@freezed
abstract class InteractionLine with _$InteractionLine {
  const factory InteractionLine({
    required int id,
    @Default('') String speaker,
    @Default('') String text,
    String? audioUrl,
    String? wordTimings,
  }) = _InteractionLine;

  factory InteractionLine.fromJson(Map<String, dynamic> json) =>
      _$InteractionLineFromJson(json);
}

/// CharacterTrial: nhận định bé chọn (code gửi lên: reasonable, notYet, couldBeBetter).
@freezed
abstract class InteractionVerdict with _$InteractionVerdict {
  const factory InteractionVerdict({
    @Default('') String code,
    @Default('') String label,
  }) = _InteractionVerdict;

  factory InteractionVerdict.fromJson(Map<String, dynamic> json) =>
      _$InteractionVerdictFromJson(json);
}

/// FindWrongDetail: một câu trong phần kể lại.
@freezed
abstract class InteractionRetoldSentence with _$InteractionRetoldSentence {
  const factory InteractionRetoldSentence({
    required int index,
    @Default('') String text,
  }) = _InteractionRetoldSentence;

  factory InteractionRetoldSentence.fromJson(Map<String, dynamic> json) =>
      _$InteractionRetoldSentenceFromJson(json);
}

/// RelationshipMap: đường nối có hướng from → to.
@freezed
abstract class InteractionMapEdge with _$InteractionMapEdge {
  const factory InteractionMapEdge({
    required int index,
    required int fromNodeId,
    required int toNodeId,
  }) = _InteractionMapEdge;

  factory InteractionMapEdge.fromJson(Map<String, dynamic> json) =>
      _$InteractionMapEdgeFromJson(json);
}

/// LogicPuzzle: một dữ kiện (đọc to, sáng chữ theo wordTimings).
@freezed
abstract class InteractionFact with _$InteractionFact {
  const factory InteractionFact({
    required int id,
    @Default('') String text,
    String? audioUrl,
    String? wordTimings,
  }) = _InteractionFact;

  factory InteractionFact.fromJson(Map<String, dynamic> json) => _$InteractionFactFromJson(json);
}

/// ParallelTracks: sự kiện điền sẵn (có text/audio) hoặc ô trống (có slotKey "track:r:p", không có text).
@freezed
abstract class InteractionTrackEvent with _$InteractionTrackEvent {
  const factory InteractionTrackEvent({
    required int position,
    String? slotKey,
    String? text,
    String? audioUrl,
    String? wordTimings,
  }) = _InteractionTrackEvent;

  factory InteractionTrackEvent.fromJson(Map<String, dynamic> json) => _$InteractionTrackEventFromJson(json);
}

/// ParallelTracks: một hàng hành trình của nhân vật subjectOptionId (trong subjects).
@freezed
abstract class InteractionTrack with _$InteractionTrack {
  const factory InteractionTrack({
    required int row,
    required int subjectOptionId,
    @Default(<InteractionTrackEvent>[]) List<InteractionTrackEvent> events,
  }) = _InteractionTrack;

  factory InteractionTrack.fromJson(Map<String, dynamic> json) => _$InteractionTrackFromJson(json);
}

/// Tương tác hiện khi nghe hết cảnh. Mỗi tuổi 6–9 một bộ 5 loại; trường của loại khác vắng hoặc null.
@freezed
abstract class ReadingInteraction with _$ReadingInteraction {
  const factory ReadingInteraction({
    required int id,
    @Default('') String type,
    String? kind,
    String? prompt,
    String? instruction,
    int? targetAge,
    @Default(1) int maxChoices,
    @Default(true) bool graded,
    int? maxVoiceRetries,
    String? characterName,
    String? characterImageUrl,
    String? modelSentence,
    String? modelAudioUrl,
    String? maskedSentence,
    String? hint,
    String? waitFeedback,
    int? revealSceneIndex,
    @Default(<String, String>{}) Map<String, String> audioUrls,
    @Default(<String, String>{}) Map<String, String> audioWordTimings,
    @Default(<InteractionOption>[]) List<InteractionOption> options,
    // CharacterLetter
    String? maskedName,
    List<String?>? nameUnits,
    List<InteractionLetterOption>? letterOptions,
    // WhoSaidIt
    String? speakerLine,
    List<InteractionSpeaker>? speakers,
    // PictureSearch
    String? searchImageUrl,
    String? searchTarget,
    // TrueFalse
    List<InteractionCard>? statements,
    // FollowAction
    List<InteractionActionItem>? actionItems,
    InteractionActionItem? actionTarget,
    // SentenceBuilder
    List<InteractionCard>? wordCards,
    int? slotCount,
    // AlternateReading
    List<String>? characters,
    List<InteractionLine>? lines,
    // InferenceQuestion, StoryEditor
    String? passage,
    // CauseEffect
    List<InteractionCard>? effects,
    List<InteractionCard>? causes,
    // SceneTitle, ThoughtBubble
    String? sceneImageUrl,
    // CharacterTrial
    String? situation,
    List<InteractionVerdict>? verdicts,
    List<InteractionOption>? reasons,
    // FindWrongDetail
    List<InteractionRetoldSentence>? retoldSentences,
    // RelationshipMap
    List<InteractionActionItem>? nodes,
    List<InteractionMapEdge>? edges,
    List<InteractionOption>? cards,
    // StoryEditor
    List<InteractionOption>? editSentences,
    int? keepLimit,
    // WhatIf
    String? question,
    List<InteractionOption>? outcomes,
    // CharacterTrial, WhatIf
    @Default(false) bool allowsFreeAnswer,
    int? freeAnswerMaxLength,
    // Tuổi 10 (mọi loại trừ LogicPuzzle gửi placements edgeIndex = 0 + slotKey)
    List<InteractionFact>? facts,
    /// CompareTable: A = subjects[0], B = subjects[1]; ParallelTracks: nhân vật đầu mỗi hàng.
    List<InteractionActionItem>? subjects,
    /// CompareTable: slotKey "column:1" (chỉ A), "column:2" (chung), "column:3" (chỉ B); xếp đủ mọi thẻ.
    List<InteractionOption>? compareCards,
    /// ProblemPlan: xếp N thẻ vào "slot:1".."slot:N", N thuộc allowedPlanLengths; planSlots = N lớn nhất.
    List<InteractionOption>? planCards,
    int? planSlots,
    List<int>? allowedPlanLengths,
    /// ConsequenceChain: sự kiện mở đầu + thẻ; xếp 3 thẻ vào "slot:1".."slot:3".
    String? chainStart,
    List<InteractionOption>? chainCards,
    /// ParallelTracks: thẻ ở `cards`; ô gặp nhau là meetingSlot ("meet").
    List<InteractionTrack>? tracks,
    String? meetingSlot,
  }) = _ReadingInteraction;

  factory ReadingInteraction.fromJson(Map<String, dynamic> json) =>
      _$ReadingInteractionFromJson(json);
}

/// RelationshipMap: thẻ quan hệ bé thả vào đường nối [edgeIndex].
class InteractionPlacement {
  const InteractionPlacement({required this.edgeIndex, required this.cardOptionId, this.slotKey});
  final int edgeIndex;
  final int cardOptionId;
  /// Tuổi 10: ô thả ("column:n", "slot:n", "track:r:p", "meet"); edgeIndex khi đó = 0.
  final String? slotKey;
  Map<String, dynamic> toJson() => {'edgeIndex': edgeIndex, 'cardOptionId': cardOptionId, 'slotKey': ?slotKey};
}

/// Câu trả lời gửi Backend; chỉ điền trường của đúng loại (xem ListeningAttemptRequest của web).
/// optionId: Checkpoint, PicturePrediction, CharacterLetter, WhoSaidIt, InferenceQuestion, SceneTitle, ThoughtBubble, WhatIf, FindWrongDetail;
/// answer: FillBlank; orderedOptionIds: EventOrdering, SentenceBuilder; x,y: PictureSearch; optionId + truth: TrueFalse;
/// optionId + targetOptionId: FollowAction, CauseEffect; speaker: AlternateReading; verdict + reasonOptionId|freeText|freeVoice: CharacterTrial;
/// sentenceIndex + optionId: FindWrongDetail; keptOptionIds: StoryEditor; placements: RelationshipMap. RolePlay: rỗng.
class ListeningAttemptRequest {
  const ListeningAttemptRequest({
    this.optionId,
    this.answer,
    this.orderedOptionIds,
    this.x,
    this.y,
    this.truth,
    this.targetOptionId,
    this.speaker,
    this.verdict,
    this.reasonOptionId,
    this.freeText,
    this.freeVoice = false,
    this.sentenceIndex,
    this.keptOptionIds,
    this.placements,
  });

  final int? optionId;
  final String? answer;
  final List<int>? orderedOptionIds;
  final double? x;
  final double? y;
  final bool? truth;
  final int? targetOptionId;
  final String? speaker;
  final String? verdict;
  final int? reasonOptionId;
  final String? freeText;
  final bool freeVoice;
  final int? sentenceIndex;
  final List<int>? keptOptionIds;
  final List<InteractionPlacement>? placements;

  Map<String, dynamic> toJson() => {
    'optionId': ?optionId,
    'answer': ?answer,
    'orderedOptionIds': ?orderedOptionIds,
    'x': ?x,
    'y': ?y,
    'truth': ?truth,
    'targetOptionId': ?targetOptionId,
    'speaker': ?speaker,
    'verdict': ?verdict,
    'reasonOptionId': ?reasonOptionId,
    'freeText': ?freeText,
    if (freeVoice) 'freeVoice': true,
    'sentenceIndex': ?sentenceIndex,
    'keptOptionIds': ?keptOptionIds,
    if (placements != null) 'placements': [for (final p in placements!) p.toJson()],
  };
}

/// Khung 0–1 theo tranh (góc trái-trên x,y; rộng w, cao h).
@freezed
abstract class ListeningHotspot with _$ListeningHotspot {
  const factory ListeningHotspot({
    @Default(0) double x,
    @Default(0) double y,
    @Default(0) double w,
    @Default(0) double h,
  }) = _ListeningHotspot;

  factory ListeningHotspot.fromJson(Map<String, dynamic> json) =>
      _$ListeningHotspotFromJson(json);
}

/// InferenceQuestion: vị trí manh mối [start, end) trong passage; FindWrongDetail: đoạn gốc.
@freezed
abstract class ListeningClueSpan with _$ListeningClueSpan {
  const factory ListeningClueSpan({
    @Default(0) int start,
    @Default(0) int end,
  }) = _ListeningClueSpan;

  factory ListeningClueSpan.fromJson(Map<String, dynamic> json) =>
      _$ListeningClueSpanFromJson(json);
}

/// CauseEffect: câu "Vì … nên …" của một thẻ kết quả.
@freezed
abstract class ListeningChainSentence with _$ListeningChainSentence {
  const factory ListeningChainSentence({
    required int effectOptionId,
    @Default('') String text,
    String? audioUrl,
  }) = _ListeningChainSentence;

  factory ListeningChainSentence.fromJson(Map<String, dynamic> json) =>
      _$ListeningChainSentenceFromJson(json);
}

/// RelationshipMap: kết quả từng đường nối.
@freezed
abstract class ListeningEdgeResult with _$ListeningEdgeResult {
  const factory ListeningEdgeResult({
    required int edgeIndex,
    @Default(false) bool matched,
    String? explanation,
    String? explanationAudioUrl,
    int? acceptedCardOptionId,
  }) = _ListeningEdgeResult;

  factory ListeningEdgeResult.fromJson(Map<String, dynamic> json) =>
      _$ListeningEdgeResultFromJson(json);
}

/// StoryEditor: vì sao câu này quan trọng.
@freezed
abstract class ListeningEditorExplanation with _$ListeningEditorExplanation {
  const factory ListeningEditorExplanation({
    required int optionId,
    @Default('') String text,
    String? audioUrl,
  }) = _ListeningEditorExplanation;

  factory ListeningEditorExplanation.fromJson(Map<String, dynamic> json) =>
      _$ListeningEditorExplanationFromJson(json);
}

/// Tuổi 10: ô/thẻ đã xếp (modelPlacements khi lộ đáp án).
@freezed
abstract class ListeningPlacement with _$ListeningPlacement {
  const factory ListeningPlacement({
    @Default(0) int edgeIndex,
    required int cardOptionId,
    String? slotKey,
  }) = _ListeningPlacement;

  factory ListeningPlacement.fromJson(Map<String, dynamic> json) => _$ListeningPlacementFromJson(json);
}

/// CompareTable: kết quả từng thẻ; correctColumn chỉ có khi lộ đáp án.
@freezed
abstract class ListeningCardResult with _$ListeningCardResult {
  const factory ListeningCardResult({
    required int cardOptionId,
    @Default(false) bool matched,
    String? feedback,
    String? feedbackAudioUrl,
    int? correctColumn,
  }) = _ListeningCardResult;

  factory ListeningCardResult.fromJson(Map<String, dynamic> json) => _$ListeningCardResultFromJson(json);
}

/// ConsequenceChain (linkResults), ParallelTracks (slotResults): kết quả từng ô.
@freezed
abstract class ListeningSlotResult with _$ListeningSlotResult {
  const factory ListeningSlotResult({
    @Default('') String slotKey,
    required int cardOptionId,
    @Default(false) bool matched,
    String? feedback,
    String? feedbackAudioUrl,
  }) = _ListeningSlotResult;

  factory ListeningSlotResult.fromJson(Map<String, dynamic> json) => _$ListeningSlotResultFromJson(json);
}

/// ProblemPlan: ưu điểm / hạn chế của một bước bé xếp.
@freezed
abstract class ListeningPlanStep with _$ListeningPlanStep {
  const factory ListeningPlanStep({
    required int optionId,
    @Default('') String positive,
    @Default('') String limitation,
    String? positiveAudioUrl,
    String? limitationAudioUrl,
  }) = _ListeningPlanStep;

  factory ListeningPlanStep.fromJson(Map<String, dynamic> json) => _$ListeningPlanStepFromJson(json);
}

/// ParallelTracks: mũi tên nối hai hàng.
@freezed
abstract class ListeningCrossLink with _$ListeningCrossLink {
  const factory ListeningCrossLink({@Default(0) int fromRow, @Default(0) int toRow}) = _ListeningCrossLink;

  factory ListeningCrossLink.fromJson(Map<String, dynamic> json) => _$ListeningCrossLinkFromJson(json);
}

/// Kết quả Backend trả sau khi bé trả lời một tương tác. Không có chữ "sai", không có điểm.
@freezed
abstract class ListeningAttemptResult with _$ListeningAttemptResult {
  const factory ListeningAttemptResult({
    required int interactionId,
    @Default('') String type,
    bool? matched,
    String? feedback,
    String? feedbackAudioUrl,
    String? suggestedAnswer,
    @Default(<int>[]) List<int> replaySceneIndexes,
    @Default(false) bool revealed,
    List<int>? correctOrderOptionIds,
    /// true: chưa đúng và còn được thử lại; false: đã xong.
    @Default(false) bool canRetry,
    /// TrueFalse: xong cả 2 câu; CauseEffect: xong cả 3 thẻ; tuổi 7: xong tương tác.
    @Default(false) bool completed,
    int? optionId,
    int? correctOptionId,
    ListeningHotspot? revealHotspot,
    String? revealImageUrl,
    bool? correctTruth,
    String? sentenceAudioUrl,
    String? sentenceWordTimings,
    // Tuổi 8
    String? speaker,
    List<ListeningClueSpan>? clueSpans,
    String? explanation,
    String? explanationAudioUrl,
    String? revealEmotion,
    int? matchedCauseOptionId,
    List<ListeningChainSentence>? chainSentences,
    // Tuổi 9
    String? positive,
    String? limitation,
    String? positiveAudioUrl,
    String? limitationAudioUrl,
    bool? sentenceCorrect,
    int? correctSentenceIndex,
    ListeningClueSpan? sourceSpan,
    bool? tooLong,
    List<int>? missingMainOptionIds,
    List<int>? modelKeptOptionIds,
    List<String>? modelSentenceAudioUrls,
    List<ListeningEditorExplanation>? explanations,
    List<ListeningEdgeResult>? edgeResults,
    // Tuổi 10
    List<int>? usedFactOptionIds,
    List<ListeningCardResult>? cardResults,
    bool? valid,
    List<int>? infeasibleOptionIds,
    int? firstDivergence,
    List<ListeningPlanStep>? planSteps,
    List<int>? modelPlanOptionIds,
    List<ListeningSlotResult>? linkResults,
    List<ListeningEditorExplanation>? distractorExplanations,
    List<ListeningSlotResult>? slotResults,
    String? crossExplanation,
    String? crossExplanationAudioUrl,
    List<ListeningCrossLink>? crossLinks,
    /// Hết lượt: cách xếp mẫu.
    List<ListeningPlacement>? modelPlacements,
  }) = _ListeningAttemptResult;

  factory ListeningAttemptResult.fromJson(Map<String, dynamic> json) =>
      _$ListeningAttemptResultFromJson(json);
}
