# Mobile (Flutter): chức năng theo vai trò

Cập nhật: 16/11/2026.

Căn cứ:

- Frontend đã làm: `AI_Storytelling_Frontend/TASKS.md` (22 chức năng F-01 → F-22 của tài liệu 6).
- Thiết kế mobile: mục "Mobile (Flutter)" trong `DESIGN.md` ở thư mục gốc dự án.
- Sản phẩm: `PRODUCT.md` (người dùng chính là Phụ huynh và Bé).
- API: REST `/api/v1`. Hàm gọi API tham khảo từ `AI_Storytelling_Frontend/src/app/services/*.ts`, kiểu dữ liệu từ `src/app/types/*.ts`.

Phạm vi đã chốt (15/11): app mobile **chỉ dành cho Bé và Phụ huynh, không dùng để tạo truyện**.

- **Bé**: trọng tâm là trải nghiệm đọc (màn đọc, nghe, tương tác, quiz, phần thưởng, điều ước).
- **Phụ huynh**: xem thống kê học tập và quản lý thông tin của bé; giao máy cho bé đọc.
- Tạo truyện (Studio AI, nhập truyện, tự viết), sửa lộ trình, gói và thanh toán, Creator, Moderator, Admin: dùng web.

Ký hiệu: `[x]` xong · `[ ]` chưa làm · **Một phần** ghi rõ còn thiếu gì.

---

## Cấu trúc thư mục

```
lib/
├─ core/
│  ├─ config/        API_URL, USE_MOCK (--dart-define)
│  ├─ network/       dio, interceptor tự refresh token, xử lý lỗi → toast
│  ├─ storage/       flutter_secure_storage (token, phiên của bé)
│  ├─ router/        go_router, StatefulShellRoute (thanh đáy), route Chế độ của bé
│  ├─ theme/         TtColors (light/dark), TextTheme, ttRadius
│  ├─ widgets/       component dùng chung (nút, thẻ, toast, popup xác nhận, ảnh mặc định, ếch)
│  └─ utils/
├─ models/           freezed + json_serializable, sinh từ types/*.ts của web
└─ features/
   ├─ auth/          đăng nhập, đăng ký, xác thực email, quên / đặt lại mật khẩu
   ├─ home/          trang chủ phụ huynh: "Cho bé đọc", tóm tắt hôm nay của từng bé
   ├─ children/      hồ sơ bé, Learning Profile, vòng đời hồ sơ
   ├─ safety/        Safety Policy
   ├─ access/        mã QR EasyLogin, giao máy cho bé
   ├─ learning/      thống kê học tập của bé: tổng quan, kết quả đọc, lộ trình (chỉ xem)
   ├─ wishes/        điều ước của bé (phía phụ huynh, chỉ xem)
   ├─ account/       hồ sơ tài khoản, phiên đăng nhập, đổi mật khẩu / email
   ├─ notifications/ thông báo trong app và thông báo đẩy
   └─ kid/
      ├─ entry/      quét QR EasyLogin
      ├─ home/       trang chính của bé: truyện hôm nay, hành trình, kệ truyện
      ├─ reader/     màn đọc, giọng đọc, tương tác khi nghe, luyện đọc to
      ├─ quiz/       quiz, cảm xúc, kể lại, cảnh còn thắc mắc
      ├─ rewards/    EXP, huy hiệu, cây tri thức, sổ tay từ vựng
      ├─ wish/       gửi điều ước bằng thẻ
      └─ gate/       cổng phụ huynh
assets/
├─ fonts/            Baloo 2, Nunito (có tiếng Việt, đóng gói sẵn)
├─ images/           ảnh mặc định, đầm sen
└─ rive/             linh vật ếch
```

---

## Giai đoạn 1: Nền tảng

- [x] Thêm package: `go_router`, `flutter_riverpod`, `dio`, `flutter_secure_storage`, `freezed`, `json_serializable`, `flutter_animate`, `rive`.
- [x] Theme: `TtColors` light / dark theo token của web (`styles/tokens.css`), font Baloo 2 + Nunito, có màu vàng mật `#ffd166`.
- [x] API client: base URL, gắn token, tự refresh token, đổi mã lỗi thành câu dễ hiểu và hiện bằng toast.
- [x] Câu lỗi Backend còn lẫn từ tiếng Anh (30/11): `ApiException.fromResponse` gọi `viBackendMessage` (`lib/core/network/backend_messages.dart`, bảng giống hệt web `app/lib/backendMessages.ts`), bỏ mã `(BR-xx)`. Các `_unwrap` trong repository (response 2xx có `success:false`) chưa đi qua bảng này.
- [x] Component dùng chung: nút (lá sen), thẻ có viền rõ và nền trong suốt, popup xác nhận, toast, ảnh có hình mặc định, trạng thái rỗng / đang tải.
- [x] Router: khu phụ huynh có thanh đáy; Chế độ của bé là route toàn màn hình, không có thanh đáy.
- [x] Thanh đáy phụ huynh: **Trang chủ · Sự kiện · Học tập · Tài khoản** (26/11: tab Tìm kiếm đổi thành Sự kiện; màn Tìm kiếm thành màn đẩy `/search` có nút quay lại, mở bằng nút 🔍 ở Trang chủ. 19/11: tab Bé đổi thành Tìm kiếm, quản lý bé chuyển vào Học tập; trước đó đã bỏ tab "(+) Tạo" và "Thư viện"). Đã xoá thư mục rỗng `studio/`, `stories/`, `library/`, `payment/`, `roadmap/`.
- [x] Đăng nhập, đăng ký, xác thực email, quên / đặt lại mật khẩu (nhập mã OTP gửi qua email, như web).
- [x] Lỡ thoát lúc xác thực email (10/12): màn đăng nhập có link "Xác thực email" cạnh "Quên mật khẩu?" (như web); đăng nhập tài khoản chưa xác thực (BE 403 "Vui lòng xác thực email…") tự mở `/verify-email`, điền sẵn email. BE chưa có mã lỗi riêng nên nhận theo câu báo. Test `login_error_test.dart`.
- [x] Màn chào `/welcome` (10/12, `welcome_screen.dart`): chưa đăng nhập thì vào đây thay cho Đăng nhập. Ếch + "Taletale" + câu chào của trang chủ web, 3 nút ở nửa dưới: Đăng nhập, Tạo tài khoản, Bé vào đọc (quét QR). Nút quay lại ở màn QR của bé (khi không còn màn trước) về `/welcome`.
- [x] Splash động (10/12, `splash_screen.dart`): ếch cười nhảy tại chỗ, bóng dưới chân co/nhạt theo nhịp (flutter_animate, lặp; tắt khi giảm chuyển động), thay cho GIF. Splash gốc của Android/iOS (trước khi Flutter chạy) vẫn là ảnh tĩnh. Playwright 390 (bản web).
- [x] Chặn tài khoản Moderator / Admin / Creator ở mobile: báo dùng web.
- [x] Linh vật ếch (SVG chuyển từ `Frog.tsx` của web: idle / happy / think) trong `TtFrog`.
- [x] Tên app **Taletale** (26/11, như web): nhãn Android/iOS, tiêu đề `MaterialApp`, bản web Flutter, màn chờ. Icon launcher = mặt ếch như logo góc trang chủ web (`Frog variant="face"`, khung cắt `68 20 270 162`) trên nền `#1d2b24`: Android 5 cỡ `mipmap-*` (bo góc), iOS 15 cỡ (nền đặc, không alpha). Chưa làm icon adaptive Android 8+ và favicon bản web.
- [x] Ảnh mạng giải mã theo đúng cỡ khung (26/11, `TtNetworkImage` `cacheWidth` = cạnh dài × dpr) để cuộn Trang chủ bớt giật; khung đã có width/height thì không dùng LayoutBuilder (chạy được dưới `IntrinsicHeight`). Ảnh ngang hiện `cover` trong khung dọc có thể hơi mờ. Chưa đo bằng `--profile` trên máy thật.
- [x] Thêm nền tảng web (`web/`) chỉ để chụp màn hình kiểm tra UI bằng Playwright; app chính vẫn là Android / iOS. Chạy thử trên web cần Backend cho phép CORS origin localhost (hiện chưa có, app thật không bị).
- [x] Nút đăng nhập có hiện vòng quay khi đang gửi (đã có test `login_loading_test.dart`; ghi chú cũ là do lúc chụp màn hình bản build web bị thiếu file).

