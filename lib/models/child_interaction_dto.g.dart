// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'child_interaction_dto.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_InteractionOption _$InteractionOptionFromJson(Map<String, dynamic> json) =>
    _InteractionOption(
      id: (json['id'] as num).toInt(),
      text: json['text'] as String? ?? '',
      imageUrl: json['imageUrl'] as String?,
      audioUrl: json['audioUrl'] as String?,
      feedback: json['feedback'] as String?,
      feedbackAudioUrl: json['feedbackAudioUrl'] as String?,
    );

Map<String, dynamic> _$InteractionOptionToJson(_InteractionOption instance) =>
    <String, dynamic>{
      'id': instance.id,
      'text': instance.text,
      'imageUrl': instance.imageUrl,
      'audioUrl': instance.audioUrl,
      'feedback': instance.feedback,
      'feedbackAudioUrl': instance.feedbackAudioUrl,
    };

_InteractionCard _$InteractionCardFromJson(Map<String, dynamic> json) =>
    _InteractionCard(
      id: (json['id'] as num).toInt(),
      text: json['text'] as String? ?? '',
      audioUrl: json['audioUrl'] as String?,
    );

Map<String, dynamic> _$InteractionCardToJson(_InteractionCard instance) =>
    <String, dynamic>{
      'id': instance.id,
      'text': instance.text,
      'audioUrl': instance.audioUrl,
    };

_InteractionActionItem _$InteractionActionItemFromJson(
  Map<String, dynamic> json,
) => _InteractionActionItem(
  id: (json['id'] as num).toInt(),
  name: json['name'] as String? ?? '',
  imageUrl: json['imageUrl'] as String?,
  audioUrl: json['audioUrl'] as String?,
);

Map<String, dynamic> _$InteractionActionItemToJson(
  _InteractionActionItem instance,
) => <String, dynamic>{
  'id': instance.id,
  'name': instance.name,
  'imageUrl': instance.imageUrl,
  'audioUrl': instance.audioUrl,
};

_InteractionSpeaker _$InteractionSpeakerFromJson(Map<String, dynamic> json) =>
    _InteractionSpeaker(
      id: (json['id'] as num).toInt(),
      name: json['name'] as String? ?? '',
      imageUrl: json['imageUrl'] as String?,
      nameAudioUrl: json['nameAudioUrl'] as String?,
    );

Map<String, dynamic> _$InteractionSpeakerToJson(_InteractionSpeaker instance) =>
    <String, dynamic>{
      'id': instance.id,
      'name': instance.name,
      'imageUrl': instance.imageUrl,
      'nameAudioUrl': instance.nameAudioUrl,
    };

_InteractionLetterOption _$InteractionLetterOptionFromJson(
  Map<String, dynamic> json,
) => _InteractionLetterOption(
  id: (json['id'] as num).toInt(),
  text: json['text'] as String? ?? '',
  soundAudioUrl: json['soundAudioUrl'] as String?,
);

Map<String, dynamic> _$InteractionLetterOptionToJson(
  _InteractionLetterOption instance,
) => <String, dynamic>{
  'id': instance.id,
  'text': instance.text,
  'soundAudioUrl': instance.soundAudioUrl,
};

_InteractionLine _$InteractionLineFromJson(Map<String, dynamic> json) =>
    _InteractionLine(
      id: (json['id'] as num).toInt(),
      speaker: json['speaker'] as String? ?? '',
      text: json['text'] as String? ?? '',
      audioUrl: json['audioUrl'] as String?,
      wordTimings: json['wordTimings'] as String?,
    );

Map<String, dynamic> _$InteractionLineToJson(_InteractionLine instance) =>
    <String, dynamic>{
      'id': instance.id,
      'speaker': instance.speaker,
      'text': instance.text,
      'audioUrl': instance.audioUrl,
      'wordTimings': instance.wordTimings,
    };

_InteractionVerdict _$InteractionVerdictFromJson(Map<String, dynamic> json) =>
    _InteractionVerdict(
      code: json['code'] as String? ?? '',
      label: json['label'] as String? ?? '',
    );

