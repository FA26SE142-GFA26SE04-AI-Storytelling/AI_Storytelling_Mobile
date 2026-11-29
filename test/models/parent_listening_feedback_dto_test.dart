import 'package:flutter_test/flutter_test.dart';

import 'package:ai_storytelling_mobile/models/parent_reading_feedback_dto.dart';

void main() {
  test('đọc listeningInteractions đủ các trường theo loại', () {
    final dto = ParentReadingFeedbackItemDto.fromJson({
      'sessionId': 1,
      'storyId': 2,
      'title': 'T',
      'listeningInteractions': [
        {
          'interactionId': 7,
          'targetAge': 9,
          'type': 'CharacterTrial',
          'prompt': 'Thỏ vào rừng',
          'choiceCount': 1,
          'graded': false,
          'choices': [
            {
              'selectedOptionId': 3,
              'answerText': 'Vì muốn giúp bạn',
              'isMatch': null,
              'answeredAt': '2026-11-27T08:00:00Z',
              'truth': null,
              'actionTargetOptionId': null,
              'orderedOptionIds': [4, 5],
            },
          ],
          'taps': [
            {'x': 0.25, 'y': 0.5, 'isMatch': true, 'answeredAt': '2026-11-27T08:00:00Z'},
          ],
          'verdict': 'notYet',
          'reasonText': 'Vì muốn giúp bạn',
          'freeText': null,
          'hasFreeVoice': true,
          'placements': [
            {'edgeIndex': 1, 'cardOptionId': 9, 'cardText': 'giúp đỡ', 'matched': false},
          ],
          'keptSentences': ['A.'],
          'steps': {'sound': 'tried', 'trace': null},
          'wordStatuses': ['Good', 'Retry'],
          'unclearWords': ['bé'],
          'speaker': null,
          'lines': [
            {
              'optionId': 11,
              'text': 'Chào',
              'wordStatuses': ['Good'],
              'unclearWords': [],
              'recordedAt': '2026-11-27T08:01:00Z',
            },
          ],
        },
      ],
    });
    final it = dto.listeningInteractions.single;
    expect(it.type, 'CharacterTrial');
    expect(it.targetAge, 9);
    expect(it.graded, isFalse);
    expect(it.choices.single.answerText, 'Vì muốn giúp bạn');
    expect(it.choices.single.orderedOptionIds, [4, 5]);
    expect(it.choices.single.answeredAt, DateTime.utc(2026, 11, 27, 8));
    expect(it.taps.single.x, 0.25);
    expect(it.verdict, 'notYet');
    expect(it.hasFreeVoice, isTrue);
    expect(it.placements.single.cardText, 'giúp đỡ');
    expect(it.placements.single.matched, isFalse);
    expect(it.steps, {'sound': 'tried', 'trace': null});
    expect(it.unclearWords, ['bé']);
    expect(it.lines.single.text, 'Chào');
  });

  test('Backend cũ không có listeningInteractions thì là danh sách rỗng', () {
    final dto = ParentReadingFeedbackItemDto.fromJson({'sessionId': 1, 'storyId': 2, 'title': 'T'});
    expect(dto.listeningInteractions, isEmpty);
  });

  test('ParentListeningPlacementDto parse đủ slotKey, positive, limitation', () {
    final placement = ParentListeningPlacementDto.fromJson({
      'edgeIndex': 0,
      'cardOptionId': 3,
      'cardText': 'Hỏi bạn bè',
      'matched': true,
      'slotKey': 'slot:1',
      'positive': 'Nhanh',
      'limitation': 'Chưa chắc chắn',
    });
    expect(placement.slotKey, 'slot:1');
    expect(placement.positive, 'Nhanh');
    expect(placement.limitation, 'Chưa chắc chắn');
  });

  test('ParentListeningPlacementDto thiếu slotKey/positive/limitation thì đều null', () {
    final placement = ParentListeningPlacementDto.fromJson({
      'edgeIndex': 0,
      'cardOptionId': 3,
      'cardText': 'Hỏi bạn bè',
    });
    expect(placement.slotKey, isNull);
    expect(placement.positive, isNull);
    expect(placement.limitation, isNull);
  });
}
