import 'package:flutter_test/flutter_test.dart';

import 'package:ai_storytelling_mobile/features/learning/presentation/learning_widgets.dart';
import 'package:ai_storytelling_mobile/models/learning_insights_dto.dart';

void main() {
  group('learningDuration', () {
    test('30 giây trả về dưới 1 phút', () {
      expect(learningDuration(30), equals('dưới 1 phút'));
    });

    test('125 giây trả về 2 phút', () {
      expect(learningDuration(125), equals('2 phút'));
    });

    test('3600 giây trả về 1 giờ', () {
      expect(learningDuration(3600), equals('1 giờ'));
    });

    test('3780 giây trả về 1 giờ 3 phút', () {
      expect(learningDuration(3780), equals('1 giờ 3 phút'));
    });
  });

  group('ParentReadingOverviewDto.fromJson', () {
    final fullJson = <String, dynamic>{
      'completedSessions': 3,
      'totalTimeSpentSeconds': 600,
      'averageQuizBestPercent': 80.0,
      'feelingCounts': {'Like': 2},
      'emotionCounts': {'Happy': 1},
      'expEarned': 50,
      'readAloudGoodPercent': 70.5,
    };

    test('JSON đầy đủ đọc đúng completedSessions', () {
      final dto = ParentReadingOverviewDto.fromJson(fullJson);
      expect(dto.completedSessions, equals(3));
    });

    test('JSON đầy đủ đọc đúng totalTimeSpentSeconds', () {
      final dto = ParentReadingOverviewDto.fromJson(fullJson);
      expect(dto.totalTimeSpentSeconds, equals(600));
    });

    test('JSON đầy đủ đọc đúng averageQuizBestPercent', () {
      final dto = ParentReadingOverviewDto.fromJson(fullJson);
      expect(dto.averageQuizBestPercent, equals(80.0));
    });

    test('JSON đầy đủ đọc đúng feelingCounts', () {
      final dto = ParentReadingOverviewDto.fromJson(fullJson);
      expect(dto.feelingCounts, equals({'Like': 2}));
    });

    test('JSON đầy đủ đọc đúng emotionCounts', () {
      final dto = ParentReadingOverviewDto.fromJson(fullJson);
      expect(dto.emotionCounts, equals({'Happy': 1}));
    });

    test('JSON đầy đủ đọc đúng expEarned', () {
      final dto = ParentReadingOverviewDto.fromJson(fullJson);
      expect(dto.expEarned, equals(50));
    });

    test('JSON đầy đủ đọc đúng readAloudGoodPercent', () {
      final dto = ParentReadingOverviewDto.fromJson(fullJson);
      expect(dto.readAloudGoodPercent, equals(70.5));
    });

    final partialJson = <String, dynamic>{
      'completedSessions': 1,
      'averageQuizBestPercent': null,
      'readAloudGoodPercent': null,
    };

    test('trường null trả về averageQuizBestPercent là null', () {
      final dto = ParentReadingOverviewDto.fromJson(partialJson);
      expect(dto.averageQuizBestPercent, isNull);
    });

    test('trường null trả về readAloudGoodPercent là null', () {
      final dto = ParentReadingOverviewDto.fromJson(partialJson);
      expect(dto.readAloudGoodPercent, isNull);
    });

    test('trường vắng mặt trả về totalTimeSpentSeconds bằng 0', () {
      final dto = ParentReadingOverviewDto.fromJson(partialJson);
      expect(dto.totalTimeSpentSeconds, equals(0));
    });

    test('trường vắng mặt trả về feelingCounts rỗng', () {
      final dto = ParentReadingOverviewDto.fromJson(partialJson);
      expect(dto.feelingCounts, isEmpty);
    });

    test('trường vắng mặt trả về emotionCounts rỗng', () {
      final dto = ParentReadingOverviewDto.fromJson(partialJson);
      expect(dto.emotionCounts, isEmpty);
    });

    test('trường vắng mặt trả về expEarned bằng 0', () {
      final dto = ParentReadingOverviewDto.fromJson(partialJson);
      expect(dto.expEarned, equals(0));
    });

    test('JSON rỗng trả về completedSessions bằng 0', () {
      final dto = ParentReadingOverviewDto.fromJson(<String, dynamic>{});
      expect(dto.completedSessions, equals(0));
    });

    test('JSON rỗng trả về feelingCounts rỗng', () {
      final dto = ParentReadingOverviewDto.fromJson(<String, dynamic>{});
      expect(dto.feelingCounts, isEmpty);
    });

    test('JSON rỗng trả về averageQuizBestPercent là null', () {
      final dto = ParentReadingOverviewDto.fromJson(<String, dynamic>{});
      expect(dto.averageQuizBestPercent, isNull);
    });
  });

  group('ChildSkillProfileDto.fromJson', () {
    final fullJson = <String, dynamic>{
      'skills': [
        {
          'code': 'A',
          'name': 'Nghe',
          'scoringMode': 'C',
          'label': 'L',
          'labelText': 'Tốt',
          'score': 75.0,
          'validTurns': 2,
          'storyCount': 1,
          'participatedCount': 1,
          'voice': {
            'recordings': 2,
            'goodWords': 3,
            'retryWords': 1,
            'skippedWords': 0,
            'totalWords': 4,
          },
          'note': 'ghi chú',
        },
      ],
      'message': 'Thông điệp',
    };

    test('JSON đầy đủ có 1 phần tử trong skills', () {
      final dto = ChildSkillProfileDto.fromJson(fullJson);
      expect(dto.skills.length, equals(1));
    });

    test('JSON đầy đủ đọc đúng tên kỹ năng', () {
      final dto = ChildSkillProfileDto.fromJson(fullJson);
      expect(dto.skills[0].name, equals('Nghe'));
    });

    test('JSON đầy đủ đọc đúng điểm kỹ năng', () {
      final dto = ChildSkillProfileDto.fromJson(fullJson);
      expect(dto.skills[0].score, equals(75.0));
    });

    test('JSON đầy đủ đọc đúng voice.totalWords', () {
      final dto = ChildSkillProfileDto.fromJson(fullJson);
      expect(dto.skills[0].voice?.totalWords, equals(4));
    });

    test('JSON đầy đủ đọc đúng message', () {
      final dto = ChildSkillProfileDto.fromJson(fullJson);
      expect(dto.message, equals('Thông điệp'));
    });

    final partialJson = <String, dynamic>{
      'skills': [
        {'name': 'Đọc', 'score': null, 'voice': null, 'note': null},
      ],
      'message': null,
    };

    test('trường null trả về skills[0].score là null', () {
      final dto = ChildSkillProfileDto.fromJson(partialJson);
      expect(dto.skills[0].score, isNull);
    });

    test('trường null trả về skills[0].voice là null', () {
      final dto = ChildSkillProfileDto.fromJson(partialJson);
      expect(dto.skills[0].voice, isNull);
    });

    test('trường null trả về skills[0].note là null', () {
      final dto = ChildSkillProfileDto.fromJson(partialJson);
      expect(dto.skills[0].note, isNull);
    });

    test('trường null trả về message là null', () {
      final dto = ChildSkillProfileDto.fromJson(partialJson);
      expect(dto.message, isNull);
    });

    test('trường vắng mặt trả về skills[0].storyCount bằng 0', () {
      final dto = ChildSkillProfileDto.fromJson(partialJson);
      expect(dto.skills[0].storyCount, equals(0));
    });

    test('JSON rỗng trả về skills rỗng', () {
      final dto = ChildSkillProfileDto.fromJson(<String, dynamic>{});
      expect(dto.skills, isEmpty);
    });

    test('JSON rỗng trả về message là null', () {
      final dto = ChildSkillProfileDto.fromJson(<String, dynamic>{});
      expect(dto.message, isNull);
    });
  });
}
