import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:gamepedia/app/theme/app_theme.dart';
import 'package:gamepedia/features/detail/presentation/detail_provider.dart';
import 'package:gamepedia/features/detail/presentation/widgets/detail_action_bar.dart';
import 'package:gamepedia/features/detail/presentation/widgets/detail_header.dart';
import 'package:gamepedia/features/detail/presentation/widgets/game_description.dart';
import 'package:gamepedia/features/detail/presentation/widgets/game_meta_info.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:gap/gap.dart';

class GameDetailPage extends ConsumerWidget {
  final String gameId;

  const GameDetailPage({super.key, required this.gameId});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final gameAsync = ref.watch(gameDetailProvider(gameId));

    return Scaffold(
      backgroundColor: AppTheme.backgroundBlack,
      body: gameAsync.when(
        data: (game) {
          if (game == null) {
            return const Center(child: Text('Game not found'));
          }
          return Stack(
            children: [
              CustomScrollView(
                slivers: [
                  DetailHeader(game: game),
                  SliverToBoxAdapter(
                    child: Padding(
                      padding: EdgeInsets.all(16.w),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            game.title,
                            style: Theme.of(context).textTheme.headlineMedium?.copyWith(
                                  fontWeight: FontWeight.bold,
                                  color: Colors.white,
                                ),
                          ),
                          Gap(24.h),
                          GameMetaInfo(game: game)
                              .animate()
                              .fadeIn(duration: 500.ms, delay: 200.ms)
                              .slideY(begin: 0.1, end: 0),
                          Gap(32.h),
                          GameDescription(description: game.description ?? 'No description available.')
                              .animate()
                              .fadeIn(duration: 500.ms, delay: 400.ms),
                          Gap(100.h), // Bottom padding
                        ],
                      ),
                    ),
                  ),
                ],
              ),
              Positioned(
                bottom: 0,
                left: 0,
                right: 0,
                child: DetailActionBar(game: game)
                    .animate()
                    .slideY(begin: 1, end: 0, curve: Curves.easeOut, duration: 400.ms, delay: 300.ms),
              ),
            ],
          );
        },
        loading: () => const Center(child: CircularProgressIndicator()),
        error: (err, stack) => Center(child: Text('Error: $err')),
      ),
    );
  }
}
