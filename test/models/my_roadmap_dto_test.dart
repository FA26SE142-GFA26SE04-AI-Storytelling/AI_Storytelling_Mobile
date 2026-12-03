import 'package:flutter_test/flutter_test.dart';

import 'package:ai_storytelling_mobile/models/child_roadmap_dto.dart';
import 'package:ai_storytelling_mobile/models/my_roadmap_dto.dart';

void main() {
  test('MyRoadmapDto đọc được dữ liệu thật: open không có isLocked', () {
    // Rút gọn từ GET /MyRoadmap của Backend (12/11/2026): "open" thiếu trường isLocked.
    final dto = MyRoadmapDto.fromJson({
      'openStories': [
        {
          'storyId': 908,
          'title': 'Chuyến phiêu lưu của Sóc Bông và Thỏ Trắng',
          'coverImageUrl': 'https://example.com/a.png#crop=0.19,0.12,0.31,0.74',
          'note': null,
          'expectedBy': null,
        },
      ],
      'upcoming': <dynamic>[],
      'done': [
        {
          'storyId': 911,
          'title': 'Rùa và thỏ',
          'coverImageUrl': null,
          'completedAt': '2026-11-08T10:16:59Z',
        },
      ],
      'completedCount': 1,
      'totalCount': 2,
      'isFinished': false,
    });

    expect(dto.openStories.first.storyId, 908);
    expect(dto.openStories.first.isLocked, isFalse);
    expect(dto.done, hasLength(1));
  });

  test(
    'Backend mới trả danh sách openStories / openItems: giữ đủ mọi truyện',
    () {
      final kid = MyRoadmapDto.fromJson({
        'openStories': [
          {'storyId': 5, 'title': 'A', 'stage': 2},
          {'storyId': 6, 'title': 'B', 'stage': 2},
        ],
      });
      expect(kid.openStories.map((e) => e.storyId), [5, 6]);

      final parent = ChildRoadmapDto.fromJson({
        'childProfileId': 1,
        'openItems': [
          {'id': 9, 'storyId': 7, 'status': 'Open', 'position': 1},
        ],
        'currentStage': 1,
      });
      expect(parent.openItems.single.storyId, 7);
      expect(
        MyRoadmapDto.fromJson({'openStories': <dynamic>[]}).openStories,
        isEmpty,
      );

      final two = ChildRoadmapDto.fromJson({
        'childProfileId': 1,
        'openItems': [
          {'id': 1, 'storyId': 7, 'status': 'Open'},
          {'id': 2, 'storyId': 8, 'status': 'Open'},
        ],
      });
      expect(two.openItems, hasLength(2));
    },
  );

  test('Dạng cũ chỉ có `open` vẫn đọc được thành danh sách 1 truyện', () {
    final dto = MyRoadmapDto.fromJson({
      'open': {'storyId': 3, 'title': 'C'},
    });
    expect(dto.openStories.single.storyId, 3);
  });
}
