import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:gamepedia/app/theme/app_theme.dart';
import 'package:gamepedia/core/models/game_model.dart';
import 'package:gap/gap.dart';

class GameMetaInfo extends StatelessWidget {
  final GameModel game;

  const GameMetaInfo({super.key, required this.game});

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
      children: [
        _buildInfoItem(
          context,
          icon: Icons.star,
          label: 'Rating',
          value: game.rating.toString(),
          color: AppTheme.neonLime,
        ),
        _buildInfoItem(
          context,
          icon: Icons.gamepad,
          label: 'Platform',
          value: game.platform.split(',').first.trim(),
          color: AppTheme.neonCyan,
        ),
        _buildInfoItem(
          context,
          icon: Icons.category,
          label: 'Genre',
          value: game.genres.firstOrNull ?? 'N/A',
          color: AppTheme.neonPurple,
        ),
      ],
    );
  }

  Widget _buildInfoItem(
    BuildContext context, {
    required IconData icon,
    required String label,
    required String value,
    required Color color,
  }) {
    return Column(
      children: [
        Container(
          padding: EdgeInsets.all(12.w),
          decoration: BoxDecoration(
            color: color.withAlpha(30),
            shape: BoxShape.circle,
          ),
          child: Icon(icon, color: color, size: 24.sp),
        ),
        Gap(8.h),
        Text(
          value,
          style: TextStyle(fontWeight: FontWeight.bold, fontSize: 14.sp),
        ),
        Text(
          label,
          style: TextStyle(color: Colors.white54, fontSize: 12.sp),
        ),
      ],
    );
  }
}
