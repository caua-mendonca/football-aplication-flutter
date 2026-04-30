import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'config/firebase_config.dart';
import 'config/theme.dart';
import 'features/auth/presentation/pages/splash_page.dart';
import 'features/auth/presentation/pages/login_page.dart';
import 'features/auth/presentation/pages/register_page.dart';
import 'features/movies/presentation/pages/home_page.dart';
import 'features/movies/presentation/pages/movie_detail_page.dart';
import 'features/movies/presentation/pages/favorites_page.dart';
import 'features/movies/domain/entities/movie.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await initializeFirebase();
  runApp(const ProviderScope(child: FootballMoviesApp()));
}

class FootballMoviesApp extends StatelessWidget {
  const FootballMoviesApp({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return MaterialApp.router(
      title: 'Football Movies',
      theme: AppTheme.lightTheme,
      routerConfig: _router,
      debugShowCheckedModeBanner: false,
    );
  }
}

/// Router configuration
final _router = GoRouter(
  initialLocation: '/splash',
  routes: [
    GoRoute(
      path: '/splash',
      builder: (context, state) => const SplashPage(),
    ),
    GoRoute(
      path: '/login',
      builder: (context, state) => const LoginPage(),
    ),
    GoRoute(
      path: '/register',
      builder: (context, state) => const RegisterPage(),
    ),
    GoRoute(
      path: '/home',
      builder: (context, state) => HomePage(),
    ),
    GoRoute(
      path: '/favorites',
      builder: (context, state) => FavoritesPage(),
    ),
    GoRoute(
      path: '/movie-detail',
      builder: (context, state) {
        final movie = state.extra as Movie?;
        if (movie == null) {
          return Scaffold(
            appBar: AppBar(title: Text('Erro')),
            body: Center(child: Text('Filme não encontrado')),
          );
        }
        return MovieDetailPage(movie: movie);
      },
    ),
  ],
);
