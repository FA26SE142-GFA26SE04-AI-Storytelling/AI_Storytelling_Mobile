import 'package:flutter/foundation.dart';

import '../../../models/child_interaction_dto.dart';
import '../../../models/child_read_aloud_dto.dart';
import '../reader/kid_reader_audio.dart';
import 'kid_mic_coach.dart';
import 'kid_stage_widgets.dart';

/// Các lệnh gọi Backend của màn tương tác (màn đọc truyền vào, test truyền bản giả).
class KidInteractionActions {
  const KidInteractionActions({required this.attempt, this.steps, this.readAloud, this.freeAnswer});

  final Future<ListeningAttemptResult> Function(ListeningAttemptRequest request) attempt;
  /// CharacterLetter: ghi bước đọc âm / vẽ chữ ("tried" | "skipped").
  final Future<void> Function({required String sound, required String trace})? steps;
  /// Mic chấm mềm (RolePlay, CharacterLetter, SentenceBuilder, AlternateReading).
  final Future<ReadAloudResult> Function(String filePath, {int? lineId})? readAloud;
  /// CharacterTrial / WhatIf: lưu câu bé nói.
  final Future<void> Function(String filePath)? freeAnswer;
}

/// Kết quả khi đóng màn tương tác.
class KidInteractionResult {
  const KidInteractionResult({this.resume = false, this.replaySceneIndex});
  final bool resume;
  final int? replaySceneIndex;
}

/// Bộ số giả ngẫu nhiên cố định theo seed (mulberry32), port y hệt web: cùng id câu hỏi → cùng thứ tự như web.
/// Mọi phép toán cắt về 32 bit không dấu (mô phỏng Math.imul, >>>).
double Function() kidSeeded(int seed) {
  const m = 0xFFFFFFFF;
  var a = seed & m;
  return () {
    a = (a + 0x6d2b79f5) & m;
    var t = a;
    t = ((t ^ (t >>> 15)) * (t | 1)) & m;
    t = (t ^ ((t + (((t ^ (t >>> 7)) * (t | 61)) & m)) & m)) & m;
    return ((t ^ (t >>> 14)) & m) / 4294967296;
  };
}

/// Xáo kiểu Fisher–Yates (port `shuffle` của web): có từ 2 phần tử khác nhau thì luôn ra thứ tự khác thứ tự gốc.
List<T> kidShuffle<T>(List<T> items, double Function() random) {
  final out = List<T>.of(items);
  if (out.length < 2) return out;
  final allSame = out.every((x) => identical(x, out[0]));
  for (var attempt = 0; attempt < 8; attempt++) {
    for (var i = out.length - 1; i > 0; i--) {
      final j = (random() * (i + 1)).floor();
      final tmp = out[i];
      out[i] = out[j];
      out[j] = tmp;
    }
    if (allSame || out.indexed.any((e) => !identical(e.$2, items[e.$1]))) return out;
  }
  return [...items.skip(1), items.first];
}

/// Thứ tự đáp án hiện cho bé (web `shownOptions`): cố định theo id câu hỏi, dùng cho cả hiển thị lẫn tiếng đọc.
List<InteractionOption> kidShownOptions(ReadingInteraction it) => kidShuffle(it.options, kidSeeded(it.id));

/// Tông của dải phản hồi: xanh khi đúng, vàng nhẹ khi gợi ý, sao khi không chấm.
enum KidNoteTone { ok, hint, star }

/// Trạng thái dùng chung của "sân khấu": gửi câu trả lời, phát tiếng, dải phản hồi, xong/chưa.
/// Thân từng loại chỉ đọc/ghi qua đây; màn hình lắng nghe để vẽ lại.
class KidStage extends ChangeNotifier {
  KidStage({
    required this.interaction,
    required this.actions,
    required this.audio,
    required this.recorder,
    required this.onError,
    this.pictureUrl,
  });

  final ReadingInteraction interaction;
  final KidInteractionActions actions;
  final KidReaderAudio audio;
  final KidMicRecorder recorder;
  /// Tranh của đoạn truyện vừa nghe (Checkpoint Literal, TrueFalse…).
  final String? pictureUrl;
  /// Báo lỗi mạng cho bé (toast).
  final void Function(String message) onError;

