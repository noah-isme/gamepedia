import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:gamepedia/app/theme/app_theme.dart';
import 'package:gamepedia/core/models/game_model.dart';
import 'package:gamepedia/features/library/presentation/library_provider.dart';
import 'package:gap/gap.dart';
import 'package:go_router/go_router.dart';

class DetailActionBar extends ConsumerWidget {
  final GameModel game;

  const DetailActionBar({super.key, required this.game});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return Container(
      padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 12.h),
      decoration: BoxDecoration(
        color: AppTheme.cardSurface.withAlpha(240),
        border: const Border(top: BorderSide(color: Colors.white10)),
      ),
      child: SafeArea(
        top: false,
        child: Row(
          children: [
            Expanded(
              child: ElevatedButton.icon(
                onPressed: () {
                  ref.read(libraryRepositoryProvider).addGame(game);
                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(
                      content: Text('${game.title} added to library!'),
                      backgroundColor: AppTheme.neonPurple,
                      duration: const Duration(seconds: 1),
                    ),
                  );
                  context.pushNamed('library');
                },
                icon: const Icon(Icons.add_circle_outline),
                label: const Text('Add to Library'),
                style: ElevatedButton.styleFrom(
                  backgroundColor: AppTheme.cardSurface,
                  foregroundColor: Colors.white,
                  padding: EdgeInsets.symmetric(vertical: 16.h),
                  side: const BorderSide(color: Colors.white24),
                ),
              ),
            ),
            Gap(12.w),
            Expanded(
              child: ElevatedButton.icon(
                onPressed: () {},
                icon: const Icon(Icons.play_arrow, color: Colors.black),
                label: const Text(
                  'Play Now',
                  style: TextStyle(color: Colors.black, fontWeight: FontWeight.bold),
                ),
                style: ElevatedButton.styleFrom(
                  backgroundColor: AppTheme.neonCyan,
                  padding: EdgeInsets.symmetric(vertical: 16.h),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
