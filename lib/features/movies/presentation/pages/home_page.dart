import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import '../providers/movies_provider.dart';
import '../widgets/movie_card.dart';
import '../../../../shared/widgets/custom_widgets.dart';
import '../../../auth/presentation/providers/auth_provider.dart';

/// Home page - lista de filmes
class HomePage extends ConsumerStatefulWidget {
  const HomePage({Key? key}) : super(key: key);

  @override
  ConsumerState<HomePage> createState() => _HomePageState();
}

class _HomePageState extends ConsumerState<HomePage> {
  late TextEditingController _searchController;
  String? _selectedRating;
  String? _selectedYear;

  @override
  void initState() {
    super.initState();
    _searchController = TextEditingController();
  }

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  void _handleSearch(String query) {
    ref.read(searchQueryProvider.notifier).state = query;
    ref.read(currentPageProvider.notifier).state = 1;
  }

  void _applyRatingFilter(double? rating) {
    setState(() => _selectedRating = rating?.toString());
    ref.read(minRatingProvider.notifier).state = rating;
  }

  void _applyYearFilter(int? year) {
    setState(() => _selectedYear = year?.toString());
    ref.read(selectedYearProvider.notifier).state = year;
  }

  void _clearFilters() {
    setState(() {
      _selectedRating = null;
      _selectedYear = null;
    });
    ref.read(minRatingProvider.notifier).state = null;
    ref.read(selectedYearProvider.notifier).state = null;
    _searchController.clear();
    _handleSearch('football');
  }

