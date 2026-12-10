import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:ai_storytelling_mobile/core/theme/app_theme.dart';
import 'package:ai_storytelling_mobile/features/kid/interaction/kid_interaction_screen.dart';
import 'package:ai_storytelling_mobile/features/kid/interaction/kid_mic_coach.dart';
import 'package:ai_storytelling_mobile/features/kid/reader/kid_reader_audio.dart';
import 'package:ai_storytelling_mobile/models/child_interaction_dto.dart';
import 'package:ai_storytelling_mobile/models/child_read_aloud_dto.dart';

/// Player giả: ghi lại các lần phát / dừng.
class FakeAudio implements KidReaderAudio {
  FakeAudio({this.completeAll = true});
  /// true: phát xong ngay (để Đọc luân phiên tự sang lượt sau).
  final bool completeAll;
  final played = <String>[];
  int stops = 0;
  final _position = StreamController<Duration>.broadcast();

  @override
  Stream<bool> get playingStream => const Stream.empty();
  @override
  Stream<Duration> get positionStream => _position.stream;
  @override
  Duration? get duration => null;
  @override
  bool get isPlaying => false;
  @override
  Future<void> playUrls(List<String?> urls, {VoidCallback? onCompleted, ValueChanged<int>? onIndexChanged}) async {
    played.addAll(urls.whereType<String>());
    if (urls.isNotEmpty) onIndexChanged?.call(0);
    if (completeAll) onCompleted?.call();
  }

  @override
  Future<void> stop() async => stops++;
  @override
  void dispose() {}
}

/// Mic giả: luôn ghi được, trả file giả.
class FakeRecorder implements KidMicRecorder {
  int starts = 0;
  @override
  Future<String?> start() async {
    starts++;
    return null;
  }

  @override
  Future<String?> stop() async => 'fake.wav';
  @override
  Future<void> cancel() async {}
  @override
  void delete(String? path) {}
  @override
  void dispose() {}
}

/// Ghi lại mọi lệnh gọi Backend; kết quả trả lần lượt theo [results].
class FakeActions {
  FakeActions({this.results = const [], this.readResults = const [], this.voice = true});
  /// false: bố mẹ tắt đọc to → màn đọc truyền readAloud / freeAnswer = null.
  final bool voice;
  /// Lỗi ném ra ở lần chấm giọng kế tiếp (vd. ApiException 409).
  Object? readFail;
  final List<ListeningAttemptResult> results;
  final List<ReadAloudResult> readResults;
  final requests = <Map<String, dynamic>>[];
  final calls = <String>[];
  final reads = <String>[];
  final lineIds = <int?>[];
  Object? failWith;

  KidInteractionActions get actions => KidInteractionActions(
    attempt: (r) async {
      calls.add('attempt');
      requests.add(r.toJson());
      if (failWith != null) {
        final e = failWith!;
        failWith = null;
        throw e;
      }
      return results[(requests.length - 1).clamp(0, results.length - 1)];
    },
    steps: ({required sound, required trace}) async => calls.add('steps:$sound:$trace'),
    freeAnswer: voice ? (path) async => calls.add('free:$path') : null,
    readAloud: voice
        ? (path, {lineId}) async {
            reads.add(path);
            lineIds.add(lineId);
            if (readFail != null) {
              final e = readFail!;
              readFail = null;
              throw e;
            }
            return readResults[(reads.length - 1).clamp(0, readResults.length - 1)];
          }
        : null,
  );
}

ReadAloudResult readResult({int retry = 0}) => ReadAloudResult(
  sessionId: 1, totalCount: 2, goodCount: 2 - retry, retryCount: retry,
  words: [
    const ReadAloudWord(index: 0, text: 'Chào', status: 'good'),
    ReadAloudWord(index: 1, text: 'bạn', status: retry > 0 ? 'retry' : 'good'),
  ],
);

class Opened {
  KidInteractionResult? popped;
  bool closed = false;
}

Future<void> settle(WidgetTester tester) async {
  await tester.pump();
  for (var i = 0; i < 4; i++) {
    await tester.pump(const Duration(milliseconds: 200));
  }
}