Map<String, dynamic> _$InteractionVerdictToJson(_InteractionVerdict instance) =>
    <String, dynamic>{'code': instance.code, 'label': instance.label};

_InteractionRetoldSentence _$InteractionRetoldSentenceFromJson(
  Map<String, dynamic> json,
) => _InteractionRetoldSentence(
  index: (json['index'] as num).toInt(),
  text: json['text'] as String? ?? '',
);

Map<String, dynamic> _$InteractionRetoldSentenceToJson(
  _InteractionRetoldSentence instance,
) => <String, dynamic>{'index': instance.index, 'text': instance.text};

_InteractionMapEdge _$InteractionMapEdgeFromJson(Map<String, dynamic> json) =>
    _InteractionMapEdge(
      index: (json['index'] as num).toInt(),
      fromNodeId: (json['fromNodeId'] as num).toInt(),
      toNodeId: (json['toNodeId'] as num).toInt(),
    );

Map<String, dynamic> _$InteractionMapEdgeToJson(_InteractionMapEdge instance) =>
    <String, dynamic>{
      'index': instance.index,
      'fromNodeId': instance.fromNodeId,
      'toNodeId': instance.toNodeId,
    };

_InteractionFact _$InteractionFactFromJson(Map<String, dynamic> json) =>
    _InteractionFact(
      id: (json['id'] as num).toInt(),
      text: json['text'] as String? ?? '',
      audioUrl: json['audioUrl'] as String?,
      wordTimings: json['wordTimings'] as String?,
    );

Map<String, dynamic> _$InteractionFactToJson(_InteractionFact instance) =>
    <String, dynamic>{
      'id': instance.id,
      'text': instance.text,
      'audioUrl': instance.audioUrl,
      'wordTimings': instance.wordTimings,
    };

_InteractionTrackEvent _$InteractionTrackEventFromJson(
  Map<String, dynamic> json,
) => _InteractionTrackEvent(
  position: (json['position'] as num).toInt(),
  slotKey: json['slotKey'] as String?,
  text: json['text'] as String?,
  audioUrl: json['audioUrl'] as String?,
  wordTimings: json['wordTimings'] as String?,
);

Map<String, dynamic> _$InteractionTrackEventToJson(
  _InteractionTrackEvent instance,
) => <String, dynamic>{
  'position': instance.position,
  'slotKey': instance.slotKey,
  'text': instance.text,
  'audioUrl': instance.audioUrl,
  'wordTimings': instance.wordTimings,
};

_InteractionTrack _$InteractionTrackFromJson(Map<String, dynamic> json) =>
    _InteractionTrack(
      row: (json['row'] as num).toInt(),
      subjectOptionId: (json['subjectOptionId'] as num).toInt(),
      events:
          (json['events'] as List<dynamic>?)
              ?.map(
                (e) =>
                    InteractionTrackEvent.fromJson(e as Map<String, dynamic>),
              )
              .toList() ??
          const <InteractionTrackEvent>[],
    );

Map<String, dynamic> _$InteractionTrackToJson(_InteractionTrack instance) =>
    <String, dynamic>{
      'row': instance.row,
      'subjectOptionId': instance.subjectOptionId,
      'events': instance.events,
    };