## Giai đoạn 2: Bé, trải nghiệm đọc (F-02, F-08, F-13, F-14)

Tham khảo web: `features/kid/*`, `childAccessService.ts`, `childReadingService.ts`, `storyWishService.ts`.

- [x] Vào app bằng quét QR EasyLogin (đọc link `?kid=` của web hoặc mã trần; lỗi / khoá do Backend trả hiện bằng toast). Chưa thử camera thật.
- [x] Phụ huynh giao máy: nút "Vào học" ở tab Học tập (bé đang chọn) và "Cho bé đọc" trong Quản lý bé (`POST /ChildAccessCredential/{id}/handover`); mở lại app vẫn ở Chế độ của bé. Chưa có "Cho bé đọc ngay" kèm truyện (giai đoạn 3).
- [x] Cổng phụ huynh khi thoát (`POST /ParentalGate/verify`) khi `parentalGateEnabled` bật; chặn nút Back của Android. Phiên bé hết hạn → màn "Phiên đọc đã kết thúc".
- [x] Trang chính của bé, sảnh "hai cột kẹp ếch" như web (19/11): thẻ Hôm nay (bấm là đọc, chưa có truyện thì mời chọn), ếch giữa trên lá sen (chạm thì nhún + đổi mặt), 4 nút tròn 3D ở góc (Hành trình → `/kid/journey` dùng lại dải lá sen `GET /MyRoadmap`, Sổ tay, Điều ước, Huy hiệu), hàng dưới Kho truyện · ĐỌC NGAY · Cây. Badge Huy hiệu / giọt nước của Cây từ `/child/rewards`, ẩn khi 0 hoặc lỗi. Vừa một màn ở 360×740 và 390×844 (đã chụp màn hình thật). Màn ngang (`kid_lobby_layout.dart`): tablet/ngang đủ cao xếp thẻ Hôm nay hẹp ở trên, hai cột nút sát hai bên ếch, hàng nút ngay dưới ếch, cụm rộng tối đa 900; điện thoại xoay ngang (cao < 520) đưa thẻ Hôm nay + hàng nút thành cột bên phải. Đã kiểm tra không tràn, đủ 7 nút ở 844×390, 740×360, 1024×768, 1180×820, 1366×1024.
  - Animation như web (chép thông số kid-lobby.css / Frog.tsx, dùng `flutter_animate` + `AnimationController`, không thêm thư viện): ếch vẽ bằng `CustomPainter` theo bộ phận (chớp mắt, thở, mắt nhìn theo ngón tay, nháy mắt / lè lưỡi / vẫy tay, chạm ếch xoay vòng hop · spin · squash · dance, đứng yên 8s thì cười mỉm, rung nhẹ thay tiếng "ộp"); bấm nút thì ếch làm động tác của nút; lá sen + hoa sen + quầng sáng lệch theo ngón tay; nút tròn nhấp nhô lệch pha, nghiêng theo ngón tay khi giữ, lún/nảy kiểu `kid-btn3d`; thẻ Hôm nay trôi, tên bé lắc lư, badge nảy. Tắt chuyển động lặp khi bật "giảm chuyển động". `KidBtn3D` ở mọi màn bé có nền chuyển sáng, viền 3px, bóng 6px.
  - Sửa trợ năng: nút sảnh, thẻ Hôm nay, ếch, thẻ truyện thư viện phụ huynh dùng `excludeSemantics` nhưng thiếu `onTap` nên TalkBack/VoiceOver không bấm được — đã gắn lại.
  - 20/11: bỏ thẻ Hôm nay (xoá `kid_today_card.dart`) và nút tròn Kho truyện; nút ĐỌC NGAY / CHỌN TRUYỆN vẫn mở Kho truyện khi chưa có truyện mở. Góc Huy hiệu thành cúp vàng chỉ để xem (`KidTrophyMedal`, số huy hiệu đã đạt, chưa tải được hiện "–"); `/kid/rewards` vẫn mở từ nút Cây. Hàng dưới còn ĐỌC NGAY · Cây; sân khấu ếch to hơn nhờ bỏ thẻ. Không tràn ở 7 khổ test (dọc + ngang).
  - 20/11: màn Hành trình (`kid_roadmap_strip.dart`) đổi sang đường dọc từ trên xuống: đã đọc (dấu tích) → truyện đang mở (khung viền vàng + ếch + nút phát/khoá) → sắp tới (khoá, mờ) → cờ đích / ngôi sao khi đọc hết; đường nối đoạn đã đi màu primary. Các chặng hiện dần lần lượt, mở màn tự cuộn tới chặng đang đọc.
- [x] Thư viện của bé (`GET /child/reading/stories`, trang đánh số từ 1 như Backend): lưới bìa, tìm kiếm, tải thêm khi cuộn, nút xoá nhanh ô tìm kiếm.
  - 01/12: dải "Đọc dở" khung vàng ở đầu lưới (`source=reading`, như kệ "Đọc dở" của web), thẻ có huy hiệu "Đọc tiếp", tự tải lại khi bé đọc xong quay về; ẩn khi đang tìm kiếm, thư viện khoá hoặc không có truyện đọc dở. Chỉ trang đầu (20 truyện).
