import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:gamepedia/features/home/presentation/home_page.dart';
import 'package:gamepedia/features/explorer/presentation/explorer_page.dart';
import 'package:gamepedia/features/detail/presentation/game_detail_page.dart';
import 'package:gamepedia/features/library/presentation/library_page.dart';
import 'package:gamepedia/features/nostalgia/presentation/nostalgia_page.dart';

// ...

final routerProvider = Provider<GoRouter>((ref) {
  return GoRouter(
    initialLocation: '/',
    debugLogDiagnostics: true,
    routes: [
      GoRoute(
        path: '/',
        name: 'home',
        builder: (context, state) => const HomePage(),
        routes: [
         GoRoute(
            path: 'explorer',
            name: 'explorer',
            builder: (context, state) => const ExplorerPage(),
          ),
          GoRoute(
            path: 'game/:id',
            name: 'gameDetail',
            builder: (context, state) {
              final id = state.pathParameters['id']!;
              return GameDetailPage(gameId: id);
            },
          ),
          GoRoute(
            path: 'library',
            name: 'library',
            builder: (context, state) => const LibraryPage(),
          ),
          GoRoute(
            path: 'nostalgia',
            name: 'nostalgia',
            builder: (context, state) => const NostalgiaPage(),
          ),
        ],
      ),
    ],
  );
});