  @override
  Widget build(BuildContext context) {
    final moviesAsync = ref.watch(moviesProvider);
    final searchQuery = ref.watch(searchQueryProvider);

    return Scaffold(
      appBar: AppBar(
        elevation: 0,
        backgroundColor: Color(0xFF1DB954),
        title: Text(
          '🎬 Football Movies',
          style: TextStyle(
            fontSize: 24,
            fontWeight: FontWeight.bold,
            color: Colors.white,
          ),
        ),
        actions: [
          IconButton(
            icon: Icon(Icons.favorite, color: Colors.white),
            onPressed: () => context.push('/favorites'),
          ),
          _UserMenuButton(),
        ],
      ),
      body: Column(
        children: [
          // Header gradient
          Container(
            decoration: BoxDecoration(
              gradient: LinearGradient(
                begin: Alignment.topCenter,
                end: Alignment.bottomCenter,
                colors: [
                  Color(0xFF1DB954),
                  Color(0xFF191414),
                ],
              ),
            ),
            padding: EdgeInsets.fromLTRB(16, 16, 16, 24),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Search bar melhorado
                TextField(
                  controller: _searchController,
                  onChanged: _handleSearch,
                  style: TextStyle(color: Colors.white),
                  decoration: InputDecoration(
                    hintText: '🔍 Buscar filmes...',
                    hintStyle: TextStyle(color: Colors.grey[400]),
                    prefixIcon: Icon(Icons.search, color: Colors.grey[400]),
                    suffixIcon: _searchController.text.isNotEmpty
                        ? IconButton(
                          icon: Icon(Icons.close, color: Colors.grey[400]),
                          onPressed: () {
                            _searchController.clear();
                            _handleSearch('');
                          },
                        )
                        : null,
                    filled: true,
                    fillColor: Colors.grey[800],
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(12),
                      borderSide: BorderSide.none,
                    ),
                    contentPadding: EdgeInsets.symmetric(
                      horizontal: 16,
                      vertical: 12,
                    ),
                  ),
                ),
                SizedBox(height: 12),
                // Filtros horizontais
                SingleChildScrollView(
                  scrollDirection: Axis.horizontal,
                  child: Row(
                    children: [
                      _buildFilterChip(
                        'Limpar',
                        false,
                        _clearFilters,
                      ),
                      SizedBox(width: 8),
                      _buildFilterChip(
                        '⭐ 7.0+',
                        _selectedRating == '7.0',
                        () => _applyRatingFilter(7.0),
                      ),
                      SizedBox(width: 8),
                      _buildFilterChip(
                        '⭐ 8.0+',
                        _selectedRating == '8.0',
                        () => _applyRatingFilter(8.0),
                      ),
                      SizedBox(width: 8),
                      _buildFilterChip(
                        '📅 2024',
                        _selectedYear == '2024',
                        () => _applyYearFilter(2024),
                      ),
                      SizedBox(width: 8),
                      _buildFilterChip(
                        '📅 2023',
                        _selectedYear == '2023',
                        () => _applyYearFilter(2023),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
          // Movies grid
          Expanded(
            child: moviesAsync.when(
              loading: () => LoadingWidget(message: 'Carregando filmes...'),
              error: (error, stackTrace) {
                return CustomErrorWidget(
                  message: 'Erro ao carregar filmes',
                  onRetry: () {
                    ref.refresh(moviesProvider);
                  },
                );
              },
              data: (movies) {
                if (movies.isEmpty) {
                  return EmptyWidget(
                    title: 'Nenhum filme encontrado',
                    message: 'Tente uma busca diferente',
                    icon: Icons.movie,
                  );
                }

                return GridView.builder(
                  padding: EdgeInsets.all(12),
                  gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                    crossAxisCount: 2,
                    childAspectRatio: 0.6,
                    mainAxisSpacing: 16,
                    crossAxisSpacing: 12,
                  ),
                  itemCount: movies.length,
                  itemBuilder: (context, index) {
                    final movie = movies[index];
                    return MovieCard(
                      movie: movie,
                      onTap: () => context.push(
                        '/movie-detail',
                        extra: movie,
                      ),
                    );
                  },
                );
              },
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildFilterChip(String label, bool isActive, VoidCallback onTap) {

    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: EdgeInsets.symmetric(horizontal: 12, vertical: 6),
        decoration: BoxDecoration(
          color: isActive ? Color(0xFF1DB954) : Colors.grey[700],
          borderRadius: BorderRadius.circular(20),
        ),
        child: Text(
          label,
          style: TextStyle(
            color: Colors.white,
            fontWeight: isActive ? FontWeight.bold : FontWeight.normal,
            fontSize: 12,
          ),
        ),
      ),
    );
  }
}

class _UserMenuButton extends ConsumerWidget {
  const _UserMenuButton();

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final userAsync = ref.watch(authStateProvider);

    final displayName = userAsync.value?.displayName ?? userAsync.value?.email ?? 'Usuário';
    final initials = displayName.isNotEmpty ? displayName[0].toUpperCase() : 'U';

    return PopupMenuButton<String>(
      offset: Offset(0, 48),
      color: Color(0xFF2A2A2A),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      child: Padding(
        padding: EdgeInsets.symmetric(horizontal: 12, vertical: 8),
        child: CircleAvatar(
          radius: 16,
          backgroundColor: Colors.white24,
          child: Text(
            initials,
            style: TextStyle(color: Colors.white, fontSize: 14, fontWeight: FontWeight.bold),
          ),
        ),
      ),
      itemBuilder: (_) => [
        PopupMenuItem(
          enabled: false,
          value: 'info',
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                displayName,
                style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 14),
              ),
              if (userAsync.value?.email != null)
                Text(
                  userAsync.value!.email,
                  style: TextStyle(color: Colors.grey[400], fontSize: 12),
                ),
              Divider(color: Colors.grey[700], height: 16),
            ],
          ),
        ),
        PopupMenuItem(
          value: 'logout',
          child: Row(
            children: [
              Icon(Icons.logout, color: Colors.redAccent, size: 18),
              SizedBox(width: 8),
              Text('Sair da conta', style: TextStyle(color: Colors.redAccent)),
            ],
          ),
        ),
      ],
      onSelected: (value) async {
        if (value == 'logout') {
          await ref.read(authNotifierProvider.notifier).logout();
          if (context.mounted) {
            context.go('/login');
          }
        }
      },
    );
  }
}
