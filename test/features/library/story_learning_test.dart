import 'package:flutter_test/flutter_test.dart';

import 'package:ai_storytelling_mobile/features/library/data/library_logic.dart';
import 'package:ai_storytelling_mobile/features/library/data/story_learning_logic.dart';
import 'package:ai_storytelling_mobile/models/community_learning_preview_dto.dart';

void main() {
  group('learningByPage', () {
    test('1. Khop sceneIndex: pages co sceneIndex 1, 2, 3; item sceneIndex 2 -> khoa 1', () {
      final pages = [
        (text: 'p0', images: const <String>[], audio: const <String>[], sceneIndex: 1),
        (text: 'p1', images: const <String>[], audio: const <String>[], sceneIndex: 2),
        (text: 'p2', images: const <String>[], audio: const <String>[], sceneIndex: 3),
      ];
      final item = ListeningPreviewItemDto(id: 1, type: 'ReadAloud', sceneIndex: 2);

      final result = learningByPage(pages, [item]);

      expect(result[1], contains(item));
      expect(result.containsKey(0), isFalse);
      expect(result.containsKey(2), isFalse);
    });

    test('2. Trang chi co chu (sceneIndex null) dung vi tri: pages [null, null]; item sceneIndex 1 -> khoa 1', () {
      final pages = [
        (text: 'p0', images: const <String>[], audio: const <String>[], sceneIndex: null),
        (text: 'p1', images: const <String>[], audio: const <String>[], sceneIndex: null),
      ];
      final item = ListeningPreviewItemDto(id: 1, type: 'ReadAloud', sceneIndex: 1);

      final result = learningByPage(pages, [item]);

      expect(result[1], contains(item));
      expect(result.containsKey(0), isFalse);
    });

    test(
        '3. Trang chi co chu xen voi trang co tranh: pages [1, null, 3]; item 3 -> khoa 2; item 2 khong co sceneIndex hieu luc -> khoa 2',
        () {
      final pages = [
        (text: 'p0', images: const <String>[], audio: const <String>[], sceneIndex: 1),
        (text: 'p1', images: const <String>[], audio: const <String>[], sceneIndex: null),
        (text: 'p2', images: const <String>[], audio: const <String>[], sceneIndex: 3),
      ];
      final item3 = ListeningPreviewItemDto(id: 1, type: 'ReadAloud', sceneIndex: 3);
      final item2 = ListeningPreviewItemDto(id: 2, type: 'ReadAloud', sceneIndex: 2);

      final result = learningByPage(pages, [item3, item2]);

      expect(result[2], equals([item3, item2]));
      expect(result.containsKey(0), isFalse);
      expect(result.containsKey(1), isFalse);
    });

    test('4. Item sceneIndex null -> trang cuoi', () {
      final pages = [
        (text: 'p0', images: const <String>[], audio: const <String>[], sceneIndex: 1),
        (text: 'p1', images: const <String>[], audio: const <String>[], sceneIndex: 2),
      ];
      final item = ListeningPreviewItemDto(id: 1, type: 'ReadAloud', sceneIndex: null);

      final result = learningByPage(pages, [item]);

      expect(result[1], contains(item));
      expect(result.containsKey(0), isFalse);
    });

    test('5. Item lac (sceneIndex 99 khong khop) -> trang cuoi', () {
      final pages = [
        (text: 'p0', images: const <String>[], audio: const <String>[], sceneIndex: 1),
        (text: 'p1', images: const <String>[], audio: const <String>[], sceneIndex: 2),
      ];
      final item = ListeningPreviewItemDto(id: 1, type: 'ReadAloud', sceneIndex: 99);

      final result = learningByPage(pages, [item]);

      expect(result[1], contains(item));
      expect(result.containsKey(0), isFalse);
    });

    test('6. Trung sceneIndex: pages [1, 1]; item sceneIndex 1 -> khoa 0 (trang dau tien)', () {
      final pages = [
        (text: 'p0', images: const <String>[], audio: const <String>[], sceneIndex: 1),
        (text: 'p1', images: const <String>[], audio: const <String>[], sceneIndex: 1),
      ];
      final item = ListeningPreviewItemDto(id: 1, type: 'ReadAloud', sceneIndex: 1);

      final result = learningByPage(pages, [item]);

      expect(result[0], contains(item));
      expect(result.containsKey(1), isFalse);
    });

    test('7. pages rong -> map rong (isEmpty)', () {
      final pages = <PreviewPage>[];
      final item = ListeningPreviewItemDto(id: 1, type: 'ReadAloud', sceneIndex: 1);

      final result = learningByPage(pages, [item]);

      expect(result.isEmpty, isTrue);
    });
  });

  group('quizChoiceIsRight', () {
    test('8. Multiple Paris paris -> true (trim + hoa thuong)', () {
      expect(quizChoiceIsRight('Multiple', ' Paris ', 'paris'), isTrue);
    });

    test('9. Multiple Lyon Paris -> false', () {
      expect(quizChoiceIsRight('Multiple', 'Lyon', 'Paris'), isFalse);
    });

    test('10. TrueFalse Dung true -> true', () {
      expect(quizChoiceIsRight('TrueFalse', 'Đúng', 'true'), isTrue);
    });

    test('11. TrueFalse Sai true -> false', () {
      expect(quizChoiceIsRight('TrueFalse', 'Sai', 'true'), isFalse);
    });

    test('12. TrueFalse false Sai -> true', () {
      expect(quizChoiceIsRight('TrueFalse', 'false', 'Sai'), isTrue);
    });

    test('13. TrueFalse TRUE dung -> true', () {
      expect(quizChoiceIsRight('TrueFalse', 'TRUE', 'dung'), isTrue);
    });

    test('14. Multiple A null -> false', () {
      expect(quizChoiceIsRight('Multiple', 'A', null), isFalse);
    });
  });
}
