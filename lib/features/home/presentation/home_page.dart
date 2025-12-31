import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import 'package:gamepedia/app/theme/app_theme.dart';
import 'package:gamepedia/features/home/presentation/home_provider.dart';
import 'package:gamepedia/features/home/presentation/widgets/featured_game_card.dart';
import 'package:gamepedia/features/home/presentation/widgets/game_list_section.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:gap/gap.dart';

class HomePage extends ConsumerWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final featuredAsync = ref.watch(featuredGamesProvider);
    final trendingAsync = ref.watch(trendingGamesProvider);
    final recommendedAsync = ref.watch(recommendedGamesProvider);

    return Scaffold(
      extendBodyBehindAppBar: true,
      appBar: AppBar(
        title: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(Icons.gamepad, color: AppTheme.neonPurple, size: 24.sp),
            Gap(8.w),
            Text(
              'GAMEPEDIA',
              style: TextStyle(
                fontFamily: 'Orbitron', // Placeholder if font not loaded, but GoogleFonts handles it
                fontWeight: FontWeight.w900,
                letterSpacing: 1.5,
                fontSize: 20.sp,
              ),
            ),
          ],
        ),
        backgroundColor: Colors.transparent,
        actions: [
          IconButton(
            icon: const Icon(Icons.search),
            onPressed: () => context.goNamed('explorer'),
          ),
          IconButton(
            icon: const Icon(Icons.notifications_none),
            onPressed: () => context.pushNamed('library'), // Use notification for Library for now as shortcut
          ),
          IconButton(
            icon: const Icon(Icons.terminal, color: AppTheme.neonGreen),
            onPressed: () => context.goNamed('nostalgia'),
          ),
        ],
      ),
      body: SingleChildScrollView(
        child: Column(
          children: [
            Gap(100.h), // Space for transparent AppBar

              // Featured Section
            featuredAsync.when(
              data: (games) {
                if (games.isEmpty) return const SizedBox.shrink();
                return FeaturedGameCard(game: games.first)
                    .animate()
                    .fade(duration: 600.ms)
                    .scale(delay: 200.ms);
              },
              loading: () => Container(
                height: 220.h,
                margin: EdgeInsets.symmetric(horizontal: 16.w),
                decoration: BoxDecoration(
                  color: Colors.white10,
                  borderRadius: BorderRadius.circular(20),
                ),
                child: const Center(child: CircularProgressIndicator()),
              ),
              error: (_, __) => const SizedBox.shrink(),
            ),

            Gap(24.h),

            // Trending Section
            trendingAsync.when(
              data: (games) => GameListSection(title: '🔥 Trending This Week', games: games)
                  .animate()
                  .fadeIn(duration: 600.ms, delay: 400.ms)
                  .slideX(begin: 0.2, end: 0),
              loading: () => _buildLoadingList(),
              error: (_, __) => const SizedBox.shrink(),
            ),

            Gap(8.h),

            // Recommended Section
            recommendedAsync.when(
              data: (games) => GameListSection(title: '⭐ Recommended For You', games: games)
                  .animate()
                  .fadeIn(duration: 600.ms, delay: 600.ms)
                  .slideX(begin: 0.2, end: 0),
              loading: () => _buildLoadingList(),
              error: (_, __) => const SizedBox.shrink(),
            ),

            Gap(40.h),
          ],
        ),
      ),
    );
  }

  Widget _buildLoadingList() {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 16.w),
      child: SizedBox(
        height: 200.h,
        child: const Center(child: CircularProgressIndicator()),
      ),
    );
  }
}
