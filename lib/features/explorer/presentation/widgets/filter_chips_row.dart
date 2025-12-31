import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:gamepedia/app/theme/app_theme.dart';
import 'package:gamepedia/core/models/game_filter.dart';
import 'package:gamepedia/features/explorer/presentation/explorer_provider.dart'; // Keep gap? Wait, gap is used?

class FilterChipsRow extends ConsumerWidget {
  const FilterChipsRow({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final filter = ref.watch(explorerFilterProvider);

    final genres = ['RPG', 'FPS', 'Indie', 'Strategy'];

    return SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      padding: EdgeInsets.symmetric(horizontal: 16.w),
      child: Row(
        children: [
          // Clear All Button (only if active)
          if (ref.watch(isFilterActiveProvider))
            Padding(
              padding: EdgeInsets.only(right: 8.w),
              child: GestureDetector(
                onTap: () => ref.read(explorerFilterProvider.notifier).state = const GameFilter(),
                child: CircleAvatar(
                  radius: 16,
                  backgroundColor: Colors.red.withAlpha(50),
                  child: const Icon(Icons.close, size: 16, color: Colors.red),
                ),
              ),
            ),

          ...genres.map((genre) {
            final isSelected = filter.selectedGenres.contains(genre);
            return Padding(
              padding: EdgeInsets.only(right: 8.w),
              child: FilterChip(
                label: Text(genre),
                selected: isSelected,
                onSelected: (selected) {
                  final current = filter.selectedGenres;
                  ref.read(explorerFilterProvider.notifier).update((state) => state.copyWith(
                    selectedGenres: selected 
                      ? [...current, genre]
                      : current.where((g) => g != genre).toList(),
                  ));
                },
                backgroundColor: AppTheme.cardSurface,
                selectedColor: AppTheme.neonPurple.withAlpha(50),
                checkmarkColor: AppTheme.neonPurple,
                labelStyle: TextStyle(
                  color: isSelected ? AppTheme.neonPurple : Colors.white70,
                  fontSize: 12.sp,
                ),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(20),
                  side: BorderSide(
                    color: isSelected ? AppTheme.neonPurple : Colors.transparent,
                  ),
                ),
                showCheckmark: false,
              ),
            );
          }),
        ],
      ),
    );
  }
}
