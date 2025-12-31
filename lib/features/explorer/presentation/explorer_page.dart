import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:gamepedia/app/theme/app_theme.dart';
import 'package:gamepedia/features/explorer/presentation/explorer_provider.dart';
import 'package:gamepedia/features/explorer/presentation/widgets/explorer_game_card.dart';
import 'package:gamepedia/features/explorer/presentation/widgets/explorer_search_bar.dart';
import 'package:gamepedia/features/explorer/presentation/widgets/filter_bottom_sheet.dart';
import 'package:gamepedia/features/explorer/presentation/widgets/filter_chips_row.dart';
import 'package:gap/gap.dart';

class ExplorerPage extends ConsumerWidget {
  const ExplorerPage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final resultsAsync = ref.watch(explorerResultsProvider);

    return Scaffold(
      backgroundColor: AppTheme.backgroundBlack,
      body: SafeArea(
        child: Column(
          children: [
            Gap(16.h),
            // Header Search
            Padding(
              padding: EdgeInsets.symmetric(horizontal: 16.w),
              child: ExplorerSearchBar(
                onChanged: (query) {
                  ref.read(explorerFilterProvider.notifier).update(
                    (state) => state.copyWith(query: query),
                  );
                },
                onFilterTap: () {
                  showModalBottomSheet(
                    context: context,
                    isScrollControlled: true,
                    builder: (context) => const FilterBottomSheet(),
                  );
                },
              ),
            ),
            Gap(16.h),
            // Quick Filter Chips
            const FilterChipsRow(),
            Gap(8.h),
            
            // Results List
            Expanded(
              child: resultsAsync.when(
                data: (games) {
                  if (games.isEmpty) {
                    return Center(
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Icon(Icons.search_off, size: 64.sp, color: Colors.grey),
                          Gap(16.h),
                          Text(
                            'No games found',
                            style: TextStyle(fontSize: 16.sp, color: Colors.grey),
                          ),
                        ],
                      ),
                    );
                  }
                  return ListView.builder(
                    padding: EdgeInsets.all(16.w),
                    itemCount: games.length,
                    itemBuilder: (context, index) {
                      return ExplorerGameCard(game: games[index]);
                    },
                  );
                },
                loading: () => const Center(child: CircularProgressIndicator()),
                error: (err, stack) => Center(child: Text('Error: $err')),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