- [x] Hỏi lại phiên bé định kỳ như web: kiểm tra mỗi 15 giây, chỉ gọi `GET /ChildAccessCredential/me` (tối đa 1 lần/phút) khi bé vừa chạm màn hình; 20 phút không hoạt động → "Phiên đọc đã kết thúc". Mất mạng thì giữ phiên.
- [x] Ảnh bìa có đuôi `#crop=x,y,w,h`: `TtNetworkImage` tự cắt đúng vùng như web.
- [x] Màn đọc (bố cục A: tranh trên, chữ dưới, thanh ◀ 🔊 🎤 ▶ ở đáy): xong vuốt lật trang, ListenFirst / ReadFirst, phát giọng đọc có sẵn (`just_audio`, tô sáng đoạn đang đọc), từ vựng (xem nghĩa, cất vào sổ tay), lưu tiến độ (1-based, tối đa 600 giây/lần), dấu trang, yêu thích, theo dõi tín hiệu dừng đọc (`/signal` mỗi 8 giây), sự kiện `PageCompleted` / `TtsStarted` / `TtsCompleted`, nút "Em đọc xong rồi" → màn +EXP. Bố cục theo màn (`KidReaderLayout`): dọc = tranh trên chữ dưới (máy tính bảng dọc rộng tối đa 720); điện thoại ngang = tranh trái sát mép trên, chữ phải tự cuộn; máy tính bảng ngang = sách mở (phương án A, chốt 16/11): tranh trang trái, chữ trang phải, gáy sách, ếch đồng hành ở góc (nghĩ khi đang ghi âm / chấm, vui khi có kết quả hoặc giọng kể đang đọc).
- [x] 5 loại tương tác khi nghe (kiểu Quizlet, toàn màn hình): Checkpoint, Đoán tranh, Nhập vai, Điền chữ, Xếp thứ tự. Hỏi khi nghe hết cảnh, chặn lật trang khi chưa trả lời; "Để sau" thì đọc tiếp; truyện chỉ nghe không hỏi.
- [x] Đồng bộ tương tác khi nghe với web (09/12): đáp án loại chọn (Checkpoint, Đoán tranh, Đặt tên cảnh, Bong bóng suy nghĩ, Suy luận) xáo cùng thuật toán và seed như web nên cùng thứ tự; tiếng tự đọc khi mở theo `intro` từng loại của web (chỉ đọc câu hỏi hoặc hướng dẫn, rồi đáp án); câu hỏi WhatIf nằm trong thân; nút ✕ / Back đóng mà không đọc tiếp, nút dưới đổi thành "Để sau". Còn khác: các loại kéo thả chưa tô sáng thẻ đang đọc như web. Chưa thử trên máy thật.
- [x] Tương tác khi điện thoại xoay ngang (09/12, phương án "Cột phải", khi màn ngang thấp hơn 500): hàng câu hỏi gọn một hàng, lời khen/gợi ý và nút "Để sau"/"Đọc tiếp" ở cột phải, phần chơi chiếm gần hết chiều cao, tranh co theo chỗ còn lại; xoay giữa chừng không mất trạng thái. Đáp án nhiều cột, thẻ/tranh gọn hơn, phần chơi tự thu vừa khung (tối thiểu 75%). Ở 844×390, 21/26 loại không phải cuộn; còn cuộn: Hai đường song song, Bảng so sánh, WhatIf, Bản đồ quan hệ, Câu đố logic. Chưa thử trên máy thật.
- [x] Màn đọc tự đọc khi qua trang như web (09/12): giọng kể đang đọc thì trang mới đọc tiếp, đọc hết trang tự sang trang sau (cả hai chế độ đọc); "Đọc tiếp"/"Để sau" ở tương tác thì đọc tiếp. Cảnh đã làm tương tác: lật qua lại không hỏi lại, chỉ hỏi lại khi bé bấm loa nghe lại (web sửa tương ứng).
- [x] Thư viện cuộn mượt hơn (09/12): bỏ làm mờ nền ở thanh trên (Trang chủ, Tìm kiếm, Sự kiện), nền mờ ảnh bìa dùng ảnh nhỏ, hiệu ứng thẻ chỉ chạy lần đầu. Chưa đo trên máy thật (cần bản profile/release).
- [x] Màn đọc chế độ "Cả trang" (09/12): nút trên thanh cạnh "Chỉ nghe" ở mọi hướng; bấm thì tự xoay ngang, về trang chữ thì xoay dọc (giữ dọc tới khi rời màn đọc). Tranh phủ kín màn, phụ đề chia khúc như web và chạy theo giọng kể (tô vàng chữ đang đọc; không có mốc từng chữ thì ước lượng theo độ dài tiếng; không phát thì chạm phụ đề sang khúc kế), chữ phụ đề 17 trên điện thoại / 22 trên máy tính bảng, nút ẩn/hiện phụ đề. Chạm tranh đảo ẩn/hiện thanh, tự ẩn sau 5 giây. Nằm trong vùng an toàn (không lấn camera trước), thanh lật trang gọn khi Cả trang / màn ngang thấp. Nút chế độ đọc đổi icon để không trùng tai nghe của "Chỉ nghe". Chưa thử trên máy thật / máy tính bảng ngang.
- [x] Điền chữ có nút "Nghe câu" phát `audioUrls['text']` (22/11, theo backend: bài thiếu audio câu bị ẩn).
- [x] Luyện đọc to bằng micro (giống web): bấm 🎤 dừng giọng kể và ghi âm đoạn đang đọc (WAV 16 kHz, tự dừng ở 3 MB, khoảng 98 giây, như web), đoạn đang ghi tô nền vàng; kết quả tô từng chữ (đúng: màu chính in đậm, cần đọc lại: nền vàng, bỏ qua: chữ mờ), lời khen / lỗi hiện bằng toast; bấm lần sau sang đoạn kế. Lật trang, thoát, mở tương tác, bật giọng kể hoặc ẩn app thì huỷ bản ghi, không gửi. Chưa thử ghi âm trên máy thật (web không ghi âm được).
- [x] Hoàn thành truyện (phương án A, từng bước toàn màn hình, có Bỏ qua): cảm xúc (kèm +EXP, huy hiệu mới, bước lộ trình) → quiz (đáp án xáo trộn, trả lời ngắn, kết quả, làm lại) → ghi âm kể lại (`record`, WAV 16 kHz, tự dừng ở 3 MB) → đánh dấu tối đa 5 cảnh còn thắc mắc. Giọng đọc đang phát cũng tính là bé đang hoạt động. Chưa thử ghi âm trên máy thật; trên web không ghi âm được (báo bằng toast). Huy hiệu mới hiện tên (tra từ phần thưởng như web).
- [x] Phần thưởng (phương án A: cây trên, huy hiệu dưới): EXP, chuỗi ngày đọc, cây tri thức 5 giai đoạn (`TtKnowledgeTree` chuyển từ web) (mở màn là tự tưới, thanh EXP chạy dài ra; màn sau khi đọc bấm "Trở về" để về chỗ cây), 7 huy hiệu lưới 2 cột. Sổ tay từ vựng: danh sách, xoá có xác nhận. Đọc xong mở bước lộ trình tiếp theo do Backend xử lý, mobile báo ở bước Cảm xúc.
- [x] Gửi điều ước bằng thẻ (phương án A: lưới thẻ + thanh đáy): Nhân vật → Nơi chốn → Thử thách → Bài học (hoặc "Để bố mẹ chọn"), phát âm thanh thẻ, danh sách điều ước đã gửi kèm nút đọc truyện. Gợi ý chỉ có truyện cộng đồng tạm ẩn (xem mục đọc truyện cộng đồng).
- **Tạm ẩn Điều ước** (09/12): bỏ nút Điều ước ở sảnh bé (dọc: cúp ở giữa bên phải; ngang: cột phải chỉ còn cúp) và route `/kid/wish` (`app_router.dart`), tab + ô số liệu "Điều ước chờ" ở Học tập, ô "Bé gửi điều ước" trong Cài đặt an toàn (giá trị `storyWishesEnabled` vẫn giữ khi lưu); thông báo điều ước chỉ đánh dấu đã đọc. Giữ nguyên code (`kid/wish`, `learning_wishes_tab.dart`, repository, model); bật lại bằng cách khôi phục route, nút sảnh (`kid_lobby.dart` + `KidLobbyParts.wish`), tab và ô số liệu.
- [ ] Đọc truyện cộng đồng đã duyệt qua `communitySubmissionId` — **không làm**: Backend đã gỡ `CommunitySubmission` (11/11, xem `AI_Storytelling_Frontend/TASKS.md` mục Cộng đồng), `StartReadingRequestDto` chỉ còn `StoryId`. Gợi ý điều ước dạng truyện cộng đồng vẫn tạm ẩn.
- [x] Nút tối thiểu 64dp, chữ nội dung 22sp trên các màn của bé (`kKidMinTap`). Màn đọc bật chế độ toàn màn hình (ẩn thanh trạng thái và thông báo), thoát thì trả lại. Thông báo đẩy của app (giai đoạn 4) phải không hiện khi bé đang ở Chế độ của bé. Chưa thử trên máy thật.
- [x] Luyện đọc to: chạm chữ cần đọc lại thì hiện gợi ý theo `hint` như web (sai dấu / chưa nghe rõ / đọc thành chữ khác / quên đọc).
- [x] Tô sáng khi nghe đọc (26/11, như web): đoạn đang phát không có mốc thời gian từng chữ (`wordTimingsJson` rỗng/sai) thì không tô sáng, toast một lần mỗi lần mở truyện "Truyện này chưa có tô sáng chữ khi nghe đọc.". Còn thiếu: có mốc thì mobile vẫn tô **cả đoạn**, chưa tô từng chữ theo mốc như web.
- [x] Trang **Luyện đọc to** sau cảnh cuối (26/11, như `KidReadAloudPractice.tsx`): hiện khi nội dung đọc có `readAloudPractice`; ếch + "Luyện đọc to", câu trích trong ngoặc kép, nút Nghe mẫu / Đọc to (Dừng / Đang chấm) / Đọc lại; gửi `POST .../read-aloud-practice/{interactionId}` (`audio/wav`), tô từng chữ như đọc theo đoạn, chưa đúng hết thì hiện `praiseFeedback` + phát `praiseAudioUrl`. Không lưu làm vị trí đọc; "Trang x/y" tính cả trang luyện; nút "Em đọc xong rồi" chuyển sang trang này. `ReadAloudResult.segmentId` thành nullable (kết quả luyện trả null). 26/11: bố mẹ tắt giọng nói (`child.voice`) thì bỏ trang này như web. Chưa thử ghi âm trên máy thật.
- [x] Mỗi tranh là một trang (20/11, như `scenePictures.ts` của web): `kid_reader_pages.dart` tách cảnh theo tranh (tranh sắp theo `beatOrder`, cảnh không có tranh riêng = 1 trang), mỗi trang chỉ hiện đoạn chữ của tranh; giọng đọc / tô sáng / đọc to chỉ dùng các đoạn thuộc trang (đoạn vắt qua 2 tranh thuộc tranh chứa điểm bắt đầu). "Trang x/y" đếm theo tranh. Tương tác chỉ hỏi ở trang cuối của cảnh. Tiến độ gửi Backend vẫn theo cảnh; mở lại truyện thì về trang đầu của cảnh đã lưu. Chưa chụp màn hình thật.
- [x] Chế độ bé khớp web (07/12): (1) bố mẹ tắt `child.voice` thì tương tác không truyền mic (`readAloud`/`freeAnswer` = null): RolePlay/Letter/Sentence/Trial/WhatIf bỏ bước nói, AlternateReading bỏ lượt của bé; (2) nút "Chỉ nghe" (icon tai nghe) trên thanh trên màn đọc, `PUT /child/reading/sessions/{id}/listen-only`, bật thì không hỏi tương tác (màn dưới 480dp chỉ hiện icon); (3) quay lại / nghe lại cảnh đã làm tương tác thì `POST .../listening/{id}/replay`, tải lại nội dung rồi hỏi lại vòng mới; (4) bé xong tương tác thì tự đọc tiếp: chờ tiếng phản hồi phát hết + 1,5 giây (4 giây nếu không có tiếng), nút "Đọc tiếp" vẫn dùng được; (5) mic coach: 409 (hết lượt chấm) → "Em cố gắng lắm!" + tiếng match, kết thúc bước; 403 → toast "Bố mẹ đang tắt đọc to." rồi bỏ bước; đọc rõ thì khen bằng lời Backend / "Em đọc hay quá!" (thêm cho RolePlay, CharacterLetter). Chưa chụp màn hình thật, chưa thử mic trên máy thật.

