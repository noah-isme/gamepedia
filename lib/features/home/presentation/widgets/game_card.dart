import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import 'package:gamepedia/app/theme/app_theme.dart';
import 'package:gamepedia/core/models/game_model.dart';
import 'package:gap/gap.dart';

class GameCard extends StatelessWidget {
  final GameModel game;
  final VoidCallback? onTap;

  const GameCard({super.key, required this.game, this.onTap});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap ?? () => context.pushNamed('gameDetail', pathParameters: {'id': game.id}),
      child: Container(
        width: 140.w,
        margin: EdgeInsets.only(right: 12.w),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Cover Image
            ClipRRect(
              borderRadius: BorderRadius.circular(12),
              child: Image.network(
                game.coverUrl,
                height: 180.h,
                width: 140.w,
                fit: BoxFit.cover,
                errorBuilder: (_, __, ___) => Container(
                  height: 180.h,
                  width: 140.w,
                  color: Colors.grey[800],
                  child: const Icon(Icons.broken_image, color: Colors.white54),
                ),
              ),
            ),
            Gap(8.h),
            // Title
            Text(
              game.title,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: Theme.of(context).textTheme.titleMedium?.copyWith(
                    fontWeight: FontWeight.bold,
                    fontSize: 14.sp,
                  ),
            ),
            Gap(4.h),
            // Genre & Rating
            Row(
              children: [
                Icon(Icons.star, color: AppTheme.neonLime, size: 14.sp),
                Gap(4.w),
                Text(
                  game.rating.toString(),
                  style: Theme.of(context).textTheme.bodySmall?.copyWith(
                        color: Colors.white70,
                        fontSize: 12.sp,
                      ),
                ),
                Gap(8.w),
                Expanded(
                  child: Text(
                    game.genres.firstOrNull ?? '',
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: Theme.of(context).textTheme.bodySmall?.copyWith(
                          color: Colors.white54,
                          fontSize: 12.sp,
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
}