_ReadingInteraction _$ReadingInteractionFromJson(
  Map<String, dynamic> json,
) => _ReadingInteraction(
  id: (json['id'] as num).toInt(),
  type: json['type'] as String? ?? '',
  kind: json['kind'] as String?,
  prompt: json['prompt'] as String?,
  instruction: json['instruction'] as String?,
  targetAge: (json['targetAge'] as num?)?.toInt(),
  maxChoices: (json['maxChoices'] as num?)?.toInt() ?? 1,
  graded: json['graded'] as bool? ?? true,
  maxVoiceRetries: (json['maxVoiceRetries'] as num?)?.toInt(),
  characterName: json['characterName'] as String?,
  characterImageUrl: json['characterImageUrl'] as String?,
  modelSentence: json['modelSentence'] as String?,
  modelAudioUrl: json['modelAudioUrl'] as String?,
  maskedSentence: json['maskedSentence'] as String?,
  hint: json['hint'] as String?,
  waitFeedback: json['waitFeedback'] as String?,
  revealSceneIndex: (json['revealSceneIndex'] as num?)?.toInt(),
  audioUrls:
      (json['audioUrls'] as Map<String, dynamic>?)?.map(
        (k, e) => MapEntry(k, e as String),
      ) ??
      const <String, String>{},
  audioWordTimings:
      (json['audioWordTimings'] as Map<String, dynamic>?)?.map(
        (k, e) => MapEntry(k, e as String),
      ) ??
      const <String, String>{},
  options:
      (json['options'] as List<dynamic>?)
          ?.map((e) => InteractionOption.fromJson(e as Map<String, dynamic>))
          .toList() ??
      const <InteractionOption>[],
  maskedName: json['maskedName'] as String?,
  nameUnits: (json['nameUnits'] as List<dynamic>?)
      ?.map((e) => e as String?)
      .toList(),
  letterOptions: (json['letterOptions'] as List<dynamic>?)
      ?.map((e) => InteractionLetterOption.fromJson(e as Map<String, dynamic>))
      .toList(),
  speakerLine: json['speakerLine'] as String?,
  speakers: (json['speakers'] as List<dynamic>?)
      ?.map((e) => InteractionSpeaker.fromJson(e as Map<String, dynamic>))
      .toList(),
  searchImageUrl: json['searchImageUrl'] as String?,
  searchTarget: json['searchTarget'] as String?,
  statements: (json['statements'] as List<dynamic>?)
      ?.map((e) => InteractionCard.fromJson(e as Map<String, dynamic>))
      .toList(),
  actionItems: (json['actionItems'] as List<dynamic>?)
      ?.map((e) => InteractionActionItem.fromJson(e as Map<String, dynamic>))
      .toList(),
  actionTarget: json['actionTarget'] == null
      ? null
      : InteractionActionItem.fromJson(
          json['actionTarget'] as Map<String, dynamic>,
        ),
  wordCards: (json['wordCards'] as List<dynamic>?)
      ?.map((e) => InteractionCard.fromJson(e as Map<String, dynamic>))
      .toList(),
  slotCount: (json['slotCount'] as num?)?.toInt(),
  characters: (json['characters'] as List<dynamic>?)
      ?.map((e) => e as String)
      .toList(),
  lines: (json['lines'] as List<dynamic>?)
      ?.map((e) => InteractionLine.fromJson(e as Map<String, dynamic>))
      .toList(),
  passage: json['passage'] as String?,
  effects: (json['effects'] as List<dynamic>?)
      ?.map((e) => InteractionCard.fromJson(e as Map<String, dynamic>))
      .toList(),
  causes: (json['causes'] as List<dynamic>?)
      ?.map((e) => InteractionCard.fromJson(e as Map<String, dynamic>))
      .toList(),
  sceneImageUrl: json['sceneImageUrl'] as String?,
  situation: json['situation'] as String?,
  verdicts: (json['verdicts'] as List<dynamic>?)
      ?.map((e) => InteractionVerdict.fromJson(e as Map<String, dynamic>))
      .toList(),
  reasons: (json['reasons'] as List<dynamic>?)
      ?.map((e) => InteractionOption.fromJson(e as Map<String, dynamic>))
      .toList(),
  retoldSentences: (json['retoldSentences'] as List<dynamic>?)
      ?.map(
        (e) => InteractionRetoldSentence.fromJson(e as Map<String, dynamic>),
      )
      .toList(),
  nodes: (json['nodes'] as List<dynamic>?)
      ?.map((e) => InteractionActionItem.fromJson(e as Map<String, dynamic>))
      .toList(),
  edges: (json['edges'] as List<dynamic>?)
      ?.map((e) => InteractionMapEdge.fromJson(e as Map<String, dynamic>))
      .toList(),
  cards: (json['cards'] as List<dynamic>?)
      ?.map((e) => InteractionOption.fromJson(e as Map<String, dynamic>))
      .toList(),
  editSentences: (json['editSentences'] as List<dynamic>?)
      ?.map((e) => InteractionOption.fromJson(e as Map<String, dynamic>))
      .toList(),
  keepLimit: (json['keepLimit'] as num?)?.toInt(),
  question: json['question'] as String?,
  outcomes: (json['outcomes'] as List<dynamic>?)
      ?.map((e) => InteractionOption.fromJson(e as Map<String, dynamic>))
      .toList(),
  allowsFreeAnswer: json['allowsFreeAnswer'] as bool? ?? false,
  freeAnswerMaxLength: (json['freeAnswerMaxLength'] as num?)?.toInt(),
  facts: (json['facts'] as List<dynamic>?)
      ?.map((e) => InteractionFact.fromJson(e as Map<String, dynamic>))
      .toList(),
  subjects: (json['subjects'] as List<dynamic>?)
      ?.map((e) => InteractionActionItem.fromJson(e as Map<String, dynamic>))
      .toList(),
  compareCards: (json['compareCards'] as List<dynamic>?)
      ?.map((e) => InteractionOption.fromJson(e as Map<String, dynamic>))
      .toList(),
  planCards: (json['planCards'] as List<dynamic>?)
      ?.map((e) => InteractionOption.fromJson(e as Map<String, dynamic>))
      .toList(),
  planSlots: (json['planSlots'] as num?)?.toInt(),
  allowedPlanLengths: (json['allowedPlanLengths'] as List<dynamic>?)
      ?.map((e) => (e as num).toInt())
      .toList(),
  chainStart: json['chainStart'] as String?,
  chainCards: (json['chainCards'] as List<dynamic>?)
      ?.map((e) => InteractionOption.fromJson(e as Map<String, dynamic>))
      .toList(),
  tracks: (json['tracks'] as List<dynamic>?)
      ?.map((e) => InteractionTrack.fromJson(e as Map<String, dynamic>))
      .toList(),
  meetingSlot: json['meetingSlot'] as String?,
);

