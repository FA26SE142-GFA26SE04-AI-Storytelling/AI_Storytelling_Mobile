import 'dart:convert';

import '../../models/notification_dto.dart';

/// `StoryWishSubmitted` → `story_wish_submitted` (giống web lib/notifications.ts).
String notificationKey(String type) => type
    .replaceAllMapped(RegExp(r'([a-z0-9])([A-Z])'), (m) => '${m[1]}_${m[2]}')
    .toLowerCase();

/// Câu hiển thị theo enum NotificationType của Backend (chép từ web).
const _texts = <String, String>{
  'supervision_invite': 'Bạn được mời cùng giám sát một bé',
  'supervision_invite_result': 'Lời mời giám sát đã được trả lời',
  'supervision_revoked': 'Bạn đã bị gỡ khỏi hồ sơ một bé',
  'permission_request': 'Có yêu cầu cấp thêm quyền',
  'permission_request_result': 'Yêu cầu cấp quyền đã được xử lý',
  'ownership_transfer_request': 'Có đề nghị chuyển quyền quản lý chính',
  'ownership_transfer_result': 'Đề nghị chuyển quyền đã được xử lý',
  'account_security_changed': 'Bảo mật tài khoản vừa thay đổi',
  'admin_role_changed': 'Quyền quản trị của bạn vừa thay đổi',
  'staff_invite': 'Bạn được mời làm thành viên vận hành',
  'story_wish_submitted': 'Bé vừa gửi một điều ước',
  'story_wish_expiring': 'Điều ước của bé sắp hết hạn',
  'story_summary_sent': 'Bé vừa gửi tóm tắt sau khi đọc truyện',
  'story_moderation_result': 'Truyện đã được kiểm duyệt an toàn',
  'content_moderation_result': 'Nội dung đã được kiểm duyệt',
  'story_archived_by_moderation': 'Một truyện đã bị lưu trữ sau kiểm duyệt',
  'roadmap_story_added': 'Có truyện mới trong lộ trình của con',
  'roadmap_story_removed': 'Một truyện đã được gỡ khỏi lộ trình',
  'roadmap_completed': 'Con đã đọc hết truyện trong lộ trình',
  'content_reported': 'Báo cáo nội dung đã được gửi',
  'content_report_resolved': 'Báo cáo nội dung đã được xử lý',
  'content_report_escalated':
      'Một báo cáo nội dung được chuyển lên quản trị viên',
  'community_library_reviewed': 'Truyện nộp thư viện cộng đồng đã được duyệt',
  'creator_content_flagged': 'Nội dung bạn tạo vừa bị gắn cờ',
  'moderation_sla_warning': 'Có mục kiểm duyệt sắp quá hạn xử lý',
  'payment_confirmed': 'Thanh toán thành công, gói đã được áp',
  'subscription_expiring':
      'Gói của bạn sắp hết hạn, hãy gia hạn để không gián đoạn',
  'story_rating_published': 'Truyện của bạn vừa có đánh giá mới từ phụ huynh',
  'story_rating_moderated': 'Đánh giá của bạn đã được kiểm duyệt',
  'roadmap_template_review_requested': 'Có lộ trình mẫu mới chờ bạn duyệt',
  'event_award_approved': 'Bạn đã trúng giải sự kiện',
  'event_ended': 'Sự kiện bạn tham gia đã khép lại',
  'event_result_published': 'Kết quả sự kiện đã được công bố',
  'event_award_revoked': 'Một suất giải thưởng của bạn đã bị thu hồi',
  'event_appeal_accepted': 'Đơn khiếu nại sự kiện của bạn đã được chấp nhận',
  'creator_application_approved': 'Đơn nhà sáng tạo đã được duyệt',
  'creator_application_rejected': 'Đơn nhà sáng tạo bị từ chối',
  'creator_tier_changed': 'Cấp nhà sáng tạo của bạn vừa thay đổi',
  'creator_payout_paid': 'Bạn vừa được chi trả thu nhập',
  'creator_payout_cancelled': 'Một lần chi trả đã bị huỷ, số dư được cộng lại',
  'story_credit_released': 'Lượt AI giữ cho một truyện bỏ dở đã được trả lại',
  'child_aged_up': 'Bé vừa lên tuổi mới, hồ sơ đã được cập nhật',
  'child_age_range_exceeded':
      'Bé đã quá 10 tuổi, hồ sơ tiếp tục dùng nội dung của tuổi 10',
};

