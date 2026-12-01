import '../../../models/community_learning_preview_dto.dart';
import 'library_logic.dart';

/// Nhãn tiếng Việt cho loại tương tác nghe; chép NGUYÊN các cặp từ LISTENING_TYPE_LABELS của web. Loại lạ thì hiện tên gốc.
const Map<String, String> listeningTypeLabels = {
  'Checkpoint': 'Điểm dừng hỏi bé',
  'RolePlay': 'Nhập vai',
  'FillBlank': 'Điền từ còn thiếu',
  'EventOrdering': 'Sắp xếp thẻ tranh',
  'PicturePrediction': 'Đoán tiếp bằng tranh',
  'ReadAloud': 'Đọc to',
  'CharacterLetter': 'Chữ cái trong tên nhân vật',
  'WhoSaidIt': 'Ai đã nói câu này',
  'PictureSearch': 'Tìm chi tiết trong tranh',
  'TrueFalse': 'Phân biệt đúng sai',
  'FollowAction': 'Làm theo lời kể',
  'SentenceBuilder': 'Ghép từ thành câu',
  'AlternateReading': 'Đọc luân phiên',
  'InferenceQuestion': 'Suy luận từ chi tiết',
  'CauseEffect': 'Nối nguyên nhân và kết quả',
  'SceneTitle': 'Đặt tên cho cảnh',
  'ThoughtBubble': 'Bong bóng suy nghĩ',
  'CharacterTrial': 'Phiên tòa nhân vật',
  'FindWrongDetail': 'Tìm chi tiết vô lý',
  'RelationshipMap': 'Sơ đồ quan hệ nhân vật',
  'StoryEditor': 'Biên tập viên nhí',
  'WhatIf': 'Nếu… thì…',
  'LogicPuzzle': 'Câu đố logic',
  'CompareTable': 'Bảng so sánh giống và khác',
  'ProblemPlan': 'Lập kế hoạch giải quyết vấn đề',
  'ConsequenceChain': 'Khám phá chuỗi hệ quả',
  'ParallelTracks': 'Ghép các tuyến truyện',
};

/// Gán tương tác nghe vào trang: khoá = vị trí trang (0..n-1).
/// sceneIndex hiệu lực của trang = page.sceneIndex ?? vị trí trang.
/// Item khớp trang ĐẦU TIÊN có cùng sceneIndex; item sceneIndex null hoặc không khớp → trang cuối.
/// pages rỗng → map rỗng.
Map<int, List<ListeningPreviewItemDto>> learningByPage(
  List<PreviewPage> pages,
  List<ListeningPreviewItemDto> items,
) {
  if (pages.isEmpty) return {};
  final firstPageOf = <int, int>{};
  for (var i = 0; i < pages.length; i++) {
    firstPageOf.putIfAbsent(pages[i].sceneIndex ?? i, () => i);
  }
  final out = <int, List<ListeningPreviewItemDto>>{};
  for (final item in items) {
    final s = item.sceneIndex;
    final page = (s != null && firstPageOf.containsKey(s))
        ? firstPageOf[s]!
        : pages.length - 1;
    out.putIfAbsent(page, () => []).add(item);
  }
  return out;
}

bool? _truth(String v) {
  final s = v.trim().toLowerCase();
  if (const {'true', 'đúng', 'dung'}.contains(s)) return true;
  if (const {'false', 'sai'}.contains(s)) return false;
  return null;
}

/// Lựa chọn có phải đáp án đúng: so trim + không phân biệt hoa thường.
/// Loại TrueFalse: quy true/đúng/dung = đúng, false/sai = sai rồi so.
bool quizChoiceIsRight(String type, String choice, String? correct) {
  if (correct == null) return false;
  if (type.toLowerCase() == 'truefalse') {
    final t = _truth(choice);
    final c = _truth(correct);
    if (t != null && c != null) return t == c;
  }
  return choice.trim().toLowerCase() == correct.trim().toLowerCase();
}