### Lỗi giao diện phát hiện khi chụp màn hình (16/11)

- [x] Màn đọc ở khổ rộng (800): tranh bị lệch xuống dưới, góc trên trống. Đã sửa cùng bố cục sách mở / máy tính bảng dọc.
- [x] Màn tương tác "Đoán tranh": ô trắng là do ảnh chưa tải xong lúc chụp (chụp lại: cả hai ảnh đáp án trả 200 và hiện đủ), không phải lỗi.
- [x] Khổ 360: toast hiện đè lên thanh đáy ◀ 🔊 🎤 ▶ của màn đọc (toast ở màn đọc nâng lên 96dp, `showTtToast(bottomOffset:)`).

### Giao diện chế độ bé đồng bộ với web (18/11)

- [x] Khung `KidPanel` / `KidPanelHeader` / nút nổi `KidBtn3D` (`core/widgets/kid_panel.dart`) dùng cho Hành trình, Kho truyện, Sổ tay, Điều ước, Huy hiệu, câu đố, kể lại, chọn cảnh thắc mắc, cảm xúc, màn đọc (khung chữ, nút "Em đọc xong rồi") và nút Gửi của Điều ước. Màn đọc / câu đố có khung xương khi đang tải. Tiêu đề thẻ Hành trình luôn là "Hôm nay em đọc"; chuỗi trống Sổ tay dùng "Chưa có từ vựng" (như web). Sửa tràn 10px thẻ huy hiệu ở máy rất nhỏ.
- [x] Giao diện chung (19/11): app luôn dùng theme sáng; viền `line2` xanh đậm hơn cho mọi khung/thẻ/ô nhập; nút ">" ở tiêu đề mục tab Học tập sát mép phải. Chạy với backend local qua `.env` (`--dart-define-from-file`, xem README); Android tắt `kotlin.incremental` vì project ở ổ D: còn pub cache ở ổ C:.
- [x] Màn đọc (20/11, theo web 19/11): tranh hiện trọn trong khung 16:10, phần thừa là chính tranh làm mờ (`TtWholeImage`, dùng chung với banner Thư viện). Chưa chụp được tranh thật (dữ liệu local trỏ ảnh example.com).
- [x] Sau khi đọc (20/11, theo web 19/11): 7 trang mỗi trang một việc — mức thích → cảm xúc (tối đa 2) → tranh thích nhất → lời gửi bố mẹ → kể lại → thắc mắc theo tranh (tối đa 5) → câu đố. Chọn là lưu và tự sang trang, không còn nút "Tiếp"; thanh dưới ‹ 7 chấm › "Về thư viện"; dòng phần thưởng ở đầu màn; mở lại thì nhảy tới bước chưa làm. API mới `/reflection` (emotions, favorite-scene, note) và `summary/questions`; bỏ `summary/flags` (Backend đã gỡ, trước đó bước thắc mắc bị 404). Gửi lời bị 403 (bố mẹ chưa bật giọng nói) chỉ ẩn micro, không đẩy bé ra.
  - 26/11: "Điều gì em thích ở tranh này" nhớ trạng thái đã gửi như web (lấy từ `/reflection` khi mở lại): đã gửi thì thay nút bằng ✓ "Đã gửi cho bố mẹ" / "Đã gửi lời kể cho bố mẹ", giữ bản ghi vừa gửi để nghe lại (ẩn nút xoá); đã gửi thì khoá: ẩn ô viết, nút ghi âm mới và nút gửi (không còn "Gửi lại"). Sửa lỗi bước "Truyện làm em cảm thấy gì": quay lại thì mất cảm xúc đã chọn (so `initialCodes` theo đối tượng nên mỗi lần màn cha dựng lại bị đặt về dữ liệu cũ; nay so theo nội dung). "Kể lại": gửi file với `contentType audio/wav` (trước đó Dio tự đoán `audio/x-wav`, kho lưu Backend không nhận → 500 "Hệ thống đang bận"); gửi rồi thì ẩn nút xoá bản ghi. Còn thiếu: "Kể lại" mở lại phiên đã kể chưa lấy trạng thái đã gửi từ server.
  - 26/11: bước Câu đố mở bằng màn "Em bắt đầu vào câu hỏi nhé" (ếch, "N câu hỏi", nút Bắt đầu) rồi mới vào câu 1; "Làm lại câu đố" vào thẳng câu hỏi. Riêng mobile (web vào thẳng câu đố).
- [x] **Thời gian & thói quen phía bé** (26/11, như `KidTimeLayer.tsx`, `useChildStatus.ts`, `useReadingReminders.ts`, `KidHabitStrip.tsx`; `lib/features/kid/time/`): hỏi `/ChildAccessCredential/me` mỗi 60 giây và khi app quay lại (`kidStatusProvider`); sảnh bé phủ màn chặn (ngoài khung giờ / giờ ngủ / hết phút màn hình / nghỉ giữa giờ) có ếch, đếm ngược, nút "Về với bố mẹ" (qua cổng phụ huynh), đếm về 0 thì hỏi lại; dải vàng "Sắp hết giờ…" khi `EndingSoon`/`Grace`; chip đồng hồ dưới tên bé ở đầu sảnh (chỉ ở sảnh, không trong truyện) cho bé biết "Còn N phút" (giới hạn màn hình) hoặc "Đọc đến HH:mm" (khung giờ / giờ ngủ), còn ≤ 5 phút thì nền vàng đậm, không đặt giới hạn thì ẩn; dải thói quen (chuỗi ngày, tiến độ tuần, chấm mục tiêu) và thẻ nhắc đọc trong app khi tới giờ nhắc (không nhắc trong giờ ngủ, không thêm package thông báo nên app đóng thì không nhắc). Trong truyện: chỉ phủ màn nghỉ giữa giờ, signal vẫn chạy; hết giờ khác thì về sảnh kèm lời backend như web. 403 `READING_TIME_*` / `CHILD_FEATURE_DISABLED` không còn kết thúc phiên bé (trước đây mọi 403 đều đá bé ra).
- [x] **Tính năng bố mẹ tắt** (26/11, `disabledFeatures` trong `/me`): Sổ tay / Điều ước / Cây phần thưởng / "Chọn truyện" (thư viện) mờ đi, bấm thì toast "Bố mẹ chưa bật chức năng này. Em hỏi bố mẹ nhé." (web ẩn hẳn; sảnh mobile xếp nút cố định quanh ếch nên làm mờ thay vì ẩn). Sau khi đọc bỏ trang cảm nhận (0–3) khi tắt `child.reflection`, trang kể lại khi tắt `child.voice`, câu đố khi tắt `child.quiz` (như `KidAfterReading.tsx`).
- [ ] Biểu mẫu Điều ước (`kid_wish_wizard.dart`) vẫn là màn nhiều bước toàn màn hình, chưa đổi sang popup (thay đổi lớn). Chưa chụp màn hình kiểm tra (hoãn theo yêu cầu).

