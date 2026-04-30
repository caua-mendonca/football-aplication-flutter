import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import '../../../auth/presentation/providers/auth_provider.dart';
import '../../../favorites/presentation/providers/favorites_provider.dart';
import '../widgets/movie_card.dart';
import '../../../../shared/widgets/custom_widgets.dart';
import '../../domain/entities/movie.dart';

/// Favorites page
class FavoritesPage extends ConsumerWidget {
  const FavoritesPage({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final currentUser = ref.watch(currentUserProvider).value;
    final favoritesAsync = ref.watch(userFavoritesProvider);

    if (currentUser == null) {
      return Scaffold(
        appBar: AppBar(title: Text('Favoritos')),
        body: EmptyWidget(
          title: 'Não autenticado',
          message: 'Por favor, faça login para ver seus favoritos',
          icon: Icons.lock,
        ),
      );
    }

    return Scaffold(
      appBar: AppBar(
        title: Text('Meus Favoritos'),
        leading: IconButton(
          icon: Icon(Icons.arrow_back),
          onPressed: () => Navigator.of(context).pop(),
        ),
      ),
      body: favoritesAsync.when(
        loading: () => LoadingWidget(message: 'Carregando favoritos...'),
        error: (error, stackTrace) => CustomErrorWidget(
          message: 'Erro ao carregar favoritos',
          onRetry: () {
            ref.refresh(userFavoritesProvider);
          },
        ),
        data: (favorites) {
          if (favorites.isEmpty) {
            return EmptyWidget(
              title: 'Nenhum favorito',
              message: 'Você ainda não adicinou nenhum filme aos favoritos',
              icon: Icons.favorite_border,
            );
          }

          return GridView.builder(
            padding: EdgeInsets.all(8),
            gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 2,
              childAspectRatio: 0.6,
              mainAxisSpacing: 12,
              crossAxisSpacing: 12,
            ),
            itemCount: favorites.length,
            itemBuilder: (context, index) {
              final favoriteData = favorites[index];
              final movie = Movie(
                id: favoriteData['id'] ?? 0,
                title: favoriteData['title'] ?? 'Unknown',
                overview: favoriteData['overview'],
                posterPath: favoriteData['posterPath'],
                voteAverage: favoriteData['voteAverage']?.toDouble(),
              );

              return MovieCard(
                movie: movie,
                isFavorite: true,
                onTap: () => context.push(
                  '/movie-detail',
                  extra: movie,
                ),
                onFavoriteTap: () async {
                  await ref
                      .read(
                        favoritesNotifierProvider(currentUser.uid).notifier,
                      )
                      .removeFavorite(movieId: movie.id);
                  ref.refresh(userFavoritesProvider);
                },
              );
            },
          );
        },
      ),
    );
  }
}