/// Mở màn tương tác qua một route (để kiểm tra pop).
Future<Opened> openStage(
  WidgetTester tester,
  ReadingInteraction it, {
  required FakeActions fake,
  FakeAudio? audio,
  FakeRecorder? recorder,
  String? pictureUrl,
  Size size = const Size(390, 844),
}) async {
  tester.view.physicalSize = size;
  tester.view.devicePixelRatio = 1;
  addTearDown(tester.view.reset);
  final opened = Opened();
  // Dựng lại từ đầu (mở nhiều lần trong một test).
  await tester.pumpWidget(const SizedBox());
  await tester.pumpWidget(ProviderScope(
    child: MaterialApp(
      theme: AppTheme.light(),
      home: Builder(
        builder: (context) => Scaffold(
          body: Center(
            child: ElevatedButton(
              onPressed: () async {
                opened.popped = await Navigator.of(context).push<KidInteractionResult>(MaterialPageRoute(
                  builder: (_) => KidInteractionScreen(
                    interaction: it,
                    actions: fake.actions,
                    audio: audio ?? FakeAudio(),
                    recorder: recorder ?? FakeRecorder(),
                    pictureUrl: pictureUrl,
                  ),
                ));
                opened.closed = true;
              },
              child: const Text('Mở'),
            ),
          ),
        ),
      ),
    ),
  ));
  await tester.tap(find.text('Mở'));
  await settle(tester);
  return opened;
}

/// Nút X ở đầu sân khấu (thay nút "Để sau" cũ): bỏ qua câu và đọc tiếp.
Future<void> tapSkip(WidgetTester tester) async {
  await tester.tap(find.byTooltip('Để sau'));
  await settle(tester);
}

/// [first]: khi có hai nút cùng chữ (vd. "Bỏ qua" của mic và của dải cuối), chạm nút trong thân.
Future<void> tapText(WidgetTester tester, String text, {bool first = false}) async {
  final f = first ? find.text(text).first : find.text(text).last;
  await tester.ensureVisible(f);
  await tester.pump();
  await tester.tap(f);
  await settle(tester);
}