Map<String, dynamic> _$ReadingInteractionToJson(_ReadingInteraction instance) =>
    <String, dynamic>{
      'id': instance.id,
      'type': instance.type,
      'kind': instance.kind,
      'prompt': instance.prompt,
      'instruction': instance.instruction,
      'targetAge': instance.targetAge,
      'maxChoices': instance.maxChoices,
      'graded': instance.graded,
      'maxVoiceRetries': instance.maxVoiceRetries,
      'characterName': instance.characterName,
      'characterImageUrl': instance.characterImageUrl,
      'modelSentence': instance.modelSentence,
      'modelAudioUrl': instance.modelAudioUrl,
      'maskedSentence': instance.maskedSentence,
      'hint': instance.hint,
      'waitFeedback': instance.waitFeedback,
      'revealSceneIndex': instance.revealSceneIndex,
      'audioUrls': instance.audioUrls,
      'audioWordTimings': instance.audioWordTimings,
      'options': instance.options,
      'maskedName': instance.maskedName,
      'nameUnits': instance.nameUnits,
      'letterOptions': instance.letterOptions,
      'speakerLine': instance.speakerLine,
      'speakers': instance.speakers,
      'searchImageUrl': instance.searchImageUrl,
      'searchTarget': instance.searchTarget,
      'statements': instance.statements,
      'actionItems': instance.actionItems,
      'actionTarget': instance.actionTarget,
      'wordCards': instance.wordCards,
      'slotCount': instance.slotCount,
      'characters': instance.characters,
      'lines': instance.lines,
      'passage': instance.passage,
      'effects': instance.effects,
      'causes': instance.causes,
      'sceneImageUrl': instance.sceneImageUrl,
      'situation': instance.situation,
      'verdicts': instance.verdicts,
      'reasons': instance.reasons,
      'retoldSentences': instance.retoldSentences,
      'nodes': instance.nodes,
      'edges': instance.edges,
      'cards': instance.cards,
      'editSentences': instance.editSentences,
      'keepLimit': instance.keepLimit,
      'question': instance.question,
      'outcomes': instance.outcomes,
      'allowsFreeAnswer': instance.allowsFreeAnswer,
      'freeAnswerMaxLength': instance.freeAnswerMaxLength,
      'facts': instance.facts,
      'subjects': instance.subjects,
      'compareCards': instance.compareCards,
      'planCards': instance.planCards,
      'planSlots': instance.planSlots,
      'allowedPlanLengths': instance.allowedPlanLengths,
      'chainStart': instance.chainStart,
      'chainCards': instance.chainCards,
      'tracks': instance.tracks,
      'meetingSlot': instance.meetingSlot,
    };

