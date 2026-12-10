import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../core/network/api_exception.dart';
import '../../../core/theme/tt_colors.dart';
import '../../../core/widgets/tt_state_views.dart';
import 'kid_home_providers.dart';
import 'kid_roadmap_strip.dart';
import 'kid_stage_button.dart';
import '../time/kid_status_provider.dart';
import '../../../core/widgets/kid_panel.dart';
import '../../../core/widgets/tt_toast.dart';
import '../kid_back_button.dart';

/// Hành trình đọc của bé (route /kid/journey), mở từ nút "Hành trình" trên sảnh.
class KidJourneyScreen extends ConsumerWidget {
  const KidJourneyScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final tt = context.tt;
    final dataAsync = ref.watch(kidHomeDataProvider);

    return Scaffold(
      backgroundColor: tt.bg,
      body: SafeArea(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
              child: Align(
                alignment: Alignment.centerLeft,
                child: const KidBackButton(),
              ),
            ),
            Expanded(
              child: dataAsync.when(
                loading: () => const Center(child: CircularProgressIndicator()),
                error: (error, _) => Center(
                  child: TtErrorState(
                    title: 'Chưa mở được hành trình',
                    message: error is ApiException
                        ? error.message
                        : 'Có lỗi xảy ra. Vui lòng thử lại.',
                    onRetry: () => ref.invalidate(kidHomeDataProvider),
                  ),
                ),
                data: (data) {
                  final r = data.roadmap;
                  return SingleChildScrollView(
                    padding: const EdgeInsets.all(16),
                    child: Center(
                      child: ConstrainedBox(
                        constraints: const BoxConstraints(maxWidth: 720),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.stretch,
                          children: [
                            KidRoadmapStrip(
                              roadmap: r,
                              onRead: (id) => context.push('/kid/read/$id'),
                            ),
                            // Không còn truyện đang mở (đã xong hết / chưa có): mời bé chọn truyện khác thay vì để trống.
                            if (r.openStories.isEmpty) ...[
                              const SizedBox(height: 20),
                              KidBtn3D(
                                label: 'Chọn truyện khác',
                                icon: Icons.local_library_rounded,
                                color: tt.gold,
                                foregroundColor: kKidInkOnBright,
                                expand: true,
                                big: true,
                                onPressed: () => ref.read(kidStatusProvider).disabledFeatures.contains(kKidFeatureLibrary)
                                    ? showTtToast(context, kKidFeatureOffMessage)
                                    : context.push('/kid/library'),
                              ),
                            ],
                          ],
                        ),
                      ),
                    ),
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}