/// Mẫu tuổi 8–9 nội dung dài để kiểm tra tràn chữ / chụp ảnh (chỉ dùng trong test).
const kidAge89Samples = <String, ReadingInteraction>{
  'AlternateReading': ReadingInteraction(id: 20, type: 'AlternateReading', instruction: 'Em hãy chọn một bạn rồi cùng đọc lời của bạn ấy nhé!',
      characters: ['Thỏ Trắng', 'Gấu Nâu'], lines: [
        InteractionLine(id: 1, speaker: 'Thỏ Trắng', text: 'Gấu ơi, cậu có muốn đi hái nấm với tớ không?'),
        InteractionLine(id: 2, speaker: 'Gấu Nâu', text: 'Có chứ, nhưng mình phải về trước khi trời tối nhé.'),
        InteractionLine(id: 3, speaker: 'Thỏ Trắng', text: 'Đồng ý, mình đi thôi!'),
      ]),
  'InferenceQuestion': ReadingInteraction(id: 21, type: 'InferenceQuestion', prompt: 'Vì sao thỏ trốn sau gốc cây to?',
      passage: 'Thỏ run lẩy bẩy. Từ xa vọng lại tiếng sói hú. Thỏ vội nép mình sau gốc cây to.',
      options: [InteractionOption(id: 1, text: 'Vì thỏ sợ con sói đang đến gần'), InteractionOption(id: 2, text: 'Vì thỏ muốn chơi trốn tìm'),
        InteractionOption(id: 3, text: 'Vì thỏ buồn ngủ')]),
  'CauseEffect': ReadingInteraction(id: 22, type: 'CauseEffect', instruction: 'Em hãy kéo nối chuyện đã xảy ra với lí do của nó nhé!',
      effects: [InteractionCard(id: 11, text: 'Thỏ ở nhà cả ngày'), InteractionCard(id: 12, text: 'Gấu đi tìm mật ong'),
        InteractionCard(id: 13, text: 'Sóc mang ô khi ra ngoài')],
      causes: [InteractionCard(id: 21, text: 'Trời mưa rất to'), InteractionCard(id: 22, text: 'Gấu đói bụng'),
        InteractionCard(id: 23, text: 'Mẹ dặn trời sắp mưa')]),
  'SceneTitle': ReadingInteraction(id: 23, type: 'SceneTitle', prompt: 'Tên nào hợp nhất với cảnh vừa nghe?',
      options: [InteractionOption(id: 1, text: 'Chuyến phiêu lưu qua khu rừng'), InteractionOption(id: 2, text: 'Chiếc nón đỏ'),
        InteractionOption(id: 3, text: 'Cây nấm')]),
  'ThoughtBubble': ReadingInteraction(id: 24, type: 'ThoughtBubble', prompt: 'Lúc này thỏ đang nghĩ gì?',
      options: [InteractionOption(id: 1, text: 'Mình mong được về nhà với mẹ quá'), InteractionOption(id: 2, text: 'Mình thích ăn kem'),
        InteractionOption(id: 3, text: 'Trời đẹp ghê')]),
  'CharacterTrial': ReadingInteraction(id: 30, type: 'CharacterTrial', instruction: 'Em hãy nghe tình huống rồi chọn nhận định và lý do của mình nhé!',
      situation: 'Thỏ quyết định đi qua cầu một mình dù mẹ dặn phải chờ.', allowsFreeAnswer: true,
      verdicts: [InteractionVerdict(code: 'reasonable', label: 'Hợp lý'), InteractionVerdict(code: 'notYet', label: 'Chưa hợp lý'),
        InteractionVerdict(code: 'couldBeBetter', label: 'Có thể làm tốt hơn')],
      reasons: [InteractionOption(id: 1, text: 'Vì thỏ muốn tự lập'), InteractionOption(id: 2, text: 'Vì cầu có thể nguy hiểm')]),
  'FindWrongDetail': ReadingInteraction(id: 31, type: 'FindWrongDetail', instruction: 'Em hãy tìm câu có chi tiết lạ rồi chọn chi tiết trong truyện nhé!',
      retoldSentences: [InteractionRetoldSentence(index: 0, text: 'Sáng hôm ấy, thỏ đội chiếc nón xanh đi chợ.'),
        InteractionRetoldSentence(index: 1, text: 'Thỏ mua ba củ cà rốt thật to.'), InteractionRetoldSentence(index: 2, text: 'Trên đường về, thỏ gặp bạn gấu.')],
      options: [InteractionOption(id: 1, text: 'nón đỏ'), InteractionOption(id: 2, text: 'nón vàng'), InteractionOption(id: 3, text: 'nón tím')]),
  'RelationshipMap': ReadingInteraction(id: 32, type: 'RelationshipMap', instruction: 'Em hãy đặt thẻ quan hệ vào các đường nối giữa nhân vật nhé!',
      nodes: [InteractionActionItem(id: 1, name: 'Thỏ Trắng'), InteractionActionItem(id: 2, name: 'Gấu Nâu'),
        InteractionActionItem(id: 3, name: 'Sói Xám'), InteractionActionItem(id: 4, name: 'Bác Cú Mèo')],
      edges: [InteractionMapEdge(index: 0, fromNodeId: 1, toNodeId: 2), InteractionMapEdge(index: 1, fromNodeId: 3, toNodeId: 1),
        InteractionMapEdge(index: 2, fromNodeId: 4, toNodeId: 1)],
      cards: [InteractionOption(id: 51, text: 'giúp đỡ'), InteractionOption(id: 52, text: 'cản trở'), InteractionOption(id: 53, text: 'bảo vệ'),
        InteractionOption(id: 54, text: 'tin tưởng'), InteractionOption(id: 55, text: 'hiểu lầm')]),
  'StoryEditor': ReadingInteraction(id: 33, type: 'StoryEditor', instruction: 'Em hãy chạm để bỏ những câu chưa cần, giữ lại ba câu quan trọng nhất nhé!',
      keepLimit: 3, editSentences: [InteractionOption(id: 1, text: 'Thỏ dậy sớm đi chợ.'), InteractionOption(id: 2, text: 'Trời hôm ấy rất đẹp và có nhiều mây trắng.'),
        InteractionOption(id: 3, text: 'Thỏ mua cà rốt cho mẹ.'), InteractionOption(id: 4, text: 'Một chú chim hót trên cành.'),
        InteractionOption(id: 5, text: 'Thỏ vội về nhà nấu canh.')]),
  'WhatIf': ReadingInteraction(id: 34, type: 'WhatIf', question: 'Nếu thỏ không nghe lời mẹ thì chuyện gì sẽ xảy ra?', allowsFreeAnswer: true,
      outcomes: [InteractionOption(id: 1, text: 'Thỏ có thể bị lạc trong rừng'), InteractionOption(id: 2, text: 'Thỏ về nhà sớm hơn'),
        InteractionOption(id: 3, text: 'Thỏ gặp lại bạn gấu')]),
};