_ListeningHotspot _$ListeningHotspotFromJson(Map<String, dynamic> json) =>
    _ListeningHotspot(
      x: (json['x'] as num?)?.toDouble() ?? 0,
      y: (json['y'] as num?)?.toDouble() ?? 0,
      w: (json['w'] as num?)?.toDouble() ?? 0,
      h: (json['h'] as num?)?.toDouble() ?? 0,
    );

Map<String, dynamic> _$ListeningHotspotToJson(_ListeningHotspot instance) =>
    <String, dynamic>{
      'x': instance.x,
      'y': instance.y,
      'w': instance.w,
      'h': instance.h,
    };

_ListeningClueSpan _$ListeningClueSpanFromJson(Map<String, dynamic> json) =>
    _ListeningClueSpan(
      start: (json['start'] as num?)?.toInt() ?? 0,
      end: (json['end'] as num?)?.toInt() ?? 0,
    );

Map<String, dynamic> _$ListeningClueSpanToJson(_ListeningClueSpan instance) =>
    <String, dynamic>{'start': instance.start, 'end': instance.end};

_ListeningChainSentence _$ListeningChainSentenceFromJson(
  Map<String, dynamic> json,
) => _ListeningChainSentence(
  effectOptionId: (json['effectOptionId'] as num).toInt(),
  text: json['text'] as String? ?? '',
  audioUrl: json['audioUrl'] as String?,
);

Map<String, dynamic> _$ListeningChainSentenceToJson(
  _ListeningChainSentence instance,
) => <String, dynamic>{
  'effectOptionId': instance.effectOptionId,
  'text': instance.text,
  'audioUrl': instance.audioUrl,
};

_ListeningEdgeResult _$ListeningEdgeResultFromJson(Map<String, dynamic> json) =>
    _ListeningEdgeResult(
      edgeIndex: (json['edgeIndex'] as num).toInt(),
      matched: json['matched'] as bool? ?? false,
      explanation: json['explanation'] as String?,
      explanationAudioUrl: json['explanationAudioUrl'] as String?,
      acceptedCardOptionId: (json['acceptedCardOptionId'] as num?)?.toInt(),
    );

Map<String, dynamic> _$ListeningEdgeResultToJson(
  _ListeningEdgeResult instance,
) => <String, dynamic>{
  'edgeIndex': instance.edgeIndex,
  'matched': instance.matched,
  'explanation': instance.explanation,
  'explanationAudioUrl': instance.explanationAudioUrl,
  'acceptedCardOptionId': instance.acceptedCardOptionId,
};

_ListeningEditorExplanation _$ListeningEditorExplanationFromJson(
  Map<String, dynamic> json,
) => _ListeningEditorExplanation(
  optionId: (json['optionId'] as num).toInt(),
  text: json['text'] as String? ?? '',
  audioUrl: json['audioUrl'] as String?,
);

Map<String, dynamic> _$ListeningEditorExplanationToJson(
  _ListeningEditorExplanation instance,
) => <String, dynamic>{
  'optionId': instance.optionId,
  'text': instance.text,
  'audioUrl': instance.audioUrl,
};

