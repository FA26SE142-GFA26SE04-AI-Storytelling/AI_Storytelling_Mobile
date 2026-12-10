import 'dart:async';
import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:wakelock_plus/wakelock_plus.dart';

import '../../../core/theme/tt_colors.dart';
import '../../../core/widgets/kid_panel.dart';
import '../../../core/widgets/tt_confirm_dialog.dart';
import '../../../core/widgets/tt_state_views.dart';
import '../../../core/widgets/tt_toast.dart';
import '../../../models/child_reading_dto.dart';
import '../data/kid_reading_repository.dart';
import '../data/kid_session_controller.dart';
import '../interaction/kid_interaction_screen.dart';
import '../quiz/kid_after_reading_screen.dart';
import '../time/kid_status_provider.dart';
import '../time/kid_time_layer.dart';
import 'kid_read_aloud_controller.dart';
import 'kid_listen_only_button.dart';
import 'kid_read_aloud_practice_page.dart';
import 'kid_reader_audio.dart';
import 'kid_reader_bottom_bar.dart';
import 'kid_reader_controller.dart';
import 'kid_reader_page.dart';
import 'kid_reader_pages.dart';
import 'kid_vocab_sheet.dart';

/// Màn đọc truyện của bé. Route: /kid/read/:storyId
class KidReaderScreen extends ConsumerStatefulWidget {
  const KidReaderScreen({
    super.key,
    required this.storyId,
    this.fromStart = false,
    this.audio,
  });

  final String storyId;

  /// Đọc lại từ đầu thay vì tiếp tục ở trang đã lưu.
  final bool fromStart;

  /// Bộ phát tiếng; để trống thì màn tự tạo (chỉ truyền khi kiểm thử).
  final KidReaderAudio? audio;

  @override
  ConsumerState<KidReaderScreen> createState() => _KidReaderScreenState();
}

