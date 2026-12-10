import 'package:flutter_test/flutter_test.dart';

import 'package:ai_storytelling_mobile/models/community_learning_preview_dto.dart';

void main() {
  test('GET /stories/{id}/review/listening: role của lựa chọn là số vẫn đọc được tương tác', () {
    // Rút gọn từ phản hồi thật (truyện 911): role = 0/1/2 làm hỏng cả màn xem trước khi DTO khai role là String.
    final dto = ListeningPreviewDto.fromJson({
      'storyId': 911,
      'items': [
        {
          'id': 956, 'targetAge': 7, 'type': 'FollowAction', 'sceneIndex': 3, 'kind': null, 'prompt': 'Mang bình tưới đến chậu',
          'options': [
            {'id': 1057, 'sortOrder': 1, 'text': 'chiếc bình tưới màu xanh', 'isMatch': true, 'role': 1},
            {'id': 1060, 'sortOrder': 4, 'text': 'chiếc chậu màu đỏ', 'isMatch': false, 'role': 2},
          ],
        },
      ],
      'ageSets': [
        {'targetAge': 7, 'items': [{'id': 954, 'type': 'TrueFalse', 'sceneIndex': 1, 'options': [{'id': 1051, 'sortOrder': 1, 'text': 'Đúng', 'role': 0}]}]},
      ],
    });
    expect(dto.items.single.type, 'FollowAction');
    expect(dto.items.single.options.map((o) => o.text), ['chiếc bình tưới màu xanh', 'chiếc chậu màu đỏ']);
    expect(dto.ageSets.single.items.single.options.single.text, 'Đúng');
  });
}