_ListeningPlacement _$ListeningPlacementFromJson(Map<String, dynamic> json) =>
    _ListeningPlacement(
      edgeIndex: (json['edgeIndex'] as num?)?.toInt() ?? 0,
      cardOptionId: (json['cardOptionId'] as num).toInt(),
      slotKey: json['slotKey'] as String?,
    );

Map<String, dynamic> _$ListeningPlacementToJson(_ListeningPlacement instance) =>
    <String, dynamic>{
      'edgeIndex': instance.edgeIndex,
      'cardOptionId': instance.cardOptionId,
      'slotKey': instance.slotKey,
    };

_ListeningCardResult _$ListeningCardResultFromJson(Map<String, dynamic> json) =>
    _ListeningCardResult(
      cardOptionId: (json['cardOptionId'] as num).toInt(),
      matched: json['matched'] as bool? ?? false,
      feedback: json['feedback'] as String?,
      feedbackAudioUrl: json['feedbackAudioUrl'] as String?,
      correctColumn: (json['correctColumn'] as num?)?.toInt(),
    );

Map<String, dynamic> _$ListeningCardResultToJson(
  _ListeningCardResult instance,
) => <String, dynamic>{
  'cardOptionId': instance.cardOptionId,
  'matched': instance.matched,
  'feedback': instance.feedback,
  'feedbackAudioUrl': instance.feedbackAudioUrl,
  'correctColumn': instance.correctColumn,
};

_ListeningSlotResult _$ListeningSlotResultFromJson(Map<String, dynamic> json) =>
    _ListeningSlotResult(
      slotKey: json['slotKey'] as String? ?? '',
      cardOptionId: (json['cardOptionId'] as num).toInt(),
      matched: json['matched'] as bool? ?? false,
      feedback: json['feedback'] as String?,
      feedbackAudioUrl: json['feedbackAudioUrl'] as String?,
    );

Map<String, dynamic> _$ListeningSlotResultToJson(
  _ListeningSlotResult instance,
) => <String, dynamic>{
  'slotKey': instance.slotKey,
  'cardOptionId': instance.cardOptionId,
  'matched': instance.matched,
  'feedback': instance.feedback,
  'feedbackAudioUrl': instance.feedbackAudioUrl,
};

_ListeningPlanStep _$ListeningPlanStepFromJson(Map<String, dynamic> json) =>
    _ListeningPlanStep(
      optionId: (json['optionId'] as num).toInt(),
      positive: json['positive'] as String? ?? '',
      limitation: json['limitation'] as String? ?? '',
      positiveAudioUrl: json['positiveAudioUrl'] as String?,
      limitationAudioUrl: json['limitationAudioUrl'] as String?,
    );

Map<String, dynamic> _$ListeningPlanStepToJson(_ListeningPlanStep instance) =>
    <String, dynamic>{
      'optionId': instance.optionId,
      'positive': instance.positive,
      'limitation': instance.limitation,
      'positiveAudioUrl': instance.positiveAudioUrl,
      'limitationAudioUrl': instance.limitationAudioUrl,
    };

_ListeningCrossLink _$ListeningCrossLinkFromJson(Map<String, dynamic> json) =>
    _ListeningCrossLink(
      fromRow: (json['fromRow'] as num?)?.toInt() ?? 0,
      toRow: (json['toRow'] as num?)?.toInt() ?? 0,
    );

Map<String, dynamic> _$ListeningCrossLinkToJson(_ListeningCrossLink instance) =>
    <String, dynamic>{'fromRow': instance.fromRow, 'toRow': instance.toRow};

