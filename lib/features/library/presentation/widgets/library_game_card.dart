import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:gamepedia/app/theme/app_theme.dart';
import 'package:gamepedia/core/data/library_game.dart';
import 'package:gap/gap.dart';

class LibraryGameCard extends StatelessWidget {
  final LibraryGame game;
  final VoidCallback? onTap;

  const LibraryGameCard({super.key, required this.game, this.onTap});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        margin: EdgeInsets.only(bottom: 16.h),
        decoration: BoxDecoration(
          color: AppTheme.cardSurface,
          borderRadius: BorderRadius.circular(16),
        ),
        child: Column(
          children: [
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                ClipRRect(
                  borderRadius: const BorderRadius.horizontal(left: Radius.circular(16)),
                  child: Image.network(
                    game.coverUrl,
                    width: 100.w,
                    height: 140.h,
                    fit: BoxFit.cover,
                  ),
                ),
                Expanded(
                  child: Padding(
                    padding: EdgeInsets.all(12.w),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Expanded(
                              child: Text(
                                game.title,
                                style: TextStyle(
                                  fontWeight: FontWeight.bold,
                                  fontSize: 16.sp,
                                  color: Colors.white,
                                ),
                                maxLines: 1,
                                overflow: TextOverflow.ellipsis,
                              ),
                            ),
                            if (game.isFavorite)
                              Icon(Icons.favorite, color: AppTheme.neonPurple, size: 20.sp),
                          ],
                        ),
                        Gap(8.h),
                        _buildStatusChip(game.status),
                        Gap(16.h),
                        if (game.status == GameStatus.playing) ...[
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Text(
                                'Progress',
                                style: TextStyle(color: Colors.white54, fontSize: 12.sp),
                              ),
                              Text(
                                '${(game.progress * 100).toInt()}%',
                                style: TextStyle(color: AppTheme.neonCyan, fontSize: 12.sp),
                              ),
                            ],
                          ),
                          Gap(4.h),
                          LinearProgressIndicator(
                            value: game.progress,
                            backgroundColor: Colors.white10,
                            valueColor: const AlwaysStoppedAnimation(AppTheme.neonCyan),
                            borderRadius: BorderRadius.circular(4),
                          ),
                        ],
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildStatusChip(GameStatus status) {
    Color color;
    String label;
    switch (status) {
      case GameStatus.playing:
        color = AppTheme.neonCyan;
        label = 'Playing';
        break;
      case GameStatus.completed:
        color = AppTheme.neonLime;
        label = 'Completed';
        break;
      case GameStatus.dropped:
        color = Colors.redAccent;
        label = 'Dropped';
        break;
      case GameStatus.backlog:
        color = Colors.grey;
        label = 'Backlog';
        break;
    }

    return Container(
      padding: EdgeInsets.symmetric(horizontal: 8.w, vertical: 4.h),
      decoration: BoxDecoration(
        color: color.withAlpha(40),
        borderRadius: BorderRadius.circular(8),
        border: Border.all(color: color.withAlpha(100)),
      ),
      child: Text(
        label,
        style: TextStyle(color: color, fontSize: 10.sp, fontWeight: FontWeight.bold),
      ),
    );
  }
}
