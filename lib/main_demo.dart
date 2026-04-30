import 'package:flutter/material.dart';
import 'package:dio/dio.dart';

void main() {
  runApp(const FootballMoviesDemoApp());
}

class FootballMoviesDemoApp extends StatelessWidget {
  const FootballMoviesDemoApp({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Football Movies ⚽🎬',
      theme: ThemeData.dark().copyWith(
        useMaterial3: true,
        primaryColor: const Color(0xFF1DB954),
        appBarTheme: const AppBarTheme(
          backgroundColor: Color(0xFF1DB954),
          foregroundColor: Colors.white,
        ),
      ),
      home: const DemoHome(),
      debugShowCheckedModeBanner: false,
    );
  }
}

class DemoHome extends StatefulWidget {
  const DemoHome({Key? key}) : super(key: key);

  @override
  State<DemoHome> createState() => _DemoHomeState();
}

class _DemoHomeState extends State<DemoHome> {
  final Dio _dio = Dio();
  final String _tmdbApiKey = '935a16d9565ef1681bf6be7472d050bb';
  final String _tmdbBaseUrl = 'https://api.themoviedb.org/3';
  
  List<dynamic> _movies = [];
  bool _isLoading = false;
  String _searchQuery = '';

  @override
  void initState() {
    super.initState();
    _loadPopularMovies();
  }

  Future<void> _loadPopularMovies() async {
    setState(() => _isLoading = true);
    try {
      final response = await _dio.get(
        '$_tmdbBaseUrl/search/movie',
        queryParameters: {
          'api_key': _tmdbApiKey,
          'query': 'futebol football soccer',
          'page': 1,
        },
      );
      setState(() {
        _movies = response.data['results'] ?? [];
        _isLoading = false;
      });
    } catch (e) {
      setState(() => _isLoading = false);
      print('Erro: $e');
    }
  }

  Future<void> _searchMovies(String query) async {
    if (query.isEmpty) return;
    setState(() => _isLoading = true);
    try {
      final response = await _dio.get(
        '$_tmdbBaseUrl/search/movie',
        queryParameters: {
          'api_key': _tmdbApiKey,
          'query': query,
          'page': 1,
        },
      );
      setState(() {
        _movies = response.data['results'] ?? [];
        _isLoading = false;
      });
    } catch (e) {
      setState(() => _isLoading = false);
      print('Erro: $e');
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('⚽ Football Movies App'),
        elevation: 0,
      ),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.all(16),
            child: SearchBar(
              onSubmitted: _searchMovies,
            ),
          ),
          if (_isLoading)
            const Expanded(
              child: Center(child: CircularProgressIndicator()),
            )
          else if (_movies.isEmpty)
            const Expanded(
              child: Center(
                child: Text('Nenhum filme encontrado'),
              ),
            )
          else
            Expanded(
              child: GridView.builder(
                padding: const EdgeInsets.all(8),
                gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 2,
                  childAspectRatio: 0.7,
                  crossAxisSpacing: 8,
                  mainAxisSpacing: 8,
                ),
                itemCount: _movies.length,
                itemBuilder: (context, index) {
                  final movie = _movies[index];
                  final posterPath = movie['poster_path'];
                  final title = movie['title'] ?? 'Sem título';
                  final rating = movie['vote_average'] ?? 0;

                  return GestureDetector(
                    onTap: () {
                      ScaffoldMessenger.of(context).showSnackBar(
                        SnackBar(
                          content: Text('$title - Rating: ${rating.toStringAsFixed(1)}/10'),
                          duration: const Duration(seconds: 2),
                        ),
                      );
                    },
                    child: Card(
                      clipBehavior: Clip.antiAlias,
                      child: posterPath != null
                          ? Image.network(
                              'https://image.tmdb.org/t/p/w342$posterPath',
                              fit: BoxFit.cover,
                              errorBuilder: (_, __, ___) =>
                                  const Center(child: Icon(Icons.image_not_supported)),
                            )
                          : const Center(
                              child: Icon(Icons.movie_outlined, size: 48),
                            ),
                    ),
                  );
                },
              ),
            ),
        ],
      ),
    );
  }
}

class SearchBar extends StatefulWidget {
  final Function(String) onSubmitted;

  const SearchBar({
    Key? key,
    required this.onSubmitted,
  }) : super(key: key);

  @override
  State<SearchBar> createState() => _SearchBarState();
}

class _SearchBarState extends State<SearchBar> {
  late TextEditingController _controller;

  @override
  void initState() {
    super.initState();
    _controller = TextEditingController();
  }

  @override
  Widget build(BuildContext context) {
    return TextField(
      controller: _controller,
      decoration: InputDecoration(
        hintText: 'Buscar filmes...',
        prefixIcon: const Icon(Icons.search),
        suffixIcon: IconButton(
          icon: const Icon(Icons.clear),
          onPressed: () {
            _controller.clear();
            widget.onSubmitted('futebol');
          },
        ),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
        ),
      ),
      onSubmitted: widget.onSubmitted,
    );
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }
}