## Giai đoạn 3: Phụ huynh, thông tin của bé (F-01, F-02, F-12)

Tham khảo web: `features/children`, `features/safety`, `childProfileService.ts`, `guardianService.ts`, `profileLifecycleService.ts`.

- [x] Trang chủ = thư viện truyện như web (19/11, `lib/features/library`), bố cục kiểu app xem phim: thanh trên dính đầu (tên "Kể chuyện thông minh", nút 🔍 chuyển sang tab Tìm kiếm và focus sẵn ô tìm, chuông, avatar tài khoản → tab Tài khoản; ảnh lỗi/không có thì chữ cái đầu), hàng chip chủ đề cuộn ngang (bấm → lưới "Chủ đề: X"), banner 5 truyện mới nhất có ảnh bìa (vuốt, tự chuyển 5 giây, chấm vàng, ẩn khi không có ảnh); kệ không khung: Đọc nhiều nhất / Được yêu thích (`/Story/community?orderBy=views|favorites`, có số hạng), Mới nhất (nhãn MỚI cho truyện tạo trong 7 ngày), Đang chuẩn bị, Tất cả truyện (chip nguồn, hàng ngang như các kệ trên, 20/11); "Xem thêm ›" mở lưới đầy đủ; xem trước (chữ, ảnh, giọng đọc) từ `/Story/{id}` + media. Thẻ từng bé cũ đã bỏ (xem ở tab Học tập / Quản lý bé). Không làm bộ lọc, lộ trình mẫu, giao cho bé, báo cáo.
- [x] Xem trước truyện (30/11): ngày xuất bản; tương tác nghe theo tuổi (chip chọn tuổi, thẻ tương tác dưới từng trang) và trang câu đố cuối truyện (`story_preview_screen.dart`, `story_preview_learning.dart`, `storyLearningProvider`; truyện Creator qua `/Story/community/{id}/learning`, còn lại qua `/stories/{id}/review/*`). Chưa chụp màn hình.
  - Thanh cố định ở đáy màn xem trước (20/11, `story_preview_actions.dart`): **Lộ trình** (popup chọn một/nhiều bé, bé không Active bị khoá kèm lý do → `POST /ChildRoadmap/stories` position `End`, toast tổng kết bé đã thêm / bỏ qua kèm lý do, làm mới `learningRoadmapProvider`; không có lộ trình mẫu, chọn chặng, số ngày, ghi chú) và **Đọc ngay** (popup `GET /ChildAccessCredential/story-handover`, bé gợi ý lên đầu, bé không đọc được bị khoá kèm lý do → `POST /ChildAccessCredential/{id}/handover-story` → vào Chế độ của bé và mở thẳng `/kid/read/{storyId}`, dùng chung luồng `handover_action.dart`).
  - Truyện Creator xem trước lấy chữ + media từ `/Story/community/{id}/media` (`/Story/{id}` trả 404, 20/11).
  - Thẻ truyện theo web (25/11): dưới tên thêm dòng "chủ đề · tuổi" (icon câu đố vàng khi `/Story/community` trả `hasQuiz: true`, thiếu trường thì ẩn) và dòng "tác giả … N chữ" (không có tên thì hiện nguồn; tên dài cắt "...", số chữ luôn đủ); truyện community có huy hiệu 👁 lượt đọc ♡ yêu thích ở góc dưới bìa. Xem trước ghi "N chữ" thay "N tiếng". Đã chụp 360/412 px, chữ 1.3 với API local. **26/11:** bỏ dòng "tác giả · N chữ" trên thẻ theo yêu cầu (chiều cao thẻ giảm 1 dòng); xem trước vẫn hiện tác giả và độ dài.
  - Hàng **Tác giả nổi bật** (26/11, như `LibraryTopAuthors` row của web): ngay dưới banner, tối đa 6 tác giả cuộn ngang (ô tròn chữ cái đầu nền vàng, tên, "N truyện"), gom từ truyện creator đã công khai có `authorUserId` > 0 và tên; bấm mở lưới "Tác giả: …". `LibraryStoryDto` thêm `authorUserId`. Chưa chụp màn hình thật.
  - **Tuổi của truyện theo `targetAge`** (01/12, như web `storyAgeLabel`): thẻ truyện, banner và dòng "Độ tuổi" ở xem trước hiện "N tuổi"; truyện không có tuổi cụ thể thì không hiện tuổi (bỏ nhãn nhóm "6–8 tuổi"). `LibraryStoryDto` thêm `targetAge`. Thẻ truyện sự kiện vẫn ghi nhóm tuổi (API sự kiện chưa có `targetAge`). Chưa chụp màn hình thật.
  - Media xem trước của truyện không phải creator gọi `/stories/{id}/media/package` → Backend trả 403 (truyện 1 trả 500) với phụ huynh không phải tác giả, nên chỉ hiện chữ + ảnh mặc định (web cũng vậy) — **chờ Backend**.
- [x] Màn **Tìm kiếm** (`/search`, 26/11 không còn là tab, mở bằng nút 🔍 ở Trang chủ; `lib/features/library/presentation/search_screen.dart`, 19/11): ô tìm theo tên (có nút xoá), chip chủ đề cuộn ngang (bấm lọc, bấm lại bỏ lọc), lưới kết quả; chưa gõ và chưa chọn chủ đề thì hiện "Tất cả truyện" + chip nguồn; không có kết quả thì trạng thái rỗng + nút Xoá tìm kiếm. Tìm không cần gõ dấu (`foldVietnamese`, 20/11). Dùng chung `libraryProvider` với Trang chủ (không tải 2 lần), kéo làm mới, lỗi + thử lại, bấm thẻ mở xem trước.
- [x] Hồ sơ bé: màn **Quản lý bé** (`/kids`, màn đẩy có nút quay lại, mở bằng nút ⚙ ở tab Học tập; phương án A: dải chọn bé, thẻ bé, lưới Hồ sơ / Học tập / An toàn / Thời gian / Mã QR), sửa, kích hoạt / tạm dừng / tiếp tục / lưu trữ / khôi phục, lịch sử hoạt động. Thêm bé bằng wizard toàn màn hình 4 bước (Bé → Học tập → An toàn → Xong), lỗi giữa chừng bấm lại không tạo trùng. Ảnh đại diện giống web (`TtChildAvatar`, 14 con vật emoji theo mã `avatar-*`, mã lạ / `avatar-default` hiện ếch): hiện ở tab Học tập, Quản lý bé, hồ sơ; chọn trong hộp thoại Sửa thông tin (nút Lưu chỉ hiện khi đổi). Wizard thêm bé không chọn avatar (web cũng không). Sửa lỗi cũ: mobile gửi `avatarId` kiểu số (luôn null) nên không đổi được avatar.
- [x] Learning Profile: mức đọc, chế độ đọc, mục tiêu, chủ đề yêu thích / cần chú ý.
- [x] Safety Policy: các mục ảnh hưởng tới lúc bé đọc (cổng phụ huynh, điều ước, tương tác khi nghe, trả lời bằng giọng nói, chủ đề Cho phép / Chặn); đồng ý điều khoản. Tự lưu như web, luôn gửi đủ các trường (Backend ghi đè và không nhận null).
  - 26/11 đủ như `SafetyWorkspace.tsx`: Chế độ duyệt (luôn duyệt / tự duyệt khi đạt ngưỡng + 2 ngưỡng điểm, cảnh báo khi đang hỏi mật khẩu), Giới hạn và quyền (độ dài truyện Theo mức đọc / Tự chỉnh 200–5000 từ, cảnh báo quá dài; hỏi mật khẩu khi thoát), Mức đọc hiểu mục tiêu 50–90%, Tính năng cho bé (thêm 5 công tắc: câu đố, sổ từ, tìm truyện trong thư viện, cảm nhận, phần thưởng). Thanh kéo chỉ lưu khi thả tay. Sửa lỗi mất dữ liệu: trước đây lưu trên mobile không gửi `storyLengthTarget` và 5 cờ nên xoá độ dài phụ huynh tự chỉnh trên web.
