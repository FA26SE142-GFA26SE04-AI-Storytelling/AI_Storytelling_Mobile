import 'package:dio/dio.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/network/api_exception.dart';
import '../../../core/network/dio_client.dart';
import '../../../models/learning_insights_dto.dart';
import '../../../models/parent_reading_feedback_dto.dart';
import '../../../models/parent_story_summary_dto.dart';
import '../../../models/story_wish_dto.dart';

/// Dữ liệu tab Học tập của phụ huynh. Truyện đã đọc xong và lộ trình dùng
/// [HomeRepository].
abstract class LearningRepository {
  /// GET /ParentStorySummary/{childId}: phần bé kể lại, mới nhất trước.
  Future<ParentStorySummaryPageDto> fetchSummaries(
    int childId, {
    int pageIndex = 1,
    int pageSize = 20,
  });

  /// DELETE /ParentStorySummary/{childId}/{summaryId}: xoá bản ghi âm và phần kể lại.
  Future<void> deleteSummary(int childId, int summaryId);

  /// GET /ParentReadingFeedback/{childId}/sessions/{sessionId}/reflection:
  /// cảm xúc, cảnh thích nhất và lời bé gửi sau một lần đọc.
  Future<ParentStoryReflectionDto> fetchReflection(int childId, int sessionId);

  /// GET /parent/wishes?childProfileId=: mọi điều ước bé đã gửi.
  Future<List<ParentWish>> fetchWishes(int childId);

  /// GET /Story/{id}: chỉ lấy ảnh bìa cho các bước lộ trình.
  Future<String?> fetchStoryCover(int storyId);

  /// GET /ParentReadingFeedback/{childId}/overview: tổng quan đọc của bé.
  Future<ParentReadingOverviewDto> fetchReadingOverview(int childId);

  /// GET /ChildRoadmap/{childId}/skills: hồ sơ kỹ năng của bé.
  Future<ChildSkillProfileDto> fetchSkills(int childId);

  /// GET /ChildRoadmap/{childId}/enrollments: các lộ trình bé đang tham gia.
  Future<List<ChildRoadmapEnrollmentDto>> fetchEnrollments(int childId);

  /// GET /ChildRoadmap/{childId}/recommendations: gợi ý lộ trình cho bé.
  Future<ChildRoadmapRecommendationsDto> fetchRecommendations(int childId);
}

class ApiLearningRepository implements LearningRepository {
  ApiLearningRepository({required this.dio});

  final Dio dio;

  dynamic _unwrap(Response<dynamic> response) {
    final body = response.data as Map<String, dynamic>?;
    if (body == null || body['success'] != true) {
      final msg = (body?['message'] as String?)?.trim();
      throw ApiException(
        statusCode: response.statusCode,
        message: (msg != null && msg.isNotEmpty)
            ? msg
            : 'Có lỗi xảy ra. Vui lòng thử lại.',
      );
    }
    return body['data'];
  }

  @override
  Future<ParentStorySummaryPageDto> fetchSummaries(
    int childId, {
    int pageIndex = 1,
    int pageSize = 20,
  }) => runApi(() async {
    final response = await dio.get<dynamic>(
      '/ParentStorySummary/$childId',
      queryParameters: {'pageIndex': pageIndex, 'pageSize': pageSize},
    );
    final data = _unwrap(response);
    if (data == null) return const ParentStorySummaryPageDto();
    return ParentStorySummaryPageDto.fromJson(data as Map<String, dynamic>);
  });

  @override
  Future<ParentStoryReflectionDto> fetchReflection(
    int childId,
    int sessionId,
  ) => runApi(() async {
    final data = _unwrap(
      await dio.get<dynamic>(
        '/ParentReadingFeedback/$childId/sessions/$sessionId/reflection',
      ),
    );
    if (data == null) return ParentStoryReflectionDto(sessionId: sessionId);
    return ParentStoryReflectionDto.fromJson(data as Map<String, dynamic>);
  });

  @override
  Future<void> deleteSummary(int childId, int summaryId) => runApi(() async {
    _unwrap(
      await dio.delete<dynamic>('/ParentStorySummary/$childId/$summaryId'),
    );
  });

  @override
  Future<List<ParentWish>> fetchWishes(int childId) => runApi(() async {
    final response = await dio.get<dynamic>(
      '/parent/wishes',
      queryParameters: {'childProfileId': childId},
    );
    final data = _unwrap(response) as List<dynamic>? ?? const [];
    return data
        .map((e) => ParentWish.fromJson(e as Map<String, dynamic>))
        .toList();
  });

  @override
  Future<String?> fetchStoryCover(int storyId) => runApi(() async {
    final data = _unwrap(await dio.get<dynamic>('/Story/$storyId'));
    return (data as Map<String, dynamic>?)?['coverImageUrl'] as String?;
  });

  @override
  Future<ParentReadingOverviewDto> fetchReadingOverview(int childId) =>
      runApi(() async {
        final response = await dio.get<dynamic>(
          '/ParentReadingFeedback/$childId/overview',
        );
        final data = _unwrap(response);
        if (data == null) {
          return ParentReadingOverviewDto.fromJson(<String, dynamic>{});
        }
        return ParentReadingOverviewDto.fromJson(data as Map<String, dynamic>);
      });

  @override
  Future<ChildSkillProfileDto> fetchSkills(int childId) => runApi(() async {
    final response = await dio.get<dynamic>('/ChildRoadmap/$childId/skills');
    final data = _unwrap(response);
    if (data == null) {
      return ChildSkillProfileDto.fromJson(<String, dynamic>{});
    }
    return ChildSkillProfileDto.fromJson(data as Map<String, dynamic>);
  });

  @override
  Future<List<ChildRoadmapEnrollmentDto>> fetchEnrollments(int childId) =>
      runApi(() async {
        final response = await dio.get<dynamic>(
          '/ChildRoadmap/$childId/enrollments',
        );
        final data = _unwrap(response) as List<dynamic>? ?? const [];
        return data
            .map(
              (e) =>
                  ChildRoadmapEnrollmentDto.fromJson(e as Map<String, dynamic>),
            )
            .toList();
      });

  @override
  Future<ChildRoadmapRecommendationsDto> fetchRecommendations(int childId) =>
      runApi(() async {
        final response = await dio.get<dynamic>(
          '/ChildRoadmap/$childId/recommendations',
        );
        final data = _unwrap(response);
        if (data == null) {
          return ChildRoadmapRecommendationsDto.fromJson(<String, dynamic>{});
        }
        return ChildRoadmapRecommendationsDto.fromJson(
          data as Map<String, dynamic>,
        );
      });
}

final learningRepositoryProvider = Provider<LearningRepository>(
  (ref) => ApiLearningRepository(dio: ref.watch(dioProvider)),
);