const _archivedReasons = <String, String>{
  'safetyconcern': 'vi phạm an toàn nội dung',
  'copyright': 'vi phạm bản quyền',
  'inappropriate': 'nội dung không phù hợp',
  'supervisorpreference': 'theo yêu cầu quản lý',
};

Map<String, dynamic>? _parsePayload(String? payload) {
  if (payload == null || payload.isEmpty) return null;
  try {
    final p = jsonDecode(payload);
    return p is Map<String, dynamic> ? p : null;
  } catch (_) {
    return null;
  }
}

/// Chuỗi không rỗng (đã cắt khoảng trắng) hoặc null.
String? _str(Map<String, dynamic> p, String field) {
  final v = p[field];
  return v is String && v.trim().isNotEmpty ? v.trim() : null;
}

/// ` “tên”` hoặc rỗng, để nối vào câu.
String _quoted(String? v) => v == null ? '' : ' “$v”';

String _vnd(num v) {
  final s = v.round().toString();
  final grouped = s.replaceAllMapped(
    RegExp(r'\B(?=(\d{3})+(?!\d))'),
    (_) => '.',
  );
  return '$grouped đ';
}

String _childName(Map<String, dynamic> p) => _str(p, 'nickname') ?? 'Bé';

String _two(int v) => v.toString().padLeft(2, '0');