- [x] **Thời gian & thói quen** (26/11, `/kids/:id/time`, như `TimeHabitsTab.tsx`; `lib/features/time_habits/`): thẻ xếp dọc — Giới hạn thời gian đọc (công tắc tổng) gồm Khung giờ được đọc (tối đa 2 khung mỗi loại ngày) và Giờ đi ngủ (18:00–23:30); Thời gian nhìn màn hình; Nghỉ giữa các phiên đọc (+ lời nhắc mắt / nước / vận động); Thói quen & mục tiêu đọc (giờ nhắc, mục tiêu 1–7 ngày, tiến độ tuần, chuỗi ngày). Chưa lưu lần nào thì hiện gợi ý theo tuổi + "Lưu gợi ý". Thanh lưu ở đáy chỉ hiện khi có thay đổi, lỗi backend toast + viền đỏ đúng thẻ, thoát khi chưa lưu thì hỏi lại. Chỉ người quản lý chính sửa được. Ô "Thời gian" ở lưới Quản lý bé tóm tắt "Ngủ 21:00 · Màn hình 60 phút" / "Đang tắt" / "Chưa thiết lập". Chưa chụp màn hình thật (Docker tắt).
- [x] Mã QR EasyLogin: tạo, tạo lại, thu hồi (`qr_flutter`, link `?kid=` giống web, nền trắng cả khi giao diện tối).
- [x] Tài khoản (phương án A): thẻ hồ sơ + sửa họ tên, Bảo mật (đổi mật khẩu, đổi email có mã OTP, phiên đăng nhập, lịch sử hoạt động), đăng xuất.
- [x] Hồ sơ bé khớp web (07/12): tạo/sửa bé chọn tuổi 6–10 (nhóm tuổi suy từ tuổi), tháng/năm sinh tuỳ chọn có kiểm khớp tuổi, chọn lớp 1–5 để chọn sẵn mức đọc (`child_age_fields.dart`); thẻ bé hiện "X tuổi". Sửa lỗi mất dữ liệu: PUT hồ sơ trước chỉ gửi tên/nhóm tuổi/avatar nên xoá tháng/năm sinh lưu từ web, giờ gửi đủ `age`, `birthMonth`, `birthYear`. Chủ đề an toàn 3 trạng thái (chưa chọn / Cho phép / Chặn, bấm lại bỏ chọn), gom nhóm có nút cả nhóm và dòng giải thích danh sách cho phép (`category_rules_section.dart`). Tạo cài đặt an toàn lần đầu gửi `categories` dạng danh sách chặn sẵn theo tuổi; độ dài truyện mặc định `kLevelModeStoryCap` (1650). Chưa chụp màn hình thật.
- [x] Xoá tài khoản ngay trong app (07/12, như `DeleteAccountSection.tsx`): popup xem hồ sơ bé bị xoá (`GET /Auth/me/delete-preview`), tick "Xoá cả N hồ sơ bé", mật khẩu hiện tại, xác nhận → `DELETE /Auth/me` rồi đăng xuất. Chữ thông báo bổ sung đủ như web (`event_*`, `creator_*`, `child_*`, `story_credit_released`, câu chi tiết theo payload). Chưa chụp màn hình thật.

## Sự kiện cho phụ huynh (26/11, theo `features/events` của web)

- **Tạm ẩn** (07/12): bỏ tab Sự kiện (`app_shell.dart`) và nhánh route `/events` (`app_router.dart`), banner sự kiện ở Trang chủ (`library_body.dart`); thông báo sự kiện chỉ đánh dấu đã đọc. Code `features/events` giữ nguyên để bật lại.

- [x] Đợt 1: tầng dữ liệu `lib/models/event_dto.dart`, `lib/features/events/data/` (danh sách, chi tiết, đăng ký, tham gia của tôi, bảng nhiệm vụ, xác nhận nhiệm vụ, quà của tôi, nhận quà; nhãn và hàm thời gian/nhóm/quà như web).
  - Tab **Sự kiện** (`/events`): ô tìm không dấu, chip Tất cả / Đang mở / Sắp diễn ra / Đã kết thúc / Đã tham gia (có số đếm), thẻ ảnh 16:9 + nhãn trạng thái, MỚI, trạng thái tham gia, ngày, tuổi, chủ đề, ngân sách; đang tải / lỗi / rỗng; kéo làm mới.
  - Chi tiết (`/events/:id`, vẫn có thanh tab): phần giới thiệu, chip "Nhiệm vụ & Quà" / "Thông tin". Kiểu cũ: đăng ký gia đình (popup thể lệ, ngoài thời gian đăng ký thì khoá + câu nhắc), 3 ô số liệu, nhiệm vụ có thanh tiến độ, nhiệm vụ tự xác nhận chọn truyện trong popup, truyện của sự kiện (có trong thư viện thì mở xem trước). ActivityBased: danh sách hoạt động đủ điều kiện, đăng ký từng hoạt động, nhiệm vụ đọc khi đã đăng ký ReadingMissions. Phần thưởng của tôi + popup nhận thưởng theo loại quà. Thông tin: hành trình, thể lệ (thu gọn), điều kiện nhận thưởng, cơ cấu giải.
  - Banner "Sự kiện đang mở" ở Trang chủ (trên banner truyện), bấm mở chi tiết sự kiện đầu tiên.
  - Chưa chụp màn hình thật, chưa gọi API thật (kiểm bằng JSON mẫu theo DTO Backend).
- [ ] Đợt 2: nộp truyện dự thi, bình chọn, bảng xếp hạng, khiếu nại kết quả.

## Giai đoạn 4: Phụ huynh, thống kê học tập (F-08)

Tham khảo web: `features/learning`, `roadmapService.ts`, `storyWishService.ts`.

