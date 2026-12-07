import 'package:flutter_test/flutter_test.dart';

import 'package:ai_storytelling_mobile/features/notifications/notification_text.dart';
import 'package:ai_storytelling_mobile/models/notification_dto.dart';

NotificationDto _n(String type, {String? payload, String group = ''}) =>
    NotificationDto(
      id: 1,
      type: type,
      group: group,
      payload: payload,
      createdAt: DateTime(2026),
    );

void main() {
  test('notificationKey đổi PascalCase sang snake_case', () {
    expect(notificationKey('StoryWishSubmitted'), 'story_wish_submitted');
    expect(notificationKey('RoadmapCompleted'), 'roadmap_completed');
  });

  test('các Type chính có câu dễ hiểu', () {
    expect(
      notificationText(_n('StoryWishSubmitted')),
      'Bé vừa gửi một điều ước',
    );
    expect(
      notificationText(_n('StoryWishExpiring')),
      'Điều ước của bé sắp hết hạn',
    );
    expect(
      notificationText(_n('StorySummarySent')),
      'Bé vừa gửi tóm tắt sau khi đọc truyện',
    );
    expect(
      notificationText(_n('RoadmapStoryAdded')),
      'Có truyện mới trong lộ trình của con',
    );
    expect(
      notificationText(_n('RoadmapCompleted')),
      'Con đã đọc hết truyện trong lộ trình',
    );
    expect(
      notificationText(_n('PaymentConfirmed')),
      'Thanh toán thành công, gói đã được áp',
    );
    expect(
      notificationText(_n('SubscriptionExpiring')),
      contains('sắp hết hạn'),
    );
    expect(
      notificationText(_n('AccountSecurityChanged')),
      'Bảo mật tài khoản vừa thay đổi',
    );
  });

  test('ContentModerationResult đọc payload gỡ truyện', () {
    const ok =
        '{"itemType":"PublicStoryRemoval","decision":"approved","storyTitle":" Rùa và Thỏ "}';
    const no = '{"itemType":"PublicStoryRemoval","decision":"rejected"}';
    expect(
      notificationText(_n('ContentModerationResult', payload: ok)),
      'Yêu cầu gỡ truyện “Rùa và Thỏ” đã được chấp thuận',
    );
    expect(
      notificationText(_n('ContentModerationResult', payload: no)),
      'Yêu cầu gỡ truyện của bạn đã bị từ chối',
    );
  });

  test('các loại mới chép từ web: câu chung khi không có payload', () {
    expect(notificationText(_n('EventEnded')), 'Sự kiện bạn tham gia đã khép lại');
    expect(
      notificationText(_n('StoryCreditReleased')),
      'Lượt AI giữ cho một truyện bỏ dở đã được trả lại',
    );
    expect(
      notificationText(_n('ChildAgedUp')),
      'Bé vừa lên tuổi mới, hồ sơ đã được cập nhật',
    );
    expect(
      notificationText(_n('CreatorApplicationApproved')),
      'Đơn nhà sáng tạo đã được duyệt',
    );
  });

  test('thông báo sự kiện lấy tên sự kiện từ payload', () {
    const p = '{"eventId":3,"eventTitle":" Hội thi Kể chuyện "}';
    expect(
      notificationText(_n('EventResultPublished', payload: p)),
      'Kết quả sự kiện “Hội thi Kể chuyện” đã được công bố',
    );
    expect(
      notificationText(
        _n('EventAppealAccepted',
            payload: '{"eventTitle":"A","resolutionNote":"Đã xem lại"}'),
      ),
      'Khiếu nại của bạn tại sự kiện “A” đã được chấp nhận: Đã xem lại',
    );
    expect(
      notificationText(
        _n('EventAwardRevoked', payload: '{"eventTitle":"A","reason":"Sai luật"}'),
      ),
      'Suất giải thưởng của sự kiện “A” đã bị thu hồi. Lý do: Sai luật',
    );
  });

  test('bé lên tuổi và chi trả đọc payload', () {
    expect(
      notificationText(
        _n('ChildAgedUp',
            payload: '{"nickname":"Bin","age":7,"ageBandChanged":true}'),
      ),
      startsWith('Bin vừa tròn 7 tuổi. Nhóm tuổi đã đổi'),
    );
    expect(
      notificationText(_n('CreatorPayoutPaid', payload: '{"amountVnd":1500000}')),
      'Bạn vừa được chi trả 1.500.000 đ',
    );
    expect(
      notificationText(_n('StoryCreditReleased', payload: '{"credits":2,"title":"Rùa"}')),
      startsWith('Đã trả lại 2 lượt AI của truyện “Rùa”'),
    );
  });

  test(
    'payload hỏng/null/không phải object: không ném lỗi, không trả JSON',
    () {
      for (final payload in [null, '', '{hỏng', '[1,2]', '"chuỗi"', 'null']) {
        final text = notificationText(
          _n('ContentModerationResult', payload: payload),
        );
        expect(text, 'Nội dung đã được kiểm duyệt', reason: '$payload');
      }
    },
  );

  test('Type lạ hoặc rỗng: câu chung, không lộ payload', () {
    for (final type in ['SomethingNew', '', '???']) {
      final text = notificationText(_n(type, payload: '{"secret":1}'));
      expect(text, 'Bạn có thông báo mới');
      expect(text, isNot(contains('{')));
    }
  });

  test('đích điều hướng', () {
    expect(notificationTarget(_n('StoryWishSubmitted')), '/learning');
    expect(notificationTarget(_n('StorySummarySent')), '/learning');
    expect(notificationTarget(_n('RoadmapCompleted')), '/learning');
    expect(
      notificationTarget(_n('SupervisionInvite', group: 'supervisors')),
      '/kids',
    );
    expect(notificationTarget(_n('AccountSecurityChanged')), '/account');
    expect(notificationTarget(_n('PaymentConfirmed')), '/account');
    expect(notificationTarget(_n('SubscriptionExpiring')), '/account');
    expect(notificationTarget(_n('ChildAgedUp')), '/kids');
    expect(notificationTarget(_n('ChildAgeRangeExceeded')), '/kids');
    expect(notificationTarget(_n('StoryRatingModerated')), '/home');
    expect(notificationTarget(_n('StoryArchivedByModeration')), '/home');
    expect(notificationTarget(_n('SomethingNew')), isNull);
    expect(notificationTarget(_n('ModerationSlaWarning')), isNull);
  });

  test('sự kiện mở đúng sự kiện theo eventId, thiếu/hỏng thì mở danh sách', () {
    expect(
      notificationTarget(_n('EventResultPublished', payload: '{"eventId":12}')),
      '/events/12',
    );
    expect(
      notificationTarget(_n('EventEnded', payload: '{"eventId":"7"}')),
      '/events/7',
    );
    for (final payload in [null, '', '{hỏng', '[1]', '{"eventId":0}']) {
      expect(
        notificationTarget(_n('EventAwardApproved', payload: payload)),
        '/events',
        reason: '$payload',
      );
    }
  });

  test('thời gian tương đối', () {
    final now = DateTime(2026, 11, 16, 15, 0);
    expect(
      relativeTime(now.subtract(const Duration(seconds: 20)), now: now),
      'Vừa xong',
    );
    expect(
      relativeTime(now.subtract(const Duration(minutes: 5)), now: now),
      '5 phút trước',
    );
    expect(
      relativeTime(now.subtract(const Duration(hours: 3)), now: now),
      '3 giờ trước',
    );
    expect(relativeTime(DateTime(2026, 11, 15, 23), now: now), 'Hôm qua');
    expect(relativeTime(DateTime(2026, 11, 13, 9), now: now), '3 ngày trước');
    expect(relativeTime(DateTime(2026, 3, 2, 9), now: now), '02/03/2026');
  });
}
