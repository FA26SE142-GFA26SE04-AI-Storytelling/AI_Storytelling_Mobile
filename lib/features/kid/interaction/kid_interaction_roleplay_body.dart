import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';

import '../../../core/theme/tt_colors.dart';
import '../../../core/widgets/kid_panel.dart';
import '../../../models/child_interaction_dto.dart';
import 'kid_mic_coach.dart';
import 'kid_stage.dart';
import 'kid_stage_widgets.dart';

/// RolePlay: nghe giọng mẫu (chữ sáng theo giọng), rồi nói theo. Tuổi 6 (có maxVoiceRetries): mic chấm mềm;
/// truyện cũ: nút "Em nói xong rồi".
class KidInteractionRolePlayBody extends StatelessWidget {
  const KidInteractionRolePlayBody({super.key, required this.stage});
  final KidStage stage;

  @override
  Widget build(BuildContext context) {
    final tt = context.tt;
    final it = stage.interaction;
    final name = it.characterName?.trim() ?? '';
    final sentence = it.modelSentence?.trim() ?? '';
    final model = it.modelAudioUrl ?? stage.urls['text'];
    void playModel() => stage.play([('text', model)]);
    final mic = it.maxVoiceRetries != null && stage.actions.readAloud != null;

    return Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
      KidPanel(
        borderColor: tt.gold,
        child: Column(mainAxisSize: MainAxisSize.min, children: [
          if (name.isNotEmpty) ...[
            Text(name, textAlign: TextAlign.center, style: KidStageText.card(tt).copyWith(color: tt.goldDeep)),
            const SizedBox(height: 8),
          ],
          if (sentence.isNotEmpty)
            KidKaraokeText(
              text: '“$sentence”',
              active: stage.playingKey == 'text',
              position: stage.position,
              timings: it.audioWordTimings['text'],
            ),
        ]),
      ).animate().fadeIn(duration: 300.ms).slideY(begin: 0.1, end: 0),
      const SizedBox(height: 16),
      if (mic && !stage.done)
        KidMicCoach(
          recorder: stage.recorder,
          text: sentence,
          maxRetries: it.maxVoiceRetries!,
          onSend: (path) => stage.actions.readAloud!(path),
          onPlayModel: model == null ? null : playModel,
          onStopAudio: stage.stop,
          onUnclear: () {
            stage.say('Mình nghe chưa rõ, mình đọc lại nhé.');
            stage.play([('unclear', stage.urls['unclear']), ('text', model)]);
          },
          onPraise: stage.praise,
          // Bỏ qua mic vẫn gửi câu trả lời rỗng: Backend tính đã thử, phụ huynh thấy con tham gia.
          onFinished: (_) async {
            final praise = stage.note;
            await stage.submit(const ListeningAttemptRequest());
            // Backend không có lời phản hồi thì giữ lời khen vừa nói.
            if (stage.note == null && praise != null) stage.say(praise, tone: KidNoteTone.ok);
          },
        )
      else if (!mic && !stage.done)
        Wrap(spacing: 12, runSpacing: 12, alignment: WrapAlignment.center, children: [
          if (model != null)
            KidBtn3D(label: 'Nghe mẫu', icon: Icons.volume_up_rounded, color: tt.sky, onPressed: stage.busy ? null : playModel),
          KidBtn3D(
            label: 'Em nói xong rồi', icon: Icons.check_rounded, color: tt.primary,
            onPressed: stage.busy ? null : () => stage.submit(const ListeningAttemptRequest()),
          ),
        ]),
    ]);
  }
}
