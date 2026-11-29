import 'package:flutter_test/flutter_test.dart';

import 'package:ai_storytelling_mobile/models/child_reading_dto.dart';
import 'package:ai_storytelling_mobile/models/child_interaction_dto.dart';
import 'package:ai_storytelling_mobile/models/child_read_aloud_dto.dart';

void main() {
  group('reading interaction DTOs', () {
    test('ReadingScene.fromJson với interaction là đối tượng đầy đủ', () {
      final json = {
        "sceneId": 5,
        "sceneIndex": 0,
        "text": "Mèo ngồi trên thảm.",
        "illustrationUrl": null,
        "segments": [],
        "attemptedInSession": false,
        "interaction": {
          "id": 9,
          "type": "PicturePrediction",
          "kind": null,
          "prompt": "Bạn đoán mèo sẽ làm gì?",
          "characterName": null,
          "modelSentence": null,
          "modelAudioUrl": null,
          "maskedSentence": null,
          "hint": null,
          "waitFeedback": "Hay quá!",
          "revealSceneIndex": 1,
          "audioUrls": {"prompt": "https://x/p.mp3"},
          "options": [
            {
              "id": 31,
              "text": "Ngủ",
              "imageUrl": "https://x/a.png",
              "audioUrl": null,
              "feedback": "Đúng rồi!",
              "feedbackAudioUrl": null,
            },
          ],
        },
      };

      final scene = ReadingScene.fromJson(json);

      expect(scene.interaction!.type, 'PicturePrediction');
      expect(scene.interaction!.options.first.id, 31);
      expect(scene.interaction!.audioUrls['prompt'], 'https://x/p.mp3');
      expect(scene.interaction!.revealSceneIndex, 1);
    });

    test('ReadingScene.fromJson với interaction là null', () {
      final json = {
        "sceneId": 5,
        "sceneIndex": 0,
        "text": "Mèo ngồi trên thảm.",
        "illustrationUrl": null,
        "segments": [],
        "attemptedInSession": false,
        "interaction": null,
      };

      final scene = ReadingScene.fromJson(json);

      expect(scene.interaction, isNull);
    });

    test('ListeningAttemptResult.fromJson với kết quả tương tác nghe hiểu', () {
      final json = {
        "interactionId": 9,
        "type": "EventOrdering",
        "matched": false,
        "feedback": "Nghe lại nhé",
        "feedbackAudioUrl": null,
        "suggestedAnswer": null,
        "replaySceneIndexes": [0, 2],
        "revealed": false,
        "correctOrderOptionIds": null,
      };

      final result = ListeningAttemptResult.fromJson(json);

      expect(result.matched, false);
      expect(result.replaySceneIndexes, [0, 2]);
      expect(result.revealed, false);
      expect(result.correctOrderOptionIds, isNull);
    });

    test('ReadAloudResult.fromJson với kết quả đọc to', () {
      final json = {
        "sessionId": 3,
        "segmentId": 7,
        "words": [
          {"index": 0, "text": "Mèo", "status": "good", "hint": null},
          {"index": 1, "text": "ngồi", "status": "retry", "hint": "unclear"},
        ],
        "goodCount": 1,
        "retryCount": 1,
        "skippedCount": 0,
        "totalCount": 2,
        "message": "Em đọc hay lắm!",
      };

      final result = ReadAloudResult.fromJson(json);

      expect(result.words.length, 2);
      expect(result.words[1].status, 'retry');
      expect(result.words[1].hint, 'unclear');
      expect(result.goodCount, 1);
      expect(result.totalCount, 2);
    });

    test('ReadAloudResult.fromJson của luyện đọc to (segmentId null)', () {
      final result = ReadAloudResult.fromJson({
        'sessionId': 1,
        'segmentId': null,
        'interactionId': 5,
        'words': [],
        'goodCount': 0,
        'retryCount': 0,
        'skippedCount': 0,
        'totalCount': 0,
        'message': '',
      });

      expect(result.segmentId, isNull);
      expect(result.interactionId, 5);
    });

    test('ReadingContent.fromJson có và không có readAloudPractice', () {
      final base = {'sessionId': 1, 'storyId': 2, 'title': 'Truyện'};

      expect(ReadingContent.fromJson(base).readAloudPractice, isNull);

      final content = ReadingContent.fromJson({
        ...base,
        'readAloudPractice': {
          'interactionId': 7,
          'text': 'Mèo ngồi trên thảm.',
          'audioUrl': 'https://x/a.mp3',
          'praiseFeedback': 'Cố lên nhé!',
          'praiseAudioUrl': null,
        },
      });

      expect(content.readAloudPractice!.interactionId, 7);
      expect(content.readAloudPractice!.text, 'Mèo ngồi trên thảm.');
      expect(content.readAloudPractice!.praiseFeedback, 'Cố lên nhé!');
    });

    test('ReadingInteraction.fromJson đủ trường tuổi 6–9 (theo ReadingInteractionDto)', () {
      final it = ReadingInteraction.fromJson({
        'id': 1, 'type': 'CharacterLetter', 'kind': null, 'targetAge': 6, 'maxChoices': 2, 'graded': true,
        'maxVoiceRetries': 2, 'instruction': 'Chọn chữ', 'characterImageUrl': 'c.png',
        'maskedName': 'T_ỏ', 'nameUnits': ['T', null, 'ỏ'],
        'letterOptions': [{'id': 41, 'text': 'h', 'soundAudioUrl': 'h.mp3'}],
        'speakerLine': 'Tớ đói', 'speakers': [{'id': 5, 'name': 'Thỏ', 'imageUrl': null, 'nameAudioUrl': 'n.mp3'}],
        'searchImageUrl': 's.png', 'searchTarget': 'cái nón',
        'statements': [{'id': 7, 'text': 'Thỏ đội nón', 'audioUrl': null}],
        'actionItems': [{'id': 8, 'name': 'Nón', 'imageUrl': 'n.png', 'audioUrl': null}],
        'actionTarget': {'id': 9, 'name': 'Giỏ'},
        'wordCards': [{'id': 10, 'text': 'con thỏ'}], 'slotCount': 4,
        'characters': ['Thỏ', 'Gấu'],
        'lines': [{'id': 11, 'speaker': 'Thỏ', 'text': 'Chào', 'audioUrl': 'l.mp3', 'wordTimings': '[]'}],
        'passage': 'Đoạn', 'effects': [{'id': 12, 'text': 'Thỏ trốn'}], 'causes': [{'id': 13, 'text': 'Sói đến'}],
        'sceneImageUrl': 'sc.png', 'situation': 'Thỏ quyết định',
        'verdicts': [{'code': 'reasonable', 'label': 'Hợp lý'}],
        'reasons': [{'id': 14, 'text': 'Vì...'}],
        'retoldSentences': [{'index': 0, 'text': 'Câu 1'}],
        'nodes': [{'id': 15, 'name': 'Thỏ', 'imageUrl': null, 'audioUrl': null}],
        'edges': [{'index': 0, 'fromNodeId': 15, 'toNodeId': 16}],
        'cards': [{'id': 17, 'text': 'giúp đỡ'}], 'editSentences': [{'id': 18, 'text': 'Câu'}], 'keepLimit': 3,
        'question': 'Nếu...?', 'outcomes': [{'id': 19, 'text': 'Thì...'}],
        'allowsFreeAnswer': true, 'freeAnswerMaxLength': 100,
        'audioUrls': {'name': 'name.mp3'}, 'audioWordTimings': {'name': '[{"word":"Thỏ","start":0}]'},
        'options': [],
      });
      expect(it.nameUnits, ['T', null, 'ỏ']);
      expect(it.letterOptions!.single.soundAudioUrl, 'h.mp3');
      expect(it.speakers!.single.nameAudioUrl, 'n.mp3');
      expect(it.statements!.single.text, 'Thỏ đội nón');
      expect(it.actionTarget!.name, 'Giỏ');
      expect(it.wordCards!.single.text, 'con thỏ');
      expect(it.lines!.single.wordTimings, '[]');
      expect(it.verdicts!.single.code, 'reasonable');
      expect(it.edges!.single.toNodeId, 16);
      expect(it.audioWordTimings['name'], contains('Thỏ'));
      expect(it.allowsFreeAnswer, isTrue);
      expect(it.maxChoices, 2);
    });

    test('ReadingInteraction thiếu trường mới: giá trị mặc định an toàn (Backend cũ)', () {
      final it = ReadingInteraction.fromJson({'id': 1, 'type': 'Checkpoint'});
      expect(it.maxChoices, 1);
      expect(it.graded, isTrue);
      expect(it.audioWordTimings, isEmpty);
      expect(it.statements, isNull);
    });

    test('ListeningAttemptResult.fromJson trường tuổi 7–9', () {
      final r = ListeningAttemptResult.fromJson({
        'interactionId': 6, 'type': 'PictureSearch', 'matched': false, 'canRetry': false, 'revealed': true,
        'completed': true, 'optionId': 3, 'correctOptionId': 4, 'correctTruth': false,
        'revealHotspot': {'x': 0.1, 'y': 0.2, 'w': 0.3, 'h': 0.4}, 'revealImageUrl': 'r.png',
        'sentenceAudioUrl': 's.mp3', 'sentenceWordTimings': '[]',
        'clueSpans': [{'start': 1, 'end': 4}], 'chainSentences': [{'effectOptionId': 2, 'text': 'Vì… nên…'}],
        'edgeResults': [{'edgeIndex': 0, 'matched': true, 'acceptedCardOptionId': 9}],
        'explanations': [{'optionId': 1, 'text': 'Vì quan trọng'}],
        'sourceSpan': {'start': 0, 'end': 5}, 'modelSentenceAudioUrls': ['a.mp3'],
        'replaySceneIndexes': [],
      });
      expect(r.revealHotspot!.h, 0.4);
      expect(r.completed, isTrue);
      expect(r.correctTruth, isFalse);
      expect(r.clueSpans!.single.end, 4);
      expect(r.chainSentences!.single.effectOptionId, 2);
      expect(r.edgeResults!.single.acceptedCardOptionId, 9);
      expect(r.explanations!.single.text, 'Vì quan trọng');
      expect(r.sourceSpan!.end, 5);
    });

    test('ListeningAttemptRequest.toJson chỉ gửi trường đã điền', () {
      expect(const ListeningAttemptRequest().toJson(), isEmpty);
      expect(const ListeningAttemptRequest(optionId: 3, truth: false).toJson(), {'optionId': 3, 'truth': false});
      expect(const ListeningAttemptRequest(x: 0.5, y: 0.25).toJson(), {'x': 0.5, 'y': 0.25});
      expect(
        const ListeningAttemptRequest(
          freeVoice: true, verdict: 'notYet',
          placements: [InteractionPlacement(edgeIndex: 0, cardOptionId: 7)],
        ).toJson(),
        {'verdict': 'notYet', 'freeVoice': true, 'placements': [{'edgeIndex': 0, 'cardOptionId': 7}]},
      );
    });
  });
}