_ListeningAttemptResult _$ListeningAttemptResultFromJson(
  Map<String, dynamic> json,
) => _ListeningAttemptResult(
  interactionId: (json['interactionId'] as num).toInt(),
  type: json['type'] as String? ?? '',
  matched: json['matched'] as bool?,
  feedback: json['feedback'] as String?,
  feedbackAudioUrl: json['feedbackAudioUrl'] as String?,
  suggestedAnswer: json['suggestedAnswer'] as String?,
  replaySceneIndexes:
      (json['replaySceneIndexes'] as List<dynamic>?)
          ?.map((e) => (e as num).toInt())
          .toList() ??
      const <int>[],
  revealed: json['revealed'] as bool? ?? false,
  correctOrderOptionIds: (json['correctOrderOptionIds'] as List<dynamic>?)
      ?.map((e) => (e as num).toInt())
      .toList(),
  canRetry: json['canRetry'] as bool? ?? false,
  completed: json['completed'] as bool? ?? false,
  optionId: (json['optionId'] as num?)?.toInt(),
  correctOptionId: (json['correctOptionId'] as num?)?.toInt(),
  revealHotspot: json['revealHotspot'] == null
      ? null
      : ListeningHotspot.fromJson(
          json['revealHotspot'] as Map<String, dynamic>,
        ),
  revealImageUrl: json['revealImageUrl'] as String?,
  correctTruth: json['correctTruth'] as bool?,
  sentenceAudioUrl: json['sentenceAudioUrl'] as String?,
  sentenceWordTimings: json['sentenceWordTimings'] as String?,
  speaker: json['speaker'] as String?,
  clueSpans: (json['clueSpans'] as List<dynamic>?)
      ?.map((e) => ListeningClueSpan.fromJson(e as Map<String, dynamic>))
      .toList(),
  explanation: json['explanation'] as String?,
  explanationAudioUrl: json['explanationAudioUrl'] as String?,
  revealEmotion: json['revealEmotion'] as String?,
  matchedCauseOptionId: (json['matchedCauseOptionId'] as num?)?.toInt(),
  chainSentences: (json['chainSentences'] as List<dynamic>?)
      ?.map((e) => ListeningChainSentence.fromJson(e as Map<String, dynamic>))
      .toList(),
  positive: json['positive'] as String?,
  limitation: json['limitation'] as String?,
  positiveAudioUrl: json['positiveAudioUrl'] as String?,
  limitationAudioUrl: json['limitationAudioUrl'] as String?,
  sentenceCorrect: json['sentenceCorrect'] as bool?,
  correctSentenceIndex: (json['correctSentenceIndex'] as num?)?.toInt(),
  sourceSpan: json['sourceSpan'] == null
      ? null
      : ListeningClueSpan.fromJson(json['sourceSpan'] as Map<String, dynamic>),
  tooLong: json['tooLong'] as bool?,
  missingMainOptionIds: (json['missingMainOptionIds'] as List<dynamic>?)
      ?.map((e) => (e as num).toInt())
      .toList(),
  modelKeptOptionIds: (json['modelKeptOptionIds'] as List<dynamic>?)
      ?.map((e) => (e as num).toInt())
      .toList(),
  modelSentenceAudioUrls: (json['modelSentenceAudioUrls'] as List<dynamic>?)
      ?.map((e) => e as String)
      .toList(),
  explanations: (json['explanations'] as List<dynamic>?)
      ?.map(
        (e) => ListeningEditorExplanation.fromJson(e as Map<String, dynamic>),
      )
      .toList(),
  edgeResults: (json['edgeResults'] as List<dynamic>?)
      ?.map((e) => ListeningEdgeResult.fromJson(e as Map<String, dynamic>))
      .toList(),
  usedFactOptionIds: (json['usedFactOptionIds'] as List<dynamic>?)
      ?.map((e) => (e as num).toInt())
      .toList(),
  cardResults: (json['cardResults'] as List<dynamic>?)
      ?.map((e) => ListeningCardResult.fromJson(e as Map<String, dynamic>))
      .toList(),
  valid: json['valid'] as bool?,
  infeasibleOptionIds: (json['infeasibleOptionIds'] as List<dynamic>?)
      ?.map((e) => (e as num).toInt())
      .toList(),
  firstDivergence: (json['firstDivergence'] as num?)?.toInt(),
  planSteps: (json['planSteps'] as List<dynamic>?)
      ?.map((e) => ListeningPlanStep.fromJson(e as Map<String, dynamic>))
      .toList(),
  modelPlanOptionIds: (json['modelPlanOptionIds'] as List<dynamic>?)
      ?.map((e) => (e as num).toInt())
      .toList(),
  linkResults: (json['linkResults'] as List<dynamic>?)
      ?.map((e) => ListeningSlotResult.fromJson(e as Map<String, dynamic>))
      .toList(),
  distractorExplanations: (json['distractorExplanations'] as List<dynamic>?)
      ?.map(
        (e) => ListeningEditorExplanation.fromJson(e as Map<String, dynamic>),
      )
      .toList(),
  slotResults: (json['slotResults'] as List<dynamic>?)
      ?.map((e) => ListeningSlotResult.fromJson(e as Map<String, dynamic>))
      .toList(),
  crossExplanation: json['crossExplanation'] as String?,
  crossExplanationAudioUrl: json['crossExplanationAudioUrl'] as String?,
  crossLinks: (json['crossLinks'] as List<dynamic>?)
      ?.map((e) => ListeningCrossLink.fromJson(e as Map<String, dynamic>))
      .toList(),
  modelPlacements: (json['modelPlacements'] as List<dynamic>?)
      ?.map((e) => ListeningPlacement.fromJson(e as Map<String, dynamic>))
      .toList(),
);

