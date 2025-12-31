import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:gamepedia/core/models/game_model.dart';
import 'package:gamepedia/features/home/presentation/home_provider.dart';
import 'package:gamepedia/features/nostalgia/presentation/widgets/retro_terminal_text.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:gap/gap.dart';
import 'package:go_router/go_router.dart';

class NostalgiaPage extends ConsumerWidget {
  const NostalgiaPage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    // repository.getAllGames() returns Future<List<GameModel>>
    final allGamesFuture = ref.watch(homeRepositoryProvider).getAllGames();

    return Scaffold(
      backgroundColor: Colors.black,
      body: Stack(
        children: [
          // Content
          Padding(
            padding: EdgeInsets.all(24.w),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Gap(40.h),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    RetroTerminalText(
                      text: 'GAMEPEDIA_OS v1.0',
                      style: TextStyle(
                        fontFamily: 'Courier',
                        color: Colors.greenAccent,
                        fontSize: 24.sp,
                        fontWeight: FontWeight.bold,
                      ),
                    ).animate().fadeIn(duration: 800.ms).shimmer(duration: 2.seconds),
                    IconButton(
                      icon: const Icon(Icons.power_settings_new, color: Colors.greenAccent),
                      onPressed: () => context.goNamed('home'),
                    ),
                  ],
                ),
                Container(height: 2.h, color: Colors.greenAccent)
                    .animate()
                    .scaleX(alignment: Alignment.centerLeft, duration: 1.seconds),
                Gap(20.h),
                const RetroTerminalText(
                  text: '> INITIALIZING LIBRARY DATABASE...\n> LOADING TITLES...',
                  speed: Duration(milliseconds: 30),
                ),
                Gap(20.h),
                Expanded(
                  child: FutureBuilder<List<GameModel>>(
                    future: allGamesFuture,
                    builder: (context, snapshot) {
                      if (!snapshot.hasData) {
                         return const Center(child: Text('> ACCESSING...', style: TextStyle(color: Colors.green))); 
                      }
                      final games = snapshot.data!;
                      return ListView.builder(
                        itemCount: games.length,
                        itemBuilder: (context, index) {
                          final game = games[index];
                          return Padding(
                            padding: EdgeInsets.only(bottom: 12.h),
                            child: GestureDetector(
                              onTap: () => context.pushNamed('gameDetail', pathParameters: {'id': game.id}),
                              child: Row(
                                children: [
                                  Text(
                                    '[${index.toString().padLeft(2, '0')}]',
                                    style: TextStyle(color: Colors.greenAccent, fontFamily: 'Courier', fontSize: 16.sp),
                                  ),
                                  Gap(12.w),
                                  Expanded(
                                    child: Text(
                                      game.title.toUpperCase(),
                                      style: TextStyle(color: Colors.green, fontFamily: 'Courier', fontSize: 16.sp),
                                    ),
                                  ),
                                  Text(
                                    game.rating.toString(),
                                    style: TextStyle(color: Colors.greenAccent, fontFamily: 'Courier', fontSize: 16.sp),
                                  ),
                                ],
                              ),
                            ),
                          );
                        },
                      );
                    },
                  ),
                ),
              ],
            ),
          ),

          // CRT Scanline Overlay
          IgnorePointer(
            child: Container(
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment.topCenter,
                  end: Alignment.bottomCenter,
                  colors: [
                    Colors.transparent,
                    Colors.black.withValues(alpha: 0.1),
                    Colors.transparent,
                  ],
                  stops: const [0.0, 0.5, 1.0],
                ),
              ),
            ),
          ),
          IgnorePointer(
            child: CustomPaint(
              painter: ScanlinePainter(),
              child: Container(),
            ),
          ),
        ],
      ),
    );
  }
}

class ScanlinePainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = Colors.black.withValues(alpha: 0.2)
      ..strokeWidth = 1.0;

    for (double i = 0; i < size.height; i += 4) {
      canvas.drawLine(Offset(0, i), Offset(size.width, i), paint);
    }
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}