- [x] Tab Học tập (`lib/features/learning`): dải chọn bé (chỉ bé Active, dùng chung `selectedChildIdProvider` với Quản lý bé), cùng hàng có nút "Vào học" (giao máy cho bé đang chọn bằng `handoverChildToKid`, chặn bấm đúp) và ⚙ "Quản lý bé"; chưa có bé Active thì có nút Quản lý bé / Thêm bé, 4 tab Tổng quan · Lộ trình · Kết quả đọc · Điều ước (20/11: Lộ trình trống vẫn hiện Tiến độ 0/0 + nút Thêm truyện; màn Hành trình của bé trống vẫn hiện dải kèm lời nhắn); mỗi tab có đang tải / rỗng / lỗi + thử lại, kéo xuống để tải lại.
- [x] Tổng quan của từng bé như web: 4 ô số liệu bấm được (Lộ trình `đã đọc/tổng`, Đã đọc xong, Bé kể lại, Điều ước chờ), thẻ Đang đọc (bìa, hạn, tiến độ, 3 truyện kế tiếp), thẻ Mới đọc xong (3 truyện). Phụ huynh không có API EXP / chuỗi ngày / huy hiệu / cây tri thức (chỉ phiên của bé có) nên không hiện các số này.
- [x] Kết quả đọc như web: lưới ô truyện (2/3/4 cột theo độ rộng), các lần đọc cùng truyện gộp một ô (bìa, mức thích, % câu đố, lần gần nhất, nút "N lần đọc"); bấm mở bảng các lần đọc, bấm một lần mở chi tiết: Tóm tắt, Cảm nhận (gọi API reflection, nghe lời bé), Đọc to, Câu đố, Từ mới, Bé trả lời, Kể lại (nghe ghi âm, câu bé còn thắc mắc, xoá có popup). Bỏ mục "Bé kể lại" riêng (ô số liệu Tổng quan mở thẳng Kết quả đọc). Chưa làm: danh sách bản ghi đọc to từng đoạn, popup chi tiết câu đố, xoá lời bé gửi.
- [x] Bảng các lần đọc tải đủ lần đọc của truyện (28/11, BE thêm `storyId` cho `GET /ParentReadingFeedback/{childId}`): trước chỉ hiện các lần nằm trong trang đang tải nên thiếu lần cũ; nút "N lần đọc" theo `readCount`.
- [x] Tiến độ lộ trình của bé (chỉ xem; sửa lộ trình trên web): Đang đọc / Tiếp theo / Đã đọc / Đã gỡ hoặc bỏ qua.
- [x] Chặng mở nhiều truyện (03/12): `MyRoadmapDto.openStories` và `ChildRoadmapDto.openItems` là danh sách (trước chỉ lấy truyện đầu). Màn Hành trình của bé hiện mỗi truyện đang mở một chặng; Tổng quan và tab Lộ trình của phụ huynh hiện đủ các truyện đang đọc; nút ĐỌC NGAY ở sảnh mở truyện đầu. Bé đọc to sai dấu thấy "Chưa đúng dấu, em thử lại nhé" (bỏ chữ "Sai").
- [x] Chi tiết lần đọc theo web (03/12, `learning_session_rings.dart`): đầu mục Tóm tắt có hàng vòng phần trăm không khung — Đọc (`đã đọc/tổng trang`), Tương tác khi nghe (Đúng ngay / Đúng sau / Xem đáp án / Chưa làm, số "n/tổng câu"; dùng chung `listeningOutcomeOf` với chip trong danh sách; `skippedListeningInteractions` chỉ tính loại có chấm và không chấm theo thẻ) và Đọc to (`goodPercent`); có animation vẽ vòng, tắt khi giảm chuyển động. Bỏ thanh tiến độ trang, chip "x/y trang" và thanh "% chữ đọc tốt" vì đã có vòng. Danh sách tương tác khi nghe thêm thẻ "Chưa làm" cho mọi tương tác bé chưa làm (kể cả không chấm); mục "Câu đố" đổi thành "Câu đố của truyện". Đã có test; chưa chụp màn hình.
- [x] Chi tiết truyện theo web (03/12, `showRunsSheet` trong `learning_results_tab.dart`): bấm ô truyện hoặc "n lần đọc" mở bảng chi tiết truyện — bìa nhỏ + chip số lần đọc / lần gần nhất / mức thích, mục "Lần tốt nhất · Lần n · ngày" có vòng của lần đọc tốt nhất (`bestReading`: trung bình các % vòng có dữ liệu cao nhất, bằng điểm lấy lần mới, không lần nào > 0% thì dùng lần mới nhất, không chip) kèm vòng "Câu đố" (điểm tốt nhất cả truyện, vàng; chỉ khi truyện có câu đố và bé đã làm), mục "Các lần đọc" (tải đủ theo storyId) mỗi dòng thêm "Đọc x% · Tương tác y%" (cùng hàm `ringStats` với vòng) và chip "Dừng ở x/y trang", dòng tốt nhất có chip vàng "Tốt nhất"; bấm một lần mở chi tiết lần đó. `LearningPart` (mục có icon + tiêu đề) dùng chung với chi tiết lần đọc. Đã có test; chưa chụp màn hình.
- [x] Bớt khung, đổi vòng sang thanh đo theo web (04/12, đã chụp màn hình): vòng phần trăm ở chi tiết lần đọc / lần tốt nhất thành dòng thanh đo (`LearningMeter`), tương tác khi nghe là thanh chia đoạn; ô truyện ở Kết quả đọc có thanh "Hoàn thành"; các mục tab Học tập bỏ thẻ bọc, tiêu đề có icon tròn, phân cách bằng đường kẻ, khối "Đang đọc" nổi bằng bóng; xem trước truyện có vòng quay + skeleton khi tải.
- [x] Kết quả đọc theo web (04/12, `learning_emotion_pie.dart`, `learning_listening_part.dart`): "Cảm xúc của bé" thành biểu đồ tròn (mỗi cảm xúc một màu, chú thích mặt + số lần + %); tương tác khi nghe của bé hiện thành lưới thẻ gọn (Bé nghĩ / Bé thử … rồi chọn / Bé tự nghĩ ra / Bé bỏ qua, bỏ lặp lý do trùng câu đã chọn); nhãn vòng theo cách bé làm (Tự tìm ra / Tìm ra sau / Xem gợi ý / Bé bỏ qua). Có test.
- [x] **Tương tác khi nghe thành màn chơi** (04/12, `lib/features/kid/interaction/kid_world.dart`): giống web, 27 loại chia 3 thế giới — Câu cá (nhớ/ghép: thẻ là cá có mắt + đuôi, ô sắp xếp là xô, thắng có gợn sóng + đồng xu), Vụ án nhỏ (suy luận: nền giấy kraft kẻ dòng, thẻ manh mối có ghim, thắng đóng dấu "ĐÃ TÌM RA!"), Sân khấu (nói/sáng tạo: mái thủy đình, rèm tre, dải nước, thẻ có tua rèm, thắng có trống + cánh sen). Huy hiệu cạnh ếch, câu hỏi trong bong bóng (màn < 600 xuống hàng riêng); thưởng tắt khi giảm chuyển động. Thẻ tự vẽ của 8 loại chỉ đổi màu/bo theo thế giới (không có ghim/đuôi cá). Đã chụp Flutter web 390/1024 cho EventOrdering, TrueFalse, PictureSearch, FindWrongDetail, RelationshipMap, StoryEditor, WhatIf; có test.
- [x] **Sửa màn chơi + đọc truyện** (04/12): bỏ tab "HỒ SƠ VỤ ÁN" ở thế giới Vụ án; thư viện bé không lặp truyện đang ở "Đọc dở"; PageView đọc truyện dựng sẵn trang trước/sau (`allowImplicitScrolling`) để tranh tải trước.
- [x] **Màn đọc xong có bìa + tiến độ + EXP** (04/12, `lib/features/kid/quiz/kid_after_reading_screen.dart`): giống web, đầu màn có bìa truyện bên trái, vòng % đã đọc chạy từ 0 lên 100%, chip EXP đếm từ +0; tắt chuyển động thì hiện ngay.
- [x] **Ếch sảnh ngủ + tiếng ộp** (04/12, `lib/features/kid/home/kid_lobby_frog.dart`, `kid_frog_painter.dart`, `kid_pond_painter.dart`, `kid_croak.dart`): giống web, ếch ngủ (mắt nhắm, nghiêng đầu, thở chậm, chữ z z Z bay lên) khi chưa ai chạm; chạm hoặc bấm nút thì thức và làm động tác, để yên 8 giây lại ngủ; mỗi lần chạm ếch kêu "ộp ộp" ngẫu nhiên 1 trong 4 kiểu, không lặp kiểu vừa phát (tổng hợp bằng Dart, không thêm file âm thanh); tắt chuyển động thì vẽ tĩnh.
- [x] **Sửa theo bản chấm giao diện bé** (04/12, đồng bộ web): đọc xong không còn hộp xác nhận ([kid_reader_screen.dart](lib/features/kid/reader/kid_reader_screen.dart)); đầu màn sau khi đọc có ếch + "Giỏi quá!", vòng % + EXP bên phải, EXP = 0 thì ẩn ([kid_after_reading_screen.dart](lib/features/kid/quiz/kid_after_reading_screen.dart)); Tìm tranh khi tranh thiếu/lỗi thì ếch báo và cho Đọc tiếp, không gửi câu trả lời; "Vụ án nhỏ" đổi "Thám tử nhí"; nút sảnh nhún một nhịp rồi đứng yên, CHỌN TRUYỆN mời 3 nhịp, số trên nút màu vàng; Sắp xếp sự kiện có mũi tên nối ô (một cột thì chỉ xuống) và ô trống có dấu +. Đã chụp Flutter web 390/1024; có test.
- [x] **Sửa lỗi nghe truyện + bố cục câu hỏi trên điện thoại nhỏ** (10/12): 403 nghiệp vụ (truyện chưa mở, truyện đang nghỉ) không còn kết thúc phiên bé, chỉ 401 mới kết thúc (4 repository của bé); trang không có audio không tự lật nên bé lùi trang được ([kid_reader_screen.dart](lib/features/kid/reader/kid_reader_screen.dart)); ảnh mặc định không bị kéo méo khi khung dùng `BoxFit.fill`. Màn tương tác: phần chơi tự thu vừa chiều cao còn lại ở mọi cỡ (`KidFitBox`, tối thiểu 80%, vừa sẵn thì giữ nguyên) nên sai xong "Nghe lại cảnh" không bị khung gợi ý đẩy khuất; khi cao < 700 (để dọc, `kidIsCompact`) đầu và dải "Để sau" gọn hơn, tranh thấp hơn; Đúng/Sai nút thấp hơn; Sắp xếp ô thấp, nút "Xong" chỉ hiện khi xếp đủ; Checkpoint hình trong thẻ thấp hơn; Làm theo trên màn hẹp xếp thẻ theo hàng; thẻ có hình ở thế giới Câu cá không còn chừa lề làm bẻ chữ. Test: `kid_interaction_small_phone_test.dart` (360x640, 375x667, 390x844 không phải cuộn). Chưa test được audio thật (seed không có audio).
- [x] **Sửa tiếp chế độ bé sau khi test (10/12)**:
  - Xem trước của phụ huynh hiện thông tin tương tác (bỏ trường `role` sai kiểu trong `ListeningPreviewOptionDto`).
  - Màn tương tác không chia đôi màn hình. Phản hồi hiện trong bong bóng của ếch; nút X ("Để sau") đổi thành "Đọc tiếp" khi xong. Đã xoá `kid_interaction_feedback_bar.dart`.
  - Toast vẽ trên overlay gốc nên nổi trên popup/form và trên bàn phím ([tt_toast.dart](lib/core/widgets/tt_toast.dart)).
  - Sắp xếp sự kiện: sai rồi bấm "Nghe lại cảnh" thì cuối cảnh hỏi lại. Trước đây app đánh dấu "đã trả lời" từ lần gửi đầu nên bé bị kẹt (`reaskInteraction`). Web cũng sửa như vậy (`reask` trong `useChildReader.ts`).
  - Giữ màn hình sáng khi đọc (`wakelock_plus`, bật trong `KidReaderScreen`, tắt khi rời màn).
  - Sảnh bé: cúp và Cây ở hai góc trên, ếch ở giữa, một hàng "Hành trình | Kho truyện | Sổ tay", nút ĐỌC NGAY to ở dưới. "Kho truyện" (giống web) giúp bé chọn truyện khác ngoài truyện lộ trình.
  - Màn sau khi đọc: khung "Giỏi quá!" gọn còn một hàng (màn hẹp ẩn vòng 100%). Nút cố định của câu đố bớt lề nên không che đáp án. Nút Trở về tách khỏi nút ›.