/// Mẫu tuổi 6–7 (chỉ dùng trong test).
final kidAge67Samples = <String, ReadingInteraction>{
  'Checkpoint': ReadingInteraction(id: 1, type: 'Checkpoint', kind: 'Literal',
      prompt: 'Ai đang khóc thật to ở bên bờ sông vào buổi chiều hôm ấy?',
      options: [InteractionOption(id: 1, text: 'Bạn Thỏ con có đôi tai rất dài', imageUrl: 'x'),
        InteractionOption(id: 2, text: 'Gấu', imageUrl: 'y'), InteractionOption(id: 3, text: 'Mèo', imageUrl: 'z')]),
  'CharacterLetter': ReadingInteraction(id: 4, type: 'CharacterLetter', nameUnits: ['Ng', 'ư', null, 'a', ' ', 'v', 'ằ', 'n', 'g'],
      letterOptions: [InteractionLetterOption(id: 1, text: 'nh'), InteractionLetterOption(id: 2, text: 'ng'), InteractionLetterOption(id: 3, text: 'th')]),
  'WhoSaidIt': ReadingInteraction(id: 5, type: 'WhoSaidIt', speakerLine: 'Tớ đói bụng quá, ai cho tớ một củ cà rốt thật to không?',
      speakers: [InteractionSpeaker(id: 1, name: 'Thỏ Trắng'), InteractionSpeaker(id: 2, name: 'Gấu Nâu'), InteractionSpeaker(id: 3, name: 'Sóc Nhỏ')]),
  'TrueFalse': ReadingInteraction(id: 7, type: 'TrueFalse', statements: [InteractionCard(id: 1, text: 'Thỏ đội chiếc nón màu xanh lá cây khi đi chợ')]),
  'FollowAction': ReadingInteraction(id: 8, type: 'FollowAction', prompt: 'Bé giúp thỏ nhé: cất nón vào giỏ',
      actionItems: [InteractionActionItem(id: 1, name: 'Cái nón đỏ'), InteractionActionItem(id: 2, name: 'Củ cà rốt'), InteractionActionItem(id: 3, name: 'Bông hoa')],
      actionTarget: InteractionActionItem(id: 9, name: 'Cái giỏ mây')),
  'EventOrdering': ReadingInteraction(id: 9, type: 'EventOrdering', options: [
    InteractionOption(id: 1, text: 'Thỏ ra khỏi nhà đi tìm bạn', imageUrl: 'a'),
    InteractionOption(id: 2, text: 'Thỏ gặp Gấu ở bìa rừng', imageUrl: 'b'),
    InteractionOption(id: 3, text: 'Hai bạn cùng về nhà ăn bánh', imageUrl: 'c')]),
  'SentenceBuilder': ReadingInteraction(id: 10, type: 'SentenceBuilder', wordCards: [
    InteractionCard(id: 1, text: 'con thỏ'), InteractionCard(id: 2, text: 'chạy nhanh'),
    InteractionCard(id: 3, text: 'về nhà'), InteractionCard(id: 4, text: 'buổi chiều')]),
  'PictureSearch': ReadingInteraction(id: 6, type: 'PictureSearch', prompt: 'Tìm cái nón đỏ', searchTarget: 'cái nón đỏ'),
  'RolePlay': ReadingInteraction(id: 3, type: 'RolePlay', maxVoiceRetries: 2, characterName: 'Thỏ',
      modelSentence: 'Chào các bạn, hôm nay tớ đi chơi nhé!'),
};