/// Câu chi tiết theo payload (chép từ web detailedText); null thì dùng câu chung.
String? _detailedText(String key, Map<String, dynamic> p) {
  final storyTitle = _str(p, 'storyTitle') ?? _str(p, 'title');
  final titleQuoted = _quoted(storyTitle);
  final yours = titleQuoted.isEmpty ? ' của bạn' : titleQuoted;
  final reason = _str(p, 'reason');
  final reasonSuffix = reason != null ? '. Lý do: $reason' : '';
  switch (key) {
    case 'account_security_changed':
      final bank = p['bankName'];
      final number = p['accountNumber'];
      if (p['change'] != 'PayoutAccountChanged' ||
          bank is! String ||
          number is! String) {
        return null;
      }
      final until = DateTime.tryParse(_str(p, 'holdUntil') ?? '')?.toLocal();
      final hold = until != null
          ? ' Các lần chi tạm giữ đến ${_two(until.hour)}:${_two(until.minute)} '
              '${_two(until.day)}/${_two(until.month)}/${until.year}.'
          : '';
      return 'Thông tin nhận tiền vừa được đổi sang $bank · $number.$hold '
          'Nếu không phải bạn, hãy liên hệ quản trị viên.';
    case 'roadmap_template_review_requested':
      return 'Lộ trình${_quoted(_str(p, 'roadmapName'))} đang chờ bạn duyệt';
    case 'public_story_review_requested':
      return 'Truyện${_quoted(_str(p, 'storyTitle'))} '
          '${p['isResubmission'] == true ? 'được gửi duyệt lại' : 'đang chờ bạn duyệt'}';
    case 'child_aged_up':
      final age = p['age'];
      return '${_childName(p)} vừa tròn ${age is num ? '${age.toInt()} tuổi' : 'tuổi mới'}.'
          '${p['ageBandChanged'] == true ? ' Nhóm tuổi đã đổi, bạn nên xem lại chủ đề chặn và chế độ đọc của bé.' : ''}';
    case 'child_age_range_exceeded':
      return '${_childName(p)} đã quá 10 tuổi. Hồ sơ vẫn dùng nội dung của tuổi 10, bạn nên xem lại cài đặt cho bé.';
    case 'creator_tier_changed':
      if (p['tier'] == 'Partner') {
        return 'Chúc mừng! Bạn đã lên nhà sáng tạo đối tác';
      }
      if (p['reason'] == 'revoked_by_admin') {
        return 'Quản trị viên đã thu hồi cấp nhà sáng tạo đối tác của bạn';
      }
      if (p['reason'] == 'story_removed_for_violation') {
        return 'Bạn mất cấp nhà sáng tạo đối tác vì có truyện bị gỡ do vi phạm';
      }
      return 'Bạn đã về cấp nhà sáng tạo thường vì chưa đạt tiêu chí đối tác 2 tháng liên tiếp';
    case 'creator_payout_paid':
      final amount = p['amountVnd'];
      return amount is num ? 'Bạn vừa được chi trả ${_vnd(amount)}' : null;
    case 'creator_payout_cancelled':
      final amount = p['amountVnd'];
      return amount is num
          ? 'Lần chi ${_vnd(amount)} đã bị huỷ, số dư được cộng lại'
          : null;
    case 'story_credit_released':
      final credits = p['credits'];
      return 'Đã trả lại ${credits is num ? credits.toInt() : 1} lượt AI của truyện'
          '${_quoted(_str(p, 'title') ?? _str(p, 'storyTitle'))} vì bị bỏ dở; làm tiếp truyện sẽ giữ lại lượt';
    case 'story_rating_published':
      final rating = p['rating'];
      if (rating is num) {
        return 'Truyện${titleQuoted.isEmpty ? ' của bạn' : titleQuoted} vừa nhận đánh giá ${rating.toInt()} sao từ phụ huynh';
      }
      return storyTitle != null
          ? 'Truyện$titleQuoted vừa có đánh giá mới từ phụ huynh'
          : null;
    case 'story_rating_moderated':
      if (p['decision'] == 'Hidden') {
        return 'Đánh giá của bạn đã bị ẩn$reasonSuffix';
      }
      return p['decision'] == 'Approved'
          ? 'Đánh giá của bạn đã được duyệt và đang hiển thị'
          : null;
    case 'event_ended':
      return 'Sự kiện${_quoted(_str(p, 'eventTitle'))} đã khép lại! Kết quả sẽ sớm được công bố';
    case 'event_result_published':
      return 'Kết quả sự kiện${_quoted(_str(p, 'eventTitle'))} đã được công bố';
    case 'event_award_revoked':
      return 'Suất giải thưởng của sự kiện${_quoted(_str(p, 'eventTitle'))} đã bị thu hồi$reasonSuffix';
    case 'event_appeal_accepted':
      final note = _str(p, 'resolutionNote');
      return 'Khiếu nại của bạn tại sự kiện${_quoted(_str(p, 'eventTitle'))} đã được chấp nhận'
          '${note != null ? ': $note' : ''}';
    case 'content_moderation_result':
      final itemType = p['itemType'] is String ? p['itemType'] as String : '';
      final raw = p['decision'];
      final decision = raw is String ? raw.trim().toLowerCase() : '';
      if (itemType == 'PublicStoryRemoval') {
        if (decision == 'approved') return 'Yêu cầu gỡ truyện$yours đã được chấp thuận';
        if (decision == 'rejected') return 'Yêu cầu gỡ truyện$yours đã bị từ chối';
      }
      if (itemType == 'PublicStoryReview' ||
          decision == 'approved' ||
          decision == 'rejected' ||
          decision == 'changes_requested') {
        if (decision == 'approved') return 'Truyện$yours đã được phê duyệt công khai';
        if (decision == 'rejected') return 'Truyện$yours đã bị từ chối duyệt';
        if (decision == 'changes_requested') {
          return 'Truyện$yours cần chỉnh sửa theo góp ý kiểm duyệt';
        }
      }
      if (itemType == 'GrayZoneStory' || decision == 'clear' || decision == 'block') {
        if (decision == 'clear') return 'Truyện$yours đã qua kiểm duyệt vùng xám';
        if (decision == 'block') {
          return 'Truyện$yours đã bị chặn sau kiểm duyệt vùng xám';
        }
      }
      return storyTitle != null ? 'Truyện$titleQuoted đã có kết quả kiểm duyệt' : null;
    case 'creator_content_flagged':
    case 'story_archived_by_moderation':
      final normalized =
          (reason ?? '').toLowerCase().replaceAll(RegExp(r'[^a-z]'), '');
      final why = _archivedReasons[normalized];
      final prefix = storyTitle != null ? 'Truyện$titleQuoted' : 'Truyện của bạn';
      return why != null
          ? '$prefix đã bị gỡ ($why)'
          : '$prefix đã bị gỡ sau kiểm duyệt';
    case 'content_report_resolved':
      return storyTitle != null
          ? 'Báo cáo về truyện$titleQuoted đã được xử lý'
          : null;
  }
  return null;
}

