import 'package:flutter_test/flutter_test.dart';

import 'package:ai_storytelling_mobile/features/kid/interaction/kid_interaction_screen.dart';
import 'package:ai_storytelling_mobile/features/kid/interaction/kid_stage.dart';
import 'package:ai_storytelling_mobile/models/child_interaction_dto.dart';

List<InteractionOption> _opts(int n) => [
  for (var i = 0; i < n; i++) InteractionOption(id: 100 + i, text: 'o$i', audioUrl: 'o$i.mp3'),
];

List<int> _order(int id, int n) =>
    kidShownOptions(ReadingInteraction(id: id, options: _opts(n))).map((o) => o.id - 100).toList();

void main() {
  test('kidSeeded: mulberry32 cùng giá trị với web (Math.imul, >>> 32 bit)', () {
    expect(kidSeeded(1)(), closeTo(0.6270739405881613, 1e-15));
    expect(kidSeeded(7)(), closeTo(0.011704753153026104, 1e-15));
    expect(kidSeeded(4294967295)(), closeTo(0.8964226141106337, 1e-15));
  });

  test('kidShownOptions: thứ tự y hệt web shuffle(options, seeded(id))', () {
    // Giá trị tính sẵn bằng node từ kit.ts / shuffle.ts.
    expect(_order(1, 3), [2, 0, 1]);
    expect(_order(7, 3), [1, 2, 0]);
    expect(_order(42, 4), [0, 3, 1, 2]);
    expect(_order(1001, 3), [1, 2, 0]);
    expect(_order(123456789, 5), [4, 0, 2, 3, 1]);
    expect(_order(4294967295, 4), [2, 1, 0, 3]);
    expect(_order(2, 2), [1, 0]);
    expect(_order(99, 6), [5, 0, 3, 2, 4, 1]);
    expect(_order(5, 1), [0]);
    expect(_order(5, 0), isEmpty);
  });

  test('kidIntroAudio: câu hỏi chỉ đọc prompt HOẶC hướng dẫn, rồi đáp án đã xáo', () {
    const base = ReadingInteraction(id: 1, type: 'Checkpoint', prompt: 'Ai?', instruction: 'Chọn nhé');
    final both = base.copyWith(audioUrls: {'prompt': 'p.mp3', 'instruction': 'i.mp3'}, options: _opts(3));
    expect(kidIntroAudio(both).map((e) => e.$2), ['p.mp3', 'o2.mp3', 'o0.mp3', 'o1.mp3']);
    expect(kidIntroAudio(both).first.$1, 'prompt'); // khoá của câu ở đầu khung -> chữ sáng theo giọng
    final onlyInstruction = base.copyWith(audioUrls: {'instruction': 'i.mp3'});
    expect(kidIntroAudio(onlyInstruction).map((e) => e.$2), ['i.mp3']);
  });

  test('kidIntroAudio: từng loại theo intro của web', () {
    ReadingInteraction mk(String type, {Map<String, String> u = const {}, List<InteractionOption>? options, int? voice}) =>
        ReadingInteraction(id: 1, type: type, prompt: 'P', audioUrls: {'prompt': 'p.mp3', 'instruction': 'i.mp3', ...u},
            options: options ?? const [], maxVoiceRetries: voice, modelAudioUrl: 'm.mp3');
    List<String?> urls(ReadingInteraction it) => kidIntroAudio(it).map((e) => e.$2).toList();

    expect(urls(mk('InferenceQuestion', u: {'text': 't.mp3'}, options: _opts(3))), ['p.mp3', 't.mp3', 'o2.mp3', 'o0.mp3', 'o1.mp3']);
    expect(urls(mk('SceneTitle', options: _opts(3))), ['p.mp3', 'o2.mp3', 'o0.mp3', 'o1.mp3']);
    expect(urls(mk('WhoSaidIt', u: {'text': 't.mp3'})), ['p.mp3', 't.mp3']);
    expect(urls(mk('CharacterLetter', u: {'name': 'n.mp3'})), ['p.mp3', 'n.mp3']);
    expect(urls(mk('RolePlay', voice: 2)), ['p.mp3', 'm.mp3']);
    expect(urls(mk('RolePlay')), ['p.mp3']); // maxVoiceRetries == null: không đọc giọng mẫu
    expect(urls(mk('FillBlank', u: {'text': 't.mp3'})), ['p.mp3']);
    expect(urls(mk('CauseEffect')), ['i.mp3']);
    expect(urls(mk('RelationshipMap')), ['i.mp3']);
    expect(urls(mk('CharacterTrial', u: {'text': 't.mp3'})), ['i.mp3', 't.mp3']);
    expect(urls(mk('FindWrongDetail', u: {'text': 't.mp3'})), ['i.mp3', 't.mp3']);
    expect(urls(mk('WhatIf', u: {'text': 't.mp3'})), ['i.mp3', 't.mp3']);
    expect(urls(mk('ProblemPlan')), ['i.mp3', 'p.mp3']);
    expect(urls(mk('ConsequenceChain', u: {'text': 't.mp3'})), ['p.mp3', 't.mp3']);
    expect(urls(mk('CompareTable')), ['p.mp3']);
    expect(urls(mk('ParallelTracks')), ['p.mp3']);
    // LogicPuzzle: câu hỏi, dữ kiện, rồi đáp án theo thứ tự gốc.
    final puzzle = mk('LogicPuzzle', options: _opts(2)).copyWith(facts: const [InteractionFact(id: 1, text: 'F', audioUrl: 'f1.mp3')]);
    expect(urls(puzzle), ['p.mp3', 'f1.mp3', 'o0.mp3', 'o1.mp3']);
  });

  test('kidQuestionOf: loại heading=instruction chỉ hiện hướng dẫn; còn lại prompt > hướng dẫn > question', () {
    const it = ReadingInteraction(id: 1, prompt: 'P', instruction: 'I', question: 'Q');
    expect(kidQuestionOf(it.copyWith(type: 'WhatIf')), ('I', 'instruction'));
    expect(kidQuestionOf(it.copyWith(type: 'StoryEditor')), ('I', 'instruction'));
    expect(kidQuestionOf(it.copyWith(type: 'Checkpoint')), ('P', 'prompt'));
    expect(kidQuestionOf(const ReadingInteraction(id: 1, type: 'Checkpoint', instruction: 'I')), ('I', 'instruction'));
    expect(kidQuestionOf(const ReadingInteraction(id: 1, type: 'Checkpoint', question: 'Q')), ('Q', 'prompt'));
  });
}