/// Mẫu tuổi 10, nội dung dài (chỉ dùng trong test).
const _kidLong = 'Một câu rất dài để kiểm tra chữ xuống dòng gọn gàng trong thẻ và ô thả của bé';
/// [text]: nội dung của mọi thẻ (dài để thử tràn chữ, ngắn để đo bố cục thực tế).
Map<String, ReadingInteraction> kidAge10SamplesWith(String text) => {
  'LogicPuzzle': ReadingInteraction(id: 40, type: 'LogicPuzzle', prompt: text, facts: [
    for (var i = 1; i <= 4; i++) InteractionFact(id: i, text: '$i. $text', audioUrl: 'f.mp3'),
  ], options: [for (var i = 11; i <= 14; i++) InteractionOption(id: i, text: text)]),
  'CompareTable': ReadingInteraction(id: 41, type: 'CompareTable', prompt: text,
      subjects: const [InteractionActionItem(id: 1, name: 'Thỏ Trắng Nhỏ Xinh'), InteractionActionItem(id: 2, name: 'Gấu Nâu Khổng Lồ')],
      compareCards: [for (var i = 21; i <= 28; i++) InteractionOption(id: i, text: text, audioUrl: 'c.mp3')]),
  'ProblemPlan': ReadingInteraction(id: 42, type: 'ProblemPlan', instruction: text, prompt: text, planSlots: 4, allowedPlanLengths: const [3, 4],
      planCards: [for (var i = 31; i <= 36; i++) InteractionOption(id: i, text: text)]),
  'ConsequenceChain': ReadingInteraction(id: 43, type: 'ConsequenceChain', prompt: text, chainStart: text, slotCount: 3,
      chainCards: [for (var i = 41; i <= 45; i++) InteractionOption(id: i, text: text)]),
  'ParallelTracks': ReadingInteraction(id: 44, type: 'ParallelTracks', prompt: text, meetingSlot: 'meet',
      subjects: const [InteractionActionItem(id: 1, name: 'Thỏ Trắng Nhỏ Xinh'), InteractionActionItem(id: 2, name: 'Gấu Nâu Khổng Lồ')],
      tracks: [
        for (final r in [1, 2])
          InteractionTrack(row: r, subjectOptionId: r, events: [
            InteractionTrackEvent(position: 1, text: text, audioUrl: 'e.mp3'),
            InteractionTrackEvent(position: 2, slotKey: 'track:$r:2'),
            InteractionTrackEvent(position: 3, text: text),
            InteractionTrackEvent(position: 4, slotKey: 'track:$r:4'),
          ]),
      ],
      cards: [for (var i = 51; i <= 55; i++) InteractionOption(id: i, text: text)]),
};

/// Nạp font thật của app (Baloo2, Nunito) để đo bố cục giống máy thật; mặc định test dùng Ahem (chữ rộng hơn nhiều).
Future<void> loadKidFonts() async {
  for (final (family, files) in const [
    ('Baloo2', ['Baloo2-SemiBold', 'Baloo2-Bold', 'Baloo2-ExtraBold']),
    ('Nunito', ['Nunito-Regular', 'Nunito-SemiBold', 'Nunito-Bold', 'Nunito-ExtraBold']),
  ]) {
    final loader = FontLoader(family);
    for (final f in files) {
      loader.addFont(rootBundle.load('assets/fonts/$f.ttf'));
    }
    await loader.load();
  }
}

final kidAge10Samples = kidAge10SamplesWith(_kidLong);