- [x] **Rà soát UI chế độ bé trên app thật + thư viện phụ huynh (10/12)**:
  - Nút KidBtn3D thường dùng chữ Baloo2 cỡ 19, tự thu nhỏ khi nút hẹp (trước đây chữ khoảng 14px, khó đọc).
  - Thanh trên màn đọc ở màn hẹp (< 480) gom Chỉ nghe, Chế độ đọc, Dấu trang, Yêu thích vào nút "⋯" có chữ, nên tên truyện không còn bị cắt.
  - Trang đọc (cả dọc và ngang) có thanh cuộn luôn hiện. Khi còn chữ phía dưới thì hiện dải mờ kèm mũi tên ↓; bấm mũi tên để cuộn tiếp, mũi tên không che dòng đang đọc.
  - Màn tương tác dùng nền đặc (trang đọc không lộ qua thẻ).
  - Đọc xong truyện (kể cả đang "Cả trang" xoay ngang) thì khoá màn dọc cho màn sau khi đọc; rời màn đọc thì mở lại mọi hướng.
  - Nút quay lại thống nhất `KidBackButton` (tròn 64) ở Hành trình, Sổ tay, Phần thưởng, Kho truyện.
  - Kho truyện: một hàng gồm quay lại, ô tìm và nút tìm; bỏ hai tiêu đề lặp; bỏ khung vàng bọc ngoài vì bị trống khi mọi truyện đều đang ở "Đọc dở"; lưới tự thêm cột trên màn rộng.
  - Hành trình: khi không còn truyện mở thì có nút "Chọn truyện khác" mở Kho truyện.
  - Thư viện phụ huynh: icon tô sáng chữ (`hasWordHighlight` từ `/Story/community`, giống web).
  - Trang chủ phụ huynh: mỗi kệ hiện tối đa 10 truyện (`kHomeShelfMax`), còn lại xem ở "Xem thêm".
- [x] Tổng quan đọc và kỹ năng theo web (04/12, đã chụp màn hình): đầu tab Kết quả đọc có dải tóm tắt (`GET /ParentReadingFeedback/{id}/overview`, không lọc thời gian): Lần đọc xong, Thời gian đọc, Điểm câu đố TB (thanh đo), EXP nhận; Từ mới / Lần kể lại / Truyện đang dở; thanh "Đọc to tốt"; chip mức thích và cảm xúc. Cuối tab Lộ trình có 3 mục chỉ xem (`learning_roadmap_insights.dart`): Kỹ năng của bé (`/ChildRoadmap/{id}/skills`), Các lộ trình đã đăng ký (`/enrollments`), Gợi ý lộ trình (`/recommendations`). Chưa làm: popup chi tiết / hủy lộ trình đã đăng ký, mở và thêm lộ trình gợi ý (web có).
- [x] Điều ước bé đã gửi (chỉ xem; dùng truyện có sẵn / tạo truyện / từ chối làm trên web — điều ước đang chờ có nút mở web).
- [x] Thông báo trong app (`lib/features/notifications`, `/Notification`): danh sách (câu chữ theo loại thông báo như web, không hiện JSON), chưa đọc nổi bật, chạm để đánh dấu đã đọc và mở đúng màn (điều ước / lộ trình / kể lại → tab Học tập đúng bé; giám sát → màn Quản lý bé (thay màn Thông báo, Back về tab cũ); bảo mật, gói, thanh toán → Tài khoản; sự kiện → đúng sự kiện theo eventId; bé lên tuổi → Quản lý bé; truyện, đánh giá, báo cáo → Trang chủ), đánh dấu tất cả đã đọc, xoá có popup. Lối vào: chuông có số chưa đọc ở Trang chủ, dòng "Thông báo" trong Tài khoản; số chưa đọc làm mới khi mở / kéo tải lại / quay lại / app trở lại foreground, và ngay khi có thông báo mới qua SignalR `/hubs/notifications` (29/11, `notification_realtime.dart`, gói `signalr_netcore`; giữ kết nối ở `app.dart`, đăng xuất là đóng).
- [ ] Thông báo đẩy khi bé gửi điều ước, bé đọc xong truyện — **chờ Backend** (chưa có API đăng ký thiết bị nhận thông báo đẩy). Khi làm: không hiện khi máy đang ở Chế độ của bé.

---

## Không làm trên mobile

- Tạo truyện: Studio AI, nhập truyện có sẵn, tự viết, Truyện của tôi, gửi cộng đồng, giao cho nhiều bé (F-06, F-07, F-09, F-10).
- Sửa lộ trình, thư viện lộ trình mẫu.
- Gói, lượt AI, thanh toán, lịch sử giao dịch (F-03, F-04, F-05).
- Creator, Moderator, Admin: dùng web.
- Ngoài phạm vi chung (tài liệu 6): đa ngôn ngữ, nhân bản giọng nói, đọc offline.

## Cần sửa trong DESIGN.md (mục Mobile)

- [x] Bỏ "3 chỉ số", "biểu đồ 7 ngày" và tab "Báo cáo" của phụ huynh (dashboard, báo cáo tuần đã bỏ).
- [x] Bỏ nút "Lưu trữ" ở màn Duyệt (đã bỏ thao tác lưu trữ truyện của phụ huynh).
- [x] Cài đặt an toàn tự lưu, bỏ nút "Lưu" cố định.
- [x] Theo phạm vi mới (15/11): thanh đáy là Trang chủ · Bé · Học tập · Tài khoản (19/11 đổi Bé → Tìm kiếm); bỏ màn Studio, Duyệt, Thư viện, Thanh toán của phụ huynh.
- [x] % hoàn thành truyện và popup truyện ở thư viện của bé (03/12, đồng bộ web): Kết quả đọc có nhãn "Hoàn thành X%" và vòng "Hoàn thành" (đọc + tương tác đã làm + câu đố đã làm, lấy lần cao nhất mỗi phần; đo tiến độ, không đo độ đúng). Thư viện của bé: bấm bìa mở popup ([kid_story_popup.dart](lib/features/kid/library/kid_story_popup.dart)) có đường trang với ếch, "Trang x/y", thanh hoàn thành, nút Đọc từ đầu (`/kid/read/:id?from=start`) / Đọc tiếp hoặc Đọc truyện. Cần BE nhánh `feat/child-story-progress`. Chưa chạy thử trên thiết bị.
