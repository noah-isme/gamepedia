import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import 'package:gamepedia/app/theme/app_theme.dart';
import 'package:gamepedia/core/data/library_game.dart';
import 'package:gamepedia/features/library/presentation/library_provider.dart';
import 'package:gamepedia/features/library/presentation/widgets/library_game_card.dart';
import 'package:gap/gap.dart';

class LibraryPage extends ConsumerWidget {
  const LibraryPage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final libraryAsync = ref.watch(libraryGamesProvider);

    return DefaultTabController(
      length: 3,
      child: Scaffold(
        backgroundColor: AppTheme.backgroundBlack,
        appBar: AppBar(
          title: const Text('My Library'),
          backgroundColor: AppTheme.backgroundBlack,
          bottom: TabBar(
            indicatorColor: AppTheme.neonPurple,
            labelColor: AppTheme.neonPurple,
            unselectedLabelColor: Colors.white54,
            tabs: const [
              Tab(text: 'All Games'),
              Tab(text: 'Playing'),
              Tab(text: 'Favorites'),
            ],
          ),
        ),
        body: libraryAsync.when(
          data: (games) {
            if (games.isEmpty) {
              return Center(
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Icon(Icons.collections_bookmark_outlined, size: 64.sp, color: Colors.white24),
                    Gap(16.h),
                    Text(
                      'Your library is empty',
                      style: TextStyle(color: Colors.white54, fontSize: 16.sp),
                    ),
                    TextButton(
                      onPressed: () => context.goNamed('explorer'),
                      child: const Text('Discover Games'),
                    ),
                  ],
                ),
              );
            }

            return TabBarView(
              children: [
                _buildGameList(context, games),
                _buildGameList(context, games.where((g) => g.status == GameStatus.playing).toList()),
                _buildGameList(context, games.where((g) => g.isFavorite).toList()),
              ],
            );
          },
          loading: () => const Center(child: CircularProgressIndicator()),
          error: (err, stack) => Center(child: Text('Error: $err')),
        ),
      ),
    );
  }

  Widget _buildGameList(BuildContext context, List<LibraryGame> games) {
    if (games.isEmpty) {
      return Center(child: Text('No games here yet', style: TextStyle(color: Colors.white54)));
    }
    return ListView.builder(
      padding: EdgeInsets.all(16.w),
      itemCount: games.length,
      itemBuilder: (context, index) {
        final game = games[index];
        return LibraryGameCard(
          game: game,
          onTap: () => context.pushNamed('gameDetail', pathParameters: {'id': game.gameId}),
        );
      },
    );
  }
}