class _KidReaderScreenState extends ConsumerState<KidReaderScreen>
    with WidgetsBindingObserver {
  late final KidReaderAudio _audio;
  PageController? _pageController;
  StreamSubscription<bool>? _playingSub;

  bool _isAudioPlaying = false;
  int? _activeSegmentId;

  /// Đoạn đang đọc có mốc thời gian từng chữ thì mới tô sáng.
  bool _highlightActive = true;

  /// Đã báo "chưa có tô sáng chữ" trong lần mở truyện này.
  bool _noHighlightTold = false;

  /// Cờ để chỉ tự động phát lần đầu khi chuyển sang ready một lần duy nhất.
  bool _didAutoPlay = false;

  /// Cờ chống mở chồng hộp thoại tương tác.
  bool _askingInteraction = false;

  /// Đang ở trang "Luyện đọc to" (sau trang cuối, không phải trang của controller).
  bool _onPractice = false;

  /// Chế độ "Cả trang": tranh phủ kín màn, phụ đề ở đáy (bật tay, giữ khi xoay dọc).
  bool _captionOn = false;

  /// Hiện phụ đề trên tranh khi ở chế độ "Cả trang".
  bool _subOn = true;

  /// Thanh trên/dưới có đang hiện không (chỉ tự ẩn ở chế độ "Cả trang").
  bool _chromeVisible = true;
  Timer? _chromeTimer;

  /// Giữ PageView khi đổi giữa Column và Stack để không mất trang đang đọc.
  final GlobalKey _pageViewKey = GlobalKey();

  late final KidSessionController _kidSession;

  @override
  void initState() {
    super.initState();
    // Tắt thông báo khi bé đang đọc.
    SystemChrome.setEnabledSystemUIMode(SystemUiMode.immersiveSticky);
    // Bé nghe lâu không chạm: giữ màn hình sáng (máy không hỗ trợ thì bỏ qua).
    WakelockPlus.enable().catchError((_) {});
    _audio = widget.audio ?? KidReaderAudio();
    _kidSession = ref.read(kidSessionProvider.notifier);
    _playingSub = _audio.playingStream.listen((playing) {
      // Đang nghe đọc cũng tính là bé đang dùng, phiên không hết hạn vì "không chạm".
      _kidSession.narrating = playing;
      if (mounted) setState(() => _isAudioPlaying = playing);
    });
    WidgetsBinding.instance.addObserver(this);
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (mounted) {
        ref
            .read(kidReaderControllerProvider(widget.storyId).notifier)
            .load(fromStart: widget.fromStart);
      }
    });
  }

  @override
  void dispose() {
    WidgetsBinding.instance.removeObserver(this);
    _playingSub?.cancel();
    _chromeTimer?.cancel();
    _kidSession.narrating = false;
    WakelockPlus.disable().catchError((_) {});
    // Trả lại cho phép xoay mọi hướng (đã khoá ngang/dọc khi dùng "Cả trang").
    SystemChrome.setPreferredOrientations(DeviceOrientation.values);
    _audio.dispose();
    _pageController?.dispose();
    // Trả về mặc định của app (hiện cả hai thanh), app chưa đặt edgeToEdge ở đâu.
    SystemChrome.setEnabledSystemUIMode(
      SystemUiMode.manual,
      overlays: SystemUiOverlay.values,
    );
    super.dispose();
  }

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    if (state == AppLifecycleState.paused ||
        state == AppLifecycleState.inactive ||
        state == AppLifecycleState.hidden) {
      _cancelAloud();
      _audio.stop();
    }
  }

  // ─── Helpers ──────────────────────────────────────────────────────────────

  /// Hiện thanh và hẹn 5 giây sau tự ẩn (chế độ "Cả trang").
  void _showChrome() {
    _chromeTimer?.cancel();
    if (!_chromeVisible) setState(() => _chromeVisible = true);
    _chromeTimer = Timer(const Duration(seconds: 5), () {
      if (mounted) setState(() => _chromeVisible = false);
    });
  }

  /// Chạm tranh: thanh đang hiện thì ẩn ngay, đang ẩn thì hiện lại.
  void _toggleChrome() {
    if (_chromeVisible) {
      _chromeTimer?.cancel();
      setState(() => _chromeVisible = false);
    } else {
      _showChrome();
    }
  }

  /// Bật "Cả trang" thì xoay ngang; tắt thì về dọc và giữ dọc tới khi rời màn đọc.
  void _toggleCaption() {
    final on = !_captionOn;
    SystemChrome.setPreferredOrientations(
      on
          ? [DeviceOrientation.landscapeLeft, DeviceOrientation.landscapeRight]
          : [DeviceOrientation.portraitUp],
    );
    setState(() => _captionOn = on);
    if (on) {
      _showChrome();
    } else {
      _chromeTimer?.cancel();
    }
  }

  void _toast(String message, {TtToastType type = TtToastType.info}) {
    showTtToast(
      context,
      message,
      type: type,
      bottomOffset: _kToastBottomOffset,
    );
  }

  KidReaderController get _notifier =>
      ref.read(kidReaderControllerProvider(widget.storyId).notifier);

  KidReaderState get _readerState =>
      ref.read(kidReaderControllerProvider(widget.storyId));

  /// Bố mẹ cho dùng giọng nói (mic). Tắt thì tương tác không có bước đọc to (như `voiceOn` của web).
  bool get _voiceOn =>
      !ref.read(kidStatusProvider).disabledFeatures.contains(kKidFeatureVoice);

  /// Huỷ bản ghi đọc to dở dang (không gửi chấm) và bỏ kết quả đang tô.
  void _cancelAloud() => unawaited(
    ref.read(kidReadAloudControllerProvider(widget.storyId).notifier).cancel(),
  );

  ReadingSegment? _aloudTarget(ReadingScene scene) {
    final segs = [...scene.segments]
      ..sort((a, b) => a.segmentOrder.compareTo(b.segmentOrder));
    if (segs.isEmpty) return null;

    final state = ref.read(kidReadAloudControllerProvider(widget.storyId));
    final res = state.result;
    if (res != null) {
      final idx = segs.indexWhere((s) => s.segmentId == res.segmentId);
      if (idx != -1) {
        return segs[(idx + 1) % segs.length];
      }
    }

    if (_activeSegmentId != null) {
      final idx = segs.indexWhere((s) => s.segmentId == _activeSegmentId);
      if (idx != -1) return segs[idx];
    }

    return segs.first;
  }

  /// [skipGuard]: bé vừa chọn "Đọc tiếp"/"Để sau" ở màn tương tác thì cho lật
  /// luôn, không hỏi lại (như `guarded → then` của web).
  /// [play]: có đọc tiếp trang mới không; null thì như web: giọng kể đang đọc (hoặc chế độ
  /// "nghe trước") thì đọc, bé đã bấm dừng thì không.
  void _goTo(int i, {bool skipGuard = false, bool? play}) {
    final state = ref.read(kidReaderControllerProvider(widget.storyId));
    final totalPages = state.totalPages;
    final practiceText = state.content?.readAloudPractice?.text.trim() ?? '';
    final isPractice = i == totalPages && practiceText.isNotEmpty;
    if (i < 0 || (i >= totalPages && !isPractice)) return;

    final cur = state.currentPage;
    if (!skipGuard && i > cur && cur >= 0 && cur < state.pages.length) {
      // Tương tác chỉ gắn ở trang cuối của cảnh nên chỉ chặn ở trang đó.
      final curScene = state.pages[cur].scene;
      if (_notifier.isInteractionPending(curScene)) {
        final pc = _pageController;
        if (pc != null && pc.hasClients && pc.page?.round() != cur) {
          pc.jumpToPage(cur);
        }
        _askInteraction(cur, nextPage: i);
        return;
      }
    }

    // Phải tính trước khi stop() làm _isAudioPlaying đổi.
    final narrate =
        play ??
        (_isAudioPlaying || state.readingMode == KidReadingMode.listenFirst);
    _cancelAloud();
    _audio.stop();
    setState(() {
      _activeSegmentId = null;
      _onPractice = isPractice;
    });

    if (isPractice) {
      final pc = _pageController;
      if (pc != null && pc.hasClients && pc.page?.round() != i) {
        pc.animateToPage(
          i,
          duration: const Duration(milliseconds: 300),
          curve: Curves.easeOut,
        );
      }
      return;
    }

    _notifier.goToPage(i);

    final pc = _pageController;
    if (pc != null && pc.hasClients && pc.page?.round() != i) {
      pc.animateToPage(
        i,
        duration: const Duration(milliseconds: 300),
        curve: Curves.easeOut,
      );
    }

    // Lật qua lại cảnh đã làm tương tác thì không hỏi lại (kể cả khi giọng kể tự đọc tiếp);
    // chỉ khi bé bấm loa nghe lại (_onToggleAudio) mới mở vòng làm mới.
    if (narrate) _playPage(i);
  }

  /// [sceneIndex]: vị trí cảnh cần nghe lại → mở trang đầu của cảnh đó.
  void _replayScene(int sceneIndex) {
    final state = ref.read(kidReaderControllerProvider(widget.storyId));
    if (!state.pages.any((p) => p.sceneIndex == sceneIndex)) return;
    final idx = firstPageOfScene(state.pages, sceneIndex);

    _cancelAloud();
    _audio.stop();
    if (mounted) {
      setState(() {
        _activeSegmentId = null;
        _onPractice = false;
      });
    }

    _notifier.goToPage(idx);

    final pc = _pageController;
    if (pc != null && pc.hasClients && pc.page?.round() != idx) {
      pc.animateToPage(
        idx,
        duration: const Duration(milliseconds: 300),
        curve: Curves.easeOut,
      );
    }

    _playPage(idx);
  }

  Future<void> _askInteraction(int pageIndex, {int? nextPage}) async {
    if (_askingInteraction) return;
    _askingInteraction = true;
    try {
      final state = ref.read(kidReaderControllerProvider(widget.storyId));
      if (pageIndex < 0 || pageIndex >= state.pages.length) return;

      final scene = state.pages[pageIndex].scene;
      if (!_notifier.isInteractionPending(scene) || scene.interaction == null) {
        return;
      }

      _audio.stop();
      if (mounted) {
        setState(() => _activeSegmentId = null);
      }

      final it = scene.interaction!;
      final voiceOn = _voiceOn;
      _cancelAloud();
      final r = await Navigator.of(context).push<KidInteractionResult>(
        PageRouteBuilder<KidInteractionResult>(
          // Nền sân khấu hơi trong suốt để thấy trang truyện phía sau.
          opaque: false,
          transitionDuration: const Duration(milliseconds: 300),
          pageBuilder: (_, _, _) => KidInteractionScreen(
            interaction: it,
            audio: _audio,
            pictureUrl: scenePictures(scene).last.url,
            actions: KidInteractionActions(
              attempt: (request) => _notifier.attemptInteraction(
                interactionId: it.id,
                request: request,
              ),
              steps: ({required sound, required trace}) => _notifier
                  .saveListeningSteps(it.id, sound: sound, trace: trace),
              // Bố mẹ tắt đọc to: không có mic (các thân tự bỏ qua bước nói).
              readAloud: voiceOn
                  ? (path, {lineId}) => _notifier.interactionReadAloud(
                      it.id,
                      path,
                      lineId: lineId,
                    )
                  : null,
              freeAnswer: voiceOn
                  ? (path) => _notifier.interactionFreeAnswer(it.id, path)
                  : null,
            ),
          ),
          transitionsBuilder: (_, anim, _, child) => SlideTransition(
            position: Tween<Offset>(begin: const Offset(0, 1), end: Offset.zero)
                .animate(
                  CurvedAnimation(parent: anim, curve: Curves.easeOutCubic),
                ),
            child: child,
          ),
        ),
      );

      _askingInteraction = false;
      if (!mounted) return;
      if (r == null) return;

      if (r.replaySceneIndex != null) {
        _notifier.reaskInteraction(it.id);
        _replayScene(r.replaySceneIndex!);
      } else if (r.resume) {
        if (nextPage != null) {
          _goTo(nextPage, skipGuard: true, play: true);
        } else {
          final curState = ref.read(
            kidReaderControllerProvider(widget.storyId),
          );
          if (pageIndex < curState.totalPages - 1) {
            _goTo(pageIndex + 1, skipGuard: true, play: true);
          }
        }
      }
    } finally {
      _askingInteraction = false;
    }
  }

  void _playPage(int pageIndex) {
    final state = ref.read(kidReaderControllerProvider(widget.storyId));
    if (pageIndex < 0 || pageIndex >= state.pages.length) return;

    // Chỉ phát các đoạn thuộc chữ của tranh này.
    final scene = state.pages[pageIndex].scene;
    final segments = [...scene.segments]
      ..sort((a, b) => a.segmentOrder.compareTo(b.segmentOrder));
    final urls = segments.map((s) => s.audioUrl).toList();

    final hasAudio = segments.any(
      (s) => s.audioUrl != null && s.audioUrl!.trim().isNotEmpty,
    );

    _notifier.markTtsStarted();

    if (!hasAudio) {
      if (_notifier.isInteractionPending(scene)) {
        _askInteraction(pageIndex);
        return;
      }
      // Không có audio thì không tự lật: bé tự đọc và tự chuyển trang (tự lật làm bé không lùi trang được).
      return;
    }

    _audio.playUrls(
      urls,
      onIndexChanged: (idx) {
        if (!mounted) return;
        final timed = hasWordTimings(segments[idx].wordTimingsJson);
        setState(() {
          _activeSegmentId = segments[idx].segmentId;
          _highlightActive = timed;
        });
        // Như web: mỗi lần mở truyện chỉ báo một lần.
        if (!timed && !_noHighlightTold) {
          _noHighlightTold = true;
          _toast('Truyện này chưa có tô sáng chữ khi nghe đọc.');
        }
      },
      onCompleted: () {
        if (!mounted) return;
        _notifier.markTtsCompleted();
        _notifier.markPageCompleted();
        setState(() => _activeSegmentId = null);

        final curState = ref.read(kidReaderControllerProvider(widget.storyId));
        final pages = curState.pages;
        if (pageIndex >= 0 && pageIndex < pages.length) {
          final sceneNow = pages[pageIndex].scene;
          if (_notifier.isInteractionPending(sceneNow)) {
            _askInteraction(pageIndex);
            return;
          }
        }

        // Như web (sceneEnded): đọc hết trang thì sang trang sau và đọc tiếp, mọi chế độ.
        if (curState.currentPage == pageIndex &&
            pageIndex < curState.totalPages - 1) {
          Future.delayed(const Duration(milliseconds: 600), () {
            if (!mounted) return;
            final nowPage = ref
                .read(kidReaderControllerProvider(widget.storyId))
                .currentPage;
            if (nowPage == pageIndex) {
              _goTo(pageIndex + 1, play: true);
            }
          });
        }
      },
    );
  }

  bool _isAudioAvailable(ReadingScene scene) {
    return scene.segments.any(
      (s) => s.audioUrl != null && s.audioUrl!.trim().isNotEmpty,
    );
  }

  void _onToggleAudio(int currentPage, ReadingContent content) {
    _cancelAloud();
    if (_isAudioPlaying) {
      _audio.stop();
      setState(() => _activeSegmentId = null);
    } else {
      // Như web (onListen): nghe lại cảnh đã làm tương tác thì mở vòng làm mới trước.
      final sceneIndex = _readerState.sceneIndexOfPage(currentPage);
      if (_notifier.canReplayInteraction(sceneIndex)) {
        _notifier.replayInteraction(sceneIndex).whenComplete(() {
          if (mounted && _readerState.currentPage == currentPage) {
            _playPage(currentPage);
          }
        });
        return;
      }
      _playPage(currentPage);
    }
  }

  /// Nút "⋯" của thanh trên ở màn hẹp: Chỉ nghe, chế độ đọc, dấu trang, yêu thích — mỗi mục có icon + chữ.
  Widget _moreMenu(KidReaderState state, VoidCallback toggleMode) {
    final tt = context.tt;
    final listenFirst = state.readingMode == KidReadingMode.listenFirst;
    PopupMenuItem<VoidCallback> item(VoidCallback run, IconData icon, Color color, String label) => PopupMenuItem(
      value: run,
      height: 52,
      child: Row(children: [
        Icon(icon, color: color),
        const SizedBox(width: 12),
        Text(label, style: TextStyle(fontFamily: 'Baloo2', fontSize: 18, fontWeight: FontWeight.w700, color: tt.text)),
      ]),
    );
    return PopupMenuButton<VoidCallback>(
      tooltip: 'Thêm',
      icon: Icon(Icons.more_horiz_rounded, color: tt.text, size: 28),
      style: IconButton.styleFrom(minimumSize: const Size(48, 48)),
      onSelected: (run) => run(),
      itemBuilder: (_) => [
        item(_notifier.toggleListenOnly, Icons.headset_rounded, state.listenOnly ? tt.goldDeep : tt.muted,
            state.listenOnly ? 'Tắt chỉ nghe' : 'Chỉ nghe'),
        item(toggleMode, listenFirst ? Icons.menu_book_rounded : Icons.record_voice_over_rounded, tt.sky,
            listenFirst ? 'Tự đọc truyện' : 'Nghe truyện'),
        item(_notifier.toggleBookmark, state.isBookmarked ? Icons.bookmark_rounded : Icons.bookmark_border_rounded,
            tt.goldDeep, state.isBookmarked ? 'Bỏ dấu trang' : 'Đánh dấu trang'),
        item(_notifier.toggleFavorite, state.isFavorite ? Icons.favorite_rounded : Icons.favorite_border_rounded,
            tt.danger, state.isFavorite ? 'Bỏ yêu thích' : 'Yêu thích'),
      ],
    );
  }

  Future<void> _confirmExit() async {
    final state = ref.read(kidReaderControllerProvider(widget.storyId));
    if (state.isFinished) {
      _cancelAloud();
      _audio.stop();
      if (mounted) context.go('/kid');
      return;
    }

    final confirmed = await showConfirmDialog(
      context,
      title: 'Em muốn thoát truyện?',
      message: 'Tiến độ đọc vẫn được lưu lại.',
      confirmLabel: 'Thoát',
      cancelLabel: 'Ở lại',
    );
    if (!confirmed) return;

    await _notifier.saveProgressNow();
    _cancelAloud();
    _audio.stop();
    if (mounted) context.go('/kid');
  }

  /// Đọc xong không mất gì (đọc lại được) nên không hỏi lại.
  Future<void> _complete() async {
    _cancelAloud();
    _audio.stop();
    await _notifier.complete();
  }

  void _openVocab(ReadingVocabulary v) {
    final state = ref.read(kidReaderControllerProvider(widget.storyId));
    final sessionId = state.sessionId;
    if (sessionId == null) return;

    showKidVocabSheet(
      context,
      term: v.term,
      loadDefinition: () => ref
          .read(kidReadingRepositoryProvider)
          .definition(sessionId.toString(), vocabularyId: v.id),
      onCollect: () async {
        final ok = await _notifier.collectWord(v.id);
        if (!ok) throw Exception('Không thể cất từ');
      },
    );
  }

  // ─── Build ────────────────────────────────────────────────────────────────

  @override
  Widget build(BuildContext context) {
    // Lắng nghe chuyển sang ready → auto play + jump page
    ref.listen(kidReaderControllerProvider(widget.storyId), (prev, next) {
      // Đọc xong thì tắt giọng đọc trước khi sang màn sau khi đọc.
      if (next.isFinished && !(prev?.isFinished ?? false)) {
        _audio.stop();
        // Màn sau khi đọc thiết kế cho màn dọc: xoay về dọc (rời màn đọc thì dispose mở lại mọi hướng).
        SystemChrome.setPreferredOrientations([DeviceOrientation.portraitUp]);
        _chromeTimer?.cancel();
        _captionOn = false;
      }
      if (next.status == KidReaderStatus.ready) {
        // Jump PageController nếu đã tạo
        final pc = _pageController;
        if (pc != null && pc.hasClients) {
          final page = pc.page?.round();
          // Trang luyện đọc không phải trang của controller: đừng kéo về.
          if (!_onPractice && page != next.currentPage) {
            pc.jumpToPage(next.currentPage);
          }
        }

        // Auto play lần đầu khi listenFirst
        if (!_didAutoPlay && next.readingMode == KidReadingMode.listenFirst) {
          _didAutoPlay = true;
          WidgetsBinding.instance.addPostFrameCallback((_) {
            if (mounted) _playPage(next.currentPage);
          });
        }
      }
    });

    // Lắng nghe lỗi → toast
    ref.listen(
      kidReaderControllerProvider(widget.storyId)
          .select((s) => s.lastErrorMessage),
      (prev, next) {
        if (next != null && next.isNotEmpty && mounted) {
          _toast(next, type: TtToastType.error);
        }
      },
    );

    // Lắng nghe exitReason → toast + điều hướng
    ref.listen(kidReaderControllerProvider(widget.storyId), (prev, next) {
      if (next.readingTime?.state == 'Break' &&
          prev?.readingTime?.state != 'Break') {
        _audio.stop();
        _cancelAloud();
      }
      if (next.exitReason != null &&
          next.exitReason != prev?.exitReason &&
          next.exitReason!.isNotEmpty &&
          mounted) {
        _audio.stop();
        _toast(next.exitReason!, type: TtToastType.info);
        // Sảnh hỏi lại /me ngay để hiện màn chặn (giờ ngủ, hết phút, ngoài khung) không phải chờ lượt hỏi kế.
        ref.read(kidStatusProvider.notifier).refresh();
        context.go('/kid');
      }
    });

    // Lắng nghe lỗi đọc to → toast + clearError
    ref.listen(kidReadAloudControllerProvider(widget.storyId), (prev, next) {
      if (next.errorMessage != null &&
          next.errorMessage!.isNotEmpty &&
          mounted) {
        _toast(next.errorMessage!, type: TtToastType.error);
        ref
            .read(kidReadAloudControllerProvider(widget.storyId).notifier)
            .clearError();
      }
    });

    // Lắng nghe kết quả đọc to → toast chúc mừng
    ref.listen(kidReadAloudControllerProvider(widget.storyId), (prev, next) {
      if (next.result != null && prev?.result != next.result && mounted) {
        final msg = next.result!.message.trim();
        _toast(
          msg.isNotEmpty ? msg : 'Em đọc hay quá!',
          type: TtToastType.success,
        );
        final practiceAudio =
            ref
                .read(kidReaderControllerProvider(widget.storyId))
                .content
                ?.readAloudPractice
                ?.praiseAudioUrl ??
            '';
        if (next.practice &&
            next.result!.goodCount < next.result!.totalCount &&
            practiceAudio.trim().isNotEmpty) {
          _audio.playUrls([practiceAudio]);
        }
      }
    });

    final readingTime = ref
        .watch(kidReaderControllerProvider(widget.storyId))
        .readingTime;
    final state = ref.watch(kidReaderControllerProvider(widget.storyId));
    final aloud = ref.watch(kidReadAloudControllerProvider(widget.storyId));
    final tt = context.tt;
    // Đang immersiveSticky nên padding hệ thống thường = 0: lấy max với viewPadding để tránh
    // tai thỏ / lỗ camera (tới cả hai bên khi xoay landscapeLeft/Right) và thanh điều hướng.
    final pad = MediaQuery.paddingOf(context);
    final viewPad = MediaQuery.viewPaddingOf(context);
    final insets = EdgeInsets.fromLTRB(
      math.max(pad.left, viewPad.left),
      math.max(pad.top, viewPad.top),
      math.max(pad.right, viewPad.right),
      math.max(pad.bottom, viewPad.bottom),
    );
    // Cả trang: phần ngoài vùng an toàn tô đen để không lộ nền sáng.
    final captionStage =
        state.status == KidReaderStatus.ready &&
        !state.isFinished &&
        _captionOn &&
        !_onPractice;

    return Scaffold(
      backgroundColor: captionStage ? Colors.black : tt.bg,
      // Trong truyện chỉ phủ màn nghỉ giữa giờ (như Web); các kiểu chặn khác thì signal bắt thoát về sảnh.
      body: KidTimeGate(
        status: readingTime?.state == 'Break' ? readingTime : null,
        onDone: () => ref
            .read(kidReaderControllerProvider(widget.storyId).notifier)
            .recheckSignal(),
        child: Padding(
          padding: insets,
          // Như SafeArea: con không cộng thêm padding hệ thống lần nữa.
          child: MediaQuery.removePadding(
            context: context,
            removeLeft: true,
            removeTop: true,
            removeRight: true,
            removeBottom: true,
            child: switch (state.status) {
              KidReaderStatus.loading => Padding(
                padding: const EdgeInsets.all(24),
                child: KidPanel(
                  borderColor: tt.primary,
                  child: const Column(
                    mainAxisSize: MainAxisSize.min,
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      TtSkeleton(height: 200),
                      SizedBox(height: 16),
                      TtSkeleton(height: 20),
                      SizedBox(height: 12),
                      TtSkeleton(height: 20),
                    ],
                  ),
                ),
              ),
              KidReaderStatus.error => TtErrorState(
                title: 'Chưa mở được truyện',
                message: state.lastErrorMessage?.isNotEmpty == true
                    ? state.lastErrorMessage!
                    : 'Em thử lại nhé',
                onRetry: _notifier.load,
              ),
              KidReaderStatus.ready => _buildReadyBody(
                context,
                state,
                tt,
                aloud,
              ),
            },
          ),
        ),
      ),
    );
  }

  Widget _buildReadyBody(
    BuildContext context,
    KidReaderState state,
    TtColors tt,
    KidReadAloudState aloud,
  ) {
    final content = state.content;
    if (content == null) {
      return TtErrorState(
        title: 'Chưa mở được truyện',
        message: 'Em thử lại nhé',
        onRetry: _notifier.load,
      );
    }

    // Khởi tạo PageController lazy (chỉ một lần khi ready)
    _pageController ??= PageController(initialPage: state.currentPage);

    final layout = kidReaderLayoutFor(MediaQuery.sizeOf(context));

    final currentPage = state.currentPage;
    final totalPages = state.totalPages;
    // Mỗi trang là một tranh: cảnh con chỉ gồm đoạn chữ của tranh đó.
    final scenes = [for (final p in state.pages) p.scene];

    final currentScene = (currentPage >= 0 && currentPage < scenes.length)
        ? scenes[currentPage]
        : null;
    final audioAvailable =
        currentScene != null && _isAudioAvailable(currentScene);
    final practice = content.readAloudPractice;
    // Như Web: bố mẹ tắt giọng nói thì bỏ trang luyện đọc to cuối truyện.
    final voiceOn = !ref
        .watch(kidStatusProvider)
        .disabledFeatures
        .contains(kKidFeatureVoice);
    final hasPractice =
        voiceOn && practice != null && practice.text.trim().isNotEmpty;
    void togglePractice() => ref
        .read(kidReadAloudControllerProvider(widget.storyId).notifier)
        .toggle(
          practice!.interactionId,
          practice: true,
          onStart: () => _audio.stop(),
        );

    // Nếu đã hoàn thành
    if (state.isFinished && state.completedResult != null) {
      return KidAfterReadingScreen(
        sessionId: content.sessionId,
        result: state.completedResult!,
        scenes: content.scenes,
      );
    }

    final canCaption = !_onPractice;
    final caption = _captionOn && canCaption;
    if (!caption) {
      // Rời "Cả trang" (tắt, xoay dọc, sang trang luyện đọc): lần sau vào lại thanh phải hiện.
      _chromeTimer?.cancel();
      _chromeVisible = true;
    } else if (_chromeVisible && !(_chromeTimer?.isActive ?? false)) {
      // Vào lại "Cả trang" khi xoay ngang/quay lại từ luyện đọc: hẹn ẩn thanh.
      WidgetsBinding.instance.addPostFrameCallback((_) {
        if (mounted) _showChrome();
      });
    }
    final chromeShown = !caption || _chromeVisible;
    final noMotion = MediaQuery.disableAnimationsOf(context);
    // Thanh lật trang gọn khi Cả trang hoặc màn ngang thấp; dọc thường giữ nguyên.
    final compactBar = caption || MediaQuery.sizeOf(context).height < 500;

    void toggleMode() {
      final newMode = state.readingMode == KidReadingMode.listenFirst
          ? KidReadingMode.readFirst
          : KidReadingMode.listenFirst;
      _notifier.setReadingMode(newMode);
      if (newMode == KidReadingMode.listenFirst && !_onPractice) {
        _playPage(currentPage);
      } else {
        _audio.stop();
      }
    }

    final Widget header = Padding(
      padding: const EdgeInsets.fromLTRB(12, 8, 12, 4),
      child: LayoutBuilder(
        builder: (context, box) => Row(
          children: [
            // Nút thoát
            IconButton(
              onPressed: _confirmExit,
              icon: const Icon(Icons.close_rounded),
              tooltip: 'Thoát truyện',
              style: IconButton.styleFrom(minimumSize: const Size(48, 48)),
            ),
            const SizedBox(width: 4),

            // Tiêu đề
            Expanded(
              child: Text(
                content.title,
                style: TextStyle(
                  fontFamily: 'Baloo2',
                  fontWeight: FontWeight.w800,
                  fontSize: 20,
                  color: tt.text,
                ),
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
              ),
            ),
            const SizedBox(width: 8),

            // Chỉ số trang
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
              decoration: BoxDecoration(
                color: tt.gold.withValues(alpha: 0.2),
                borderRadius: BorderRadius.circular(20),
              ),
              child: Text(
                _onPractice
                    ? '${totalPages + 1} / ${totalPages + 1}'
                    : '${currentPage + 1} / ${totalPages + (hasPractice ? 1 : 0)}',
                style: TextStyle(
                  fontFamily: 'Nunito',
                  fontWeight: FontWeight.w700,
                  fontSize: 13,
                  color: tt.goldDeep,
                ),
              ),
            ),
            const SizedBox(width: 4),

            // Cả trang: tranh phủ kín màn, phụ đề ở đáy (mọi hướng, bật thì tự xoay ngang)
            if (canCaption) ...[
              KidListenOnlyButton(
                on: _captionOn,
                icon: Icons.fit_screen_rounded,
                label: 'Cả trang',
                tooltipOff: 'Xem tranh cả trang',
                tooltipOn: 'Về trang đọc thường',
                // Rộng hơn "Chỉ nghe": thanh ngang điện thoại nhỏ (~640) không đủ chỗ cho cả hai chữ.
                showLabel: box.maxWidth >= 720,
                onPressed: _toggleCaption,
              ),
              const SizedBox(width: 4),
              // Màn hẹp (đang xoay dọc) không đủ chỗ cho nút phụ đề.
              if (caption && box.maxWidth >= 420) ...[
                KidListenOnlyButton(
                  on: _subOn,
                  icon: _subOn
                      ? Icons.subtitles_rounded
                      : Icons.subtitles_off_rounded,
                  label: 'Phụ đề',
                  tooltipOn: 'Ẩn phụ đề',
                  tooltipOff: 'Hiện phụ đề',
                  showLabel: false,
                  onPressed: () => setState(() => _subOn = !_subOn),
                ),
                const SizedBox(width: 4),
              ],
            ],

            // Màn hẹp: 4 nút phụ gom vào "⋯" (có chữ) để tên truyện không bị cắt và bé hiểu từng nút.
            if (box.maxWidth < 480)
              _moreMenu(state, toggleMode)
            else ...[
            // Chỉ nghe: bật thì không hỏi tương tác (PUT listen-only như web)
            KidListenOnlyButton(
              on: state.listenOnly,
              showLabel: true,
              onPressed: _notifier.toggleListenOnly,
            ),

            // Chế độ đọc
            IconButton(
              onPressed: toggleMode,
              icon: Icon(
                state.readingMode == KidReadingMode.listenFirst
                    ? Icons.record_voice_over_rounded
                    : Icons.menu_book_rounded,
              ),
              tooltip: state.readingMode == KidReadingMode.listenFirst
                  ? 'Nghe truyện'
                  : 'Đọc cùng truyện',
              iconSize: 22,
            ),

            // Dấu trang
            AnimatedSwitcher(
              duration: const Duration(milliseconds: 200),
              transitionBuilder: (child, animation) =>
                  ScaleTransition(scale: animation, child: child),
              child: IconButton(
                key: ValueKey(state.isBookmarked),
                onPressed: _notifier.toggleBookmark,
                icon: Icon(
                  state.isBookmarked
                      ? Icons.bookmark_rounded
                      : Icons.bookmark_border_rounded,
                  color: state.isBookmarked ? tt.goldDeep : tt.muted,
                ),
                tooltip: state.isBookmarked ? 'Bỏ dấu trang' : 'Đánh dấu trang',
                iconSize: 22,
              ),
            ),

            // Yêu thích
            AnimatedSwitcher(
              duration: const Duration(milliseconds: 200),
              transitionBuilder: (child, animation) =>
                  ScaleTransition(scale: animation, child: child),
              child: IconButton(
                key: ValueKey(state.isFavorite),
                onPressed: _notifier.toggleFavorite,
                icon: Icon(
                  state.isFavorite
                      ? Icons.favorite_rounded
                      : Icons.favorite_border_rounded,
                  color: state.isFavorite ? tt.danger : tt.muted,
                ),
                tooltip: state.isFavorite ? 'Bỏ yêu thích' : 'Thêm yêu thích',
                iconSize: 22,
              ),
            ),
            ],
          ],
        ),
      ),
    );

    final showDone =
        !state.isFinished &&
        (hasPractice ? _onPractice : currentPage == totalPages - 1);

    final captionInset = chromeShown
        ? 16 +
              (compactBar ? _kCompactBottomBarHeight : _kBottomBarHeight) +
              (showDone
                  ? (compactBar
                        ? _kCompactDoneButtonHeight
                        : _kDoneButtonHeight)
                  : 0)
        : 16.0;

    final Widget pageView = PageView.builder(
      key: _pageViewKey,
      controller: _pageController,
      // Dựng sẵn trang trước/sau để tranh tải trước, lật trang không phải chờ.
      allowImplicitScrolling: true,
      itemCount: totalPages + (hasPractice ? 1 : 0),
      onPageChanged: (i) {
        if (i == totalPages
            ? !_onPractice
            : (i != state.currentPage || _onPractice)) {
          _goTo(i);
        }
      },
      itemBuilder: (context, i) {
        if (i == totalPages && hasPractice) {
          final audioUrl = practice.audioUrl ?? '';
          return KidReadAloudPracticePage(
            practice: practice,
            result: aloud.practice ? aloud.result : null,
            recording: aloud.recording && aloud.practice,
            sending: aloud.sending && aloud.practice,
            onMic: togglePractice,
            onRetry: () => ref
                .read(kidReadAloudControllerProvider(widget.storyId).notifier)
                .clear(),
            onPlaySample: audioUrl.trim().isEmpty
                ? null
                : () => _audio.playUrls([audioUrl]),
          );
        }
        if (i < 0 || i >= scenes.length) {
          return const SizedBox.shrink();
        }
        return KidReaderPage(
          scene: scenes[i],
          vocabulary: content.vocabulary,
          activeSegmentId: i == currentPage ? _activeSegmentId : null,
          highlightActive: _highlightActive,
          segmentDuration: () => _audio.duration,
          aloudSegmentId: i == currentPage && aloud.recording
              ? aloud.segmentId
              : null,
          aloudResult:
              i == currentPage &&
                  !aloud.practice &&
                  aloud.result != null &&
                  scenes[i].segments.any(
                    (s) => s.segmentId == aloud.result!.segmentId,
                  )
              ? aloud.result
              : null,
          layout: caption ? KidReaderLayout.caption : layout,
          showCaption: _subOn,
          positionStream: _audio.positionStream,
          onNextPage: i == currentPage ? () => _goTo(i + 1) : null,
          captionBottomInset: captionInset,
          isNarrating: i == currentPage && _isAudioPlaying,
          isAloudBusy: i == currentPage && (aloud.recording || aloud.sending),
          onVocabTap: _openVocab,
          onAloudHintTap: (message) => _toast(message, type: TtToastType.info),
        );
      },
    );

    final bottomWidgets = <Widget>[
      // ── Bottom ──
      if (!state.isFinished) ...[
        // Nút hoàn thành khi ở trang cuối
        if (showDone) ...[
          Padding(
            padding: EdgeInsets.fromLTRB(16, compactBar ? 6 : 12, 16, 0),
            child: KidBtn3D(
              label: 'Em đọc xong rồi',
              icon: Icons.check_circle_rounded,
              color: tt.primary,
              expand: true,
              onPressed: state.isCompleting ? null : _complete,
            ),
          ),
          SizedBox(height: compactBar ? 6 : 12),
        ],

        // Thanh điều khiển
        KidReaderBottomBar(
          compact: compactBar,
          canGoPrev: _onPractice || currentPage > 0,
          canGoNext:
              !_onPractice && (currentPage < totalPages - 1 || hasPractice),
          isAudioPlaying: _isAudioPlaying,
          isAudioAvailable: !_onPractice && audioAvailable,
          isRecording: aloud.recording,
          isSending: aloud.sending,
          onPrev: () => _goTo(_onPractice ? totalPages - 1 : currentPage - 1),
          onNext: () => _goTo(currentPage + 1),
          onToggleAudio: () => _onToggleAudio(currentPage, content),
          onMicTap: () {
            if (_onPractice) {
              togglePractice();
              return;
            }
            final scene = (currentPage >= 0 && currentPage < scenes.length)
                ? scenes[currentPage]
                : null;
            final target = scene == null ? null : _aloudTarget(scene);
            if (target == null) {
              _toast('Trang này chưa có chữ để đọc', type: TtToastType.info);
              return;
            }
            ref
                .read(kidReadAloudControllerProvider(widget.storyId).notifier)
                .toggle(
                  target.segmentId,
                  onStart: () {
                    _audio.stop();
                    setState(() => _activeSegmentId = null);
                  },
                );
          },
        ),
      ],
    ];

    if (!caption) {
      return Column(
        children: [
          header,
          Expanded(child: pageView),
          ...bottomWidgets,
        ],
      );
    }

    // "Cả trang": tranh phủ kín, hai thanh nổi trên tranh, chạm tranh thì hiện lại thanh.
    final fade = noMotion ? Duration.zero : const Duration(milliseconds: 300);
    Widget floating(Key key, Widget child) => AnimatedOpacity(
      key: key,
      duration: fade,
      opacity: chromeShown ? 1 : 0,
      child: IgnorePointer(
        ignoring: !chromeShown,
        child: Listener(onPointerDown: (_) => _showChrome(), child: child),
      ),
    );
    Widget translucent(Widget child, BorderRadius radius) => ClipRRect(
      borderRadius: radius,
      child: ColoredBox(
        color: tt.surface.withValues(alpha: 0.85),
        child: child,
      ),
    );
    // Thanh lật trang giữ nguyên như bố cục thường (nền đặc, cùng kích thước); chỉ phần nút
    // "Em đọc xong rồi" phía trên nó mới làm nền mờ.
    final bar = bottomWidgets.isEmpty ? null : bottomWidgets.last;
    final aboveBar = bottomWidgets.length > 1
        ? bottomWidgets.sublist(0, bottomWidgets.length - 1)
        : const <Widget>[];
    return Stack(
      children: [
        Positioned.fill(
          child: GestureDetector(
            behavior: HitTestBehavior.translucent,
            onTap: _toggleChrome,
            child: pageView,
          ),
        ),
        Positioned(
          top: 0,
          left: 0,
          right: 0,
          child: floating(
            const ValueKey('captionTopBar'),
            translucent(
              header,
              const BorderRadius.vertical(bottom: Radius.circular(20)),
            ),
          ),
        ),
        Positioned(
          bottom: 0,
          left: 0,
          right: 0,
          child: floating(
            const ValueKey('captionBottomBar'),
            Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                if (aboveBar.isNotEmpty)
                  translucent(
                    Column(
                      mainAxisSize: MainAxisSize.min,
                      crossAxisAlignment: CrossAxisAlignment.stretch,
                      children: aboveBar,
                    ),
                    const BorderRadius.vertical(top: Radius.circular(20)),
                  ),
                ?bar,
              ],
            ),
          ),
        ),
      ],
    );
  }
}

// Khoảng cao thanh đáy màn đọc, để toast không đè lên.
const double _kToastBottomOffset = 96;

// Chiều cao ước lượng thanh điều khiển đáy và nút "Em đọc xong rồi", để phụ đề không bị che.
const double _kBottomBarHeight = 96;
const double _kDoneButtonHeight = 72;

// Biến thể gọn: thanh 6+56+6 và nút "Em đọc xong rồi" 6+~50+6.
const double _kCompactBottomBarHeight = 70;
const double _kCompactDoneButtonHeight = 62;