/// Câu dễ hiểu cho một thông báo. Không bao giờ trả JSON/payload thô.
String notificationText(NotificationDto n) {
  final key = notificationKey(n.type);
  final p = _parsePayload(n.payload);
  if (p != null) {
    final text = _detailedText(key, p);
    if (text != null) return text;
  }
  return _texts[key] ?? 'Bạn có thông báo mới';
}

/// Màn mở khi chạm thông báo; null = chỉ đánh dấu đã đọc.
/// Việc của bé (lộ trình, điều ước, tóm tắt đọc) → tab Học tập; giám sát, hồ sơ bé → màn Quản lý bé;
/// sự kiện → đúng sự kiện (payload có eventId); gói, thanh toán → Tài khoản; truyện → Trang chủ (app chưa có màn chi tiết truyện).
String? notificationTarget(NotificationDto n) {
  final key = notificationKey(n.type);
  if (key.startsWith('roadmap_') ||
      key.startsWith('story_wish_') ||
      key == 'story_summary_sent') {
    return '/learning';
  }
  if (key.startsWith('event_')) {
    final id = _payloadInt(n.payload, 'eventId');
    return id != null ? '/events/$id' : '/events';
  }
  if (n.group == 'supervisors' ||
      n.group == 'children' ||
      key.startsWith('child_')) {
    return '/kids';
  }
  if (n.group == 'account' ||
      key == 'account_security_changed' ||
      key == 'payment_confirmed' ||
      key == 'subscription_expiring' ||
      key == 'story_credit_released') {
    return '/account';
  }
  if (n.group == 'stories' ||
      key.startsWith('story_rating_') ||
      key == 'story_archived_by_moderation' ||
      key == 'content_moderation_result' ||
      key.startsWith('content_report')) {
    return '/home';
  }
  return null;
}

/// Số nguyên dương trong payload (Backend gửi số, phòng khi là chuỗi số); hỏng thì null.
int? _payloadInt(String? payload, String field) {
  if (payload == null || payload.isEmpty) return null;
  try {
    final p = jsonDecode(payload);
    if (p is! Map) return null;
    final v = p[field];
    final id = v is int ? v : (v is String ? int.tryParse(v) : null);
    return id != null && id > 0 ? id : null;
  } catch (_) {
    return null;
  }
}

/// Thời gian tương đối: "Vừa xong", "5 phút trước", "Hôm qua", "12/03/2026".
String relativeTime(DateTime at, {DateTime? now}) {
  final local = at.toLocal();
  final current = (now ?? DateTime.now()).toLocal();
  final diff = current.difference(local);
  if (diff.inMinutes < 1) return 'Vừa xong';
  if (diff.inMinutes < 60) return '${diff.inMinutes} phút trước';
  final today = DateTime(current.year, current.month, current.day);
  final day = DateTime(local.year, local.month, local.day);
  final days = today.difference(day).inDays;
  if (days == 0) return '${diff.inHours} giờ trước';
  if (days == 1) return 'Hôm qua';
  if (days < 7) return '$days ngày trước';
  String two(int v) => v.toString().padLeft(2, '0');
  return '${two(local.day)}/${two(local.month)}/${local.year}';
}