  bool busy = false;
  /// Đã xong: hiện nút Đọc tiếp thay cho Bỏ qua.
  bool done = false;
  ListeningAttemptResult? result;
  /// Số lần đã gửi trong lần mở này (đổi khi gửi lại để chạy lại hiệu ứng).
  int tries = 0;
  String? note;
  KidNoteTone noteTone = KidNoteTone.hint;
  /// Khoá của câu đang phát (prompt, text, …) để chữ sáng theo giọng đọc.
  String? playingKey;
  bool _disposed = false;

  Map<String, String> get urls => interaction.audioUrls;
  Stream<Duration> get position => audio.positionStream;

  /// Phát lần lượt [items] (khoá, link); bỏ link trống.
  /// [onDone] gọi khi phát hết (cả khi không có link nào); không gọi nếu bị dừng hoặc phát cái khác.
  void play(List<(String, String?)> items, {VoidCallback? onDone}) {
    final list = items.where((e) => (e.$2 ?? '').trim().isNotEmpty).toList();
    if (list.isEmpty) {
      onDone?.call();
      return;
    }
    audio.playUrls(
      [for (final e in list) e.$2],
      onIndexChanged: (i) => _set(() => playingKey = list[i].$1),
      onCompleted: () {
        _set(() => playingKey = null);
        if (!_disposed) onDone?.call();
      },
    );
  }

  void playUrl(String? url, [String key = 'card']) => play([(key, url)]);

  void stop() {
    audio.stop();
    _set(() => playingKey = null);
  }

  /// Dải phản hồi; [audioUrl] phát kèm nếu có.
  void say(String? text, {KidNoteTone tone = KidNoteTone.hint, String? audioUrl}) {
    _set(() {
      note = (text ?? '').trim().isEmpty ? null : text!.trim();
      noteTone = tone;
    });
    if (audioUrl != null) playUrl(audioUrl, 'feedback');
  }

  /// Lời khen sau khi bé đọc to (xanh + tiếng "match" của tương tác nếu có).
  void praise(String text) => say(text, tone: KidNoteTone.ok, audioUrl: urls['match']);

  void finish() => _set(() => done = true);

  /// Gửi câu trả lời; tự hiện phản hồi + phát tiếng. [doneWhen] mặc định: hết lượt thử lại.
  /// [then] phát thêm sau tiếng phản hồi (vd. âm của chữ, câu ghép).
  /// Trả null khi lỗi; [onFail] trả true nếu thân tự xử lý lỗi (không hiện toast).
  Future<ListeningAttemptResult?> submit(
    ListeningAttemptRequest request, {
    bool Function(ListeningAttemptResult r)? doneWhen,
    List<(String, String?)> Function(ListeningAttemptResult r)? then,
    bool Function(Object error)? onFail,
  }) async {
    if (busy) return null;
    _set(() => busy = true);
    try {
      final r = await actions.attempt(request);
      if (_disposed) return r;
      tries++;
      result = r;
      final matched = r.matched == true;
      final tone = matched ? KidNoteTone.ok
          : !interaction.graded || r.matched == null ? KidNoteTone.star : KidNoteTone.hint;
      note = (r.feedback ?? '').trim().isEmpty ? (matched ? 'Giỏi quá!' : null) : r.feedback!.trim();
      noteTone = tone;
      if ((doneWhen ?? (x) => !x.canRetry)(r)) done = true;
      play([('feedback', r.feedbackAudioUrl), ...?then?.call(r)]);
      return r;
    } catch (e) {
      if (!(onFail?.call(e) ?? false)) onError('Em thử lại nhé, máy chưa gửi được câu trả lời.');
      return null;
    } finally {
      _set(() => busy = false);
    }
  }

  /// Tông thẻ của loại chọn một đáp án: [tried] các thẻ đã chọn, [last] thẻ vừa chọn, [playing] đang đọc thẻ này.
  KidCardTone toneFor(int id, {required Set<int> tried, int? last, bool playing = false}) {
    final r = result;
    if (busy && id == last) return KidCardTone.selected;
    if (r != null && r.revealed && r.correctOptionId == id) return KidCardTone.ok;
    if (r != null && id == last) {
      if (r.matched == true) return KidCardTone.ok;
      if (r.matched == null) return KidCardTone.star;
      return KidCardTone.dim;
    }
    if (playing) return KidCardTone.selected;
    if (tried.contains(id) || done) return KidCardTone.dim;
    return KidCardTone.idle;
  }

  void _set(VoidCallback change) {
    if (_disposed) return;
    change();
    notifyListeners();
  }

  @override
  void dispose() {
    _disposed = true;
    super.dispose();
  }
}
