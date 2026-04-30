import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:intl/intl.dart';
import 'package:share_plus/share_plus.dart';
import '../../../../core/constants/app_constants.dart';
import '../../domain/entities/movie.dart';
import '../../../auth/presentation/providers/auth_provider.dart';
import '../../../favorites/presentation/providers/favorites_provider.dart';
import '../../../../shared/widgets/custom_widgets.dart';

/// Movie detail page
class MovieDetailPage extends ConsumerStatefulWidget {
  final Movie movie;

  const MovieDetailPage({Key? key, required this.movie}) : super(key: key);

  @override
  ConsumerState<MovieDetailPage> createState() => _MovieDetailPageState();
}

class _MovieDetailPageState extends ConsumerState<MovieDetailPage> {
  @override
  Widget build(BuildContext context) {
    final currentUser = ref.watch(currentUserProvider).value;
    final isFav = ref.watch(isFavoriteProvider(widget.movie.id));

    return Scaffold(
      body: CustomScrollView(
        slivers: [
          // AppBar com imagem de fundo
          SliverAppBar(
            expandedHeight: 300,
            pinned: true,
            backgroundColor: Colors.grey[900],
            flexibleSpace: FlexibleSpaceBar(
              background: widget.movie.backdropPath != null &&
                      widget.movie.backdropPath!.isNotEmpty
                  ? CachedNetworkImage(
                      imageUrl:
                          '${AppConstants.tmdbImageOriginal}${widget.movie.backdropPath}',
                      fit: BoxFit.cover,
                      placeholder: (context, url) => Container(
                        color: Colors.grey[800],
                        child: Center(
                          child: CircularProgressIndicator(),
                        ),
                      ),
                      errorWidget: (context, url, error) => Container(
                        color: Colors.grey[800],
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Icon(Icons.image_not_supported,
                                size: 80, color: Colors.grey[600]),
                            SizedBox(height: 16),
                            Text(
                              'Imagem não disponível',
                              style: TextStyle(color: Colors.grey[600]),
                            ),
                          ],
                        ),
                      ),
                    )
                  : Container(
                      color: Colors.grey[800],
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Icon(Icons.movie, size: 100, color: Colors.grey[600]),
                          SizedBox(height: 16),
                          Text(
                            widget.movie.title,
                            style: TextStyle(
                              color: Colors.grey[400],
                              fontSize: 18,
                            ),
                            textAlign: TextAlign.center,
                          ),
                        ],
                      ),
                    ),
            ),
            actions: [
              IconButton(
                icon: Icon(Icons.share),
                onPressed: () {
                  Share.share(
                    'Confira este filme: ${widget.movie.title}\n⭐ ${widget.movie.voteAverage}\n\n${widget.movie.overview}',
                    subject: widget.movie.title,
                  );
                },
              ),
            ],
          ),
          // Conteúdo
          SliverToBoxAdapter(
            child: Padding(
              padding: EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Título e rating
                  Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              widget.movie.title,
                              style: Theme.of(context)
                                  .textTheme
                                  .headlineSmall
                                  ?.copyWith(
                                    fontWeight: FontWeight.bold,
                                  ),
                            ),
                            if (widget.movie.releaseDate != null)
                              Padding(
                                padding: EdgeInsets.only(top: 8),
                                child: Text(
                                  DateFormat('dd MMM yyyy')
                                      .format(widget.movie.releaseDate!),
                                  style: Theme.of(context)
                                      .textTheme
                                      .bodyMedium
                                      ?.copyWith(color: Colors.grey[400]),
                                ),
                              ),
                          ],
                        ),
                      ),
                      if (widget.movie.voteAverage != null)
                        Container(
                          padding: EdgeInsets.all(12),
                          decoration: BoxDecoration(
                            gradient: LinearGradient(
                              colors: [
                                Color(0xFF1DB954),
                                Color(0xFF1aa34a),
                              ],
                            ),
                            borderRadius: BorderRadius.circular(8),
                          ),
                          child: Column(
                            children: [
                              Icon(Icons.star,
                                  color: Colors.white, size: 20),
                              SizedBox(height: 4),
                              Text(
                                '${widget.movie.voteAverage!.toStringAsFixed(1)}',
                                style: TextStyle(
                                  color: Colors.white,
                                  fontWeight: FontWeight.bold,
                                  fontSize: 16,
                                ),
                              ),
                            ],
                          ),
                        ),
                    ],
                  ),
                  SizedBox(height: 24),
                  // Botões de ação
                  Row(
                    children: [
                      Expanded(
                        child: currentUser != null
                            ? isFav.when(
                              loading: () => ElevatedButton(
                                onPressed: null,
                                child: CircularProgressIndicator(
                                  strokeWidth: 2,
                                ),
                              ),
                              error: (err, st) => SizedBox.shrink(),
                              data: (isFavorite) => ElevatedButton.icon(
                                onPressed: () async {
                                  await ref
                                      .read(
                                        favoritesNotifierProvider(currentUser.uid)
                                            .notifier,
                                      )
                                      .toggleFavorite(
                                        movieId: widget.movie.id,
                                        movieData: {
                                          'id': widget.movie.id,
                                          'title': widget.movie.title,
                                          'overview': widget.movie.overview,
                                          'posterPath': widget.movie.posterPath,
                                          'voteAverage': widget.movie.voteAverage,
                                        },
                                      );
                                  ref.refresh(isFavoriteProvider(widget.movie.id));
                                },
                                icon: Icon(
                                  isFavorite ? Icons.favorite : Icons.favorite_border,
                                ),
                                label: Text(
                                  isFavorite ? 'Favorito' : 'Favoritar',
                                ),
                              ),
                            )
                            : SizedBox.shrink(),
                      ),
                      SizedBox(width: 12),
                      ElevatedButton.icon(
                        onPressed: () {
                          Share.share(
                            'Confira: ${widget.movie.title}\n⭐ ${widget.movie.voteAverage}\n\n${widget.movie.overview}',
                            subject: widget.movie.title,
                          );
                        },
                        icon: Icon(Icons.share),
                        label: Text('Compartilhar'),
                      ),
                    ],
                  ),
                  SizedBox(height: 24),
                  // Informações do filme
                  Container(
                    padding: EdgeInsets.all(16),
                    decoration: BoxDecoration(
                      color: Colors.grey[850],
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceAround,
                          children: [
                            _buildInfoColumn('Tipo', widget.movie.mediaType ?? 'N/A'),
                            _buildInfoColumn(
                              'Popularidade',
                              '${widget.movie.popularity?.toStringAsFixed(0) ?? 'N/A'}',
                            ),
                            _buildInfoColumn(
                              'Gêneros',
                              '${widget.movie.genreIds?.length ?? 0}',
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                  SizedBox(height: 24),
                  // Sinopse
                  Text(
                    '📖 Sinopse',
                    style: Theme.of(context).textTheme.titleLarge?.copyWith(
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  SizedBox(height: 12),
                  Container(
                    padding: EdgeInsets.all(16),
                    decoration: BoxDecoration(
                      color: Colors.grey[850],
                      borderRadius: BorderRadius.circular(8),
                    ),
                    child: Text(
                      widget.movie.overview ??
                          'Sinopse não disponível',
                      style: Theme.of(context).textTheme.bodyMedium,
                    ),
                  ),
                  SizedBox(height: 24),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildInfoColumn(String label, String value) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        Text(
          label,
          style: TextStyle(
            color: Colors.grey[400],
            fontSize: 12,
          ),
        ),
        SizedBox(height: 8),
        Text(
          value,
          style: TextStyle(
            color: Color(0xFF1DB954),
            fontWeight: FontWeight.bold,
            fontSize: 14,
          ),
        ),
      ],
    );
  }
}