Map<String, dynamic> _$ListeningAttemptResultToJson(
  _ListeningAttemptResult instance,
) => <String, dynamic>{
  'interactionId': instance.interactionId,
  'type': instance.type,
  'matched': instance.matched,
  'feedback': instance.feedback,
  'feedbackAudioUrl': instance.feedbackAudioUrl,
  'suggestedAnswer': instance.suggestedAnswer,
  'replaySceneIndexes': instance.replaySceneIndexes,
  'revealed': instance.revealed,
  'correctOrderOptionIds': instance.correctOrderOptionIds,
  'canRetry': instance.canRetry,
  'completed': instance.completed,
  'optionId': instance.optionId,
  'correctOptionId': instance.correctOptionId,
  'revealHotspot': instance.revealHotspot,
  'revealImageUrl': instance.revealImageUrl,
  'correctTruth': instance.correctTruth,
  'sentenceAudioUrl': instance.sentenceAudioUrl,
  'sentenceWordTimings': instance.sentenceWordTimings,
  'speaker': instance.speaker,
  'clueSpans': instance.clueSpans,
  'explanation': instance.explanation,
  'explanationAudioUrl': instance.explanationAudioUrl,
  'revealEmotion': instance.revealEmotion,
  'matchedCauseOptionId': instance.matchedCauseOptionId,
  'chainSentences': instance.chainSentences,
  'positive': instance.positive,
  'limitation': instance.limitation,
  'positiveAudioUrl': instance.positiveAudioUrl,
  'limitationAudioUrl': instance.limitationAudioUrl,
  'sentenceCorrect': instance.sentenceCorrect,
  'correctSentenceIndex': instance.correctSentenceIndex,
  'sourceSpan': instance.sourceSpan,
  'tooLong': instance.tooLong,
  'missingMainOptionIds': instance.missingMainOptionIds,
  'modelKeptOptionIds': instance.modelKeptOptionIds,
  'modelSentenceAudioUrls': instance.modelSentenceAudioUrls,
  'explanations': instance.explanations,
  'edgeResults': instance.edgeResults,
  'usedFactOptionIds': instance.usedFactOptionIds,
  'cardResults': instance.cardResults,
  'valid': instance.valid,
  'infeasibleOptionIds': instance.infeasibleOptionIds,
  'firstDivergence': instance.firstDivergence,
  'planSteps': instance.planSteps,
  'modelPlanOptionIds': instance.modelPlanOptionIds,
  'linkResults': instance.linkResults,
  'distractorExplanations': instance.distractorExplanations,
  'slotResults': instance.slotResults,
  'crossExplanation': instance.crossExplanation,
  'crossExplanationAudioUrl': instance.crossExplanationAudioUrl,
  'crossLinks': instance.crossLinks,
  'modelPlacements': instance.modelPlacements,
};
