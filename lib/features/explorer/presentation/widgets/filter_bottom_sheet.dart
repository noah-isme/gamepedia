import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:gamepedia/app/theme/app_theme.dart';
import 'package:gamepedia/features/explorer/presentation/explorer_provider.dart';
import 'package:gap/gap.dart';

class FilterBottomSheet extends ConsumerWidget {
  const FilterBottomSheet({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final filter = ref.watch(explorerFilterProvider);

    return Container(
      padding: EdgeInsets.all(24.w),
      decoration: const BoxDecoration(
        color: AppTheme.backgroundBlack,
        borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                'Filters',
                style: TextStyle(fontSize: 20.sp, fontWeight: FontWeight.bold),
              ),
              TextButton(
                onPressed: () {
                  ref.read(explorerFilterProvider.notifier).state = filter.copyWith(
                    selectedPlatforms: [],
                    isFree: null,
                  );
                  Navigator.pop(context);
                },
                child: const Text('Reset', style: TextStyle(color: Colors.red)),
              ),
            ],
          ),
          Gap(24.h),
          
          Text('Platform', style: TextStyle(fontSize: 16.sp, fontWeight: FontWeight.w600)),
          Gap(12.h),
          Wrap(
            spacing: 8.w,
            runSpacing: 8.h,
            children: ['PC', 'PS5', 'Xbox', 'Switch'].map((platform) {
              final isSelected = filter.selectedPlatforms.contains(platform);
              return ChoiceChip(
                label: Text(platform),
                selected: isSelected,
                onSelected: (selected) {
                  final current = filter.selectedPlatforms;
                  ref.read(explorerFilterProvider.notifier).update((state) => state.copyWith(
                    selectedPlatforms: selected 
                      ? [...current, platform]
                      : current.where((p) => p != platform).toList(),
                  ));
                },
                backgroundColor: AppTheme.cardSurface,
                selectedColor: AppTheme.neonCyan.withAlpha(50),
                labelStyle: TextStyle(
                  color: isSelected ? AppTheme.neonCyan : Colors.white70,
                ),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(8),
                   side: BorderSide(
                    color: isSelected ? AppTheme.neonCyan : Colors.transparent,
                  ),
                ),
                showCheckmark: false,
              );
            }).toList(),
          ),

          Gap(24.h),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text('Free Games Only', style: TextStyle(fontSize: 16.sp, fontWeight: FontWeight.w600)),
              Switch(
                value: filter.isFree ?? false,
                onChanged: (val) {
                  ref.read(explorerFilterProvider.notifier).update(
                    (state) => state.copyWith(isFree: val ? true : null)
                  );
                },
                activeTrackColor: AppTheme.neonLime,
              ),
            ],
          ),

          Gap(32.h),
          SizedBox(
            width: double.infinity,
            child: ElevatedButton(
              onPressed: () => Navigator.pop(context),
              style: ElevatedButton.styleFrom(
                backgroundColor: AppTheme.neonPurple,
                padding: EdgeInsets.symmetric(vertical: 16.h),
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
              ),
              child: const Text('Apply Filters', style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
            ),
          ),
        ],
      ),
    );
  }
}
