import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../../core/constants/app_colors.dart';
import '../../../core/constants/app_constants.dart';
import '../../../core/routing/app_router.dart';
import '../../../models/media_item.dart';
import '../providers/search_provider.dart';

class SearchScreen extends StatefulWidget {
  const SearchScreen({super.key});

  @override
  State<SearchScreen> createState() => _SearchScreenState();
}

class _SearchScreenState extends State<SearchScreen> {
  final _searchController = TextEditingController();

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  void _onSearchChanged(String value) {
    context.read<SearchProvider>().search(value);
  }

  void _onSuggestionTap(String suggestion) {
    _searchController.text = suggestion;
    context.read<SearchProvider>().search(suggestion);
  }

  @override
  Widget build(BuildContext context) {
    final searchProvider = context.watch<SearchProvider>();

    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        title: const Text('Recherche'),
      ),
      body: Column(
        children: [
          // Barre de recherche
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 8, 16, 12),
            child: TextField(
              controller: _searchController,
              onChanged: _onSearchChanged,
              textInputAction: TextInputAction.search,
              decoration: InputDecoration(
                hintText: 'Rechercher un film, une série...',
                prefixIcon: const Icon(Icons.search_rounded, color: AppColors.textMuted),
                suffixIcon: _searchController.text.isNotEmpty
                    ? IconButton(
                        icon: const Icon(Icons.clear_rounded, color: AppColors.textMuted),
                        onPressed: () {
                          _searchController.clear();
                          searchProvider.clear();
                        },
                      )
                    : null,
              ),
            ),
          ),

          // Puces de filtrage (Tous, Films, Séries)
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16.0),
            child: Row(
              children: [
                _buildFilterChip(
                  label: 'Tous',
                  value: 'all',
                  isSelected: searchProvider.selectedFilter == 'all',
                  onTap: () => searchProvider.setFilter('all'),
                ),
                const SizedBox(width: 8),
                _buildFilterChip(
                  label: 'Films',
                  value: 'movie',
                  isSelected: searchProvider.selectedFilter == 'movie',
                  onTap: () => searchProvider.setFilter('movie'),
                ),
                const SizedBox(width: 8),
                _buildFilterChip(
                  label: 'Séries',
                  value: 'tv',
                  isSelected: searchProvider.selectedFilter == 'tv',
                  onTap: () => searchProvider.setFilter('tv'),
                ),
              ],
            ),
          ),
          const SizedBox(height: 12),

          // Corps : Résultats, Chargement ou États Vides
          Expanded(
            child: searchProvider.isLoading
                ? const Center(
                    child: CircularProgressIndicator(color: AppColors.primaryLight),
                  )
                : !searchProvider.hasSearched
                    ? _buildInitialState()
                    : searchProvider.results.isEmpty
                        ? _buildEmptyResultsState(searchProvider.query)
                        : _buildResultsGrid(searchProvider.results),
          ),
        ],
      ),
    );
  }

  Widget _buildFilterChip({
    required String label,
    required String value,
    required bool isSelected,
    required VoidCallback onTap,
  }) {
    return GestureDetector(
      onTap: onTap,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 200),
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
        decoration: BoxDecoration(
          color: isSelected ? AppColors.primary : AppColors.surfaceVariant,
          borderRadius: BorderRadius.circular(20),
          border: Border.all(
            color: isSelected ? AppColors.primaryLight : AppColors.cardBorder,
          ),
        ),
        child: Text(
          label,
          style: TextStyle(
            color: isSelected ? Colors.white : AppColors.textSecondary,
            fontSize: 13,
            fontWeight: isSelected ? FontWeight.bold : FontWeight.normal,
          ),
        ),
      ),
    );
  }

  Widget _buildInitialState() {
    final suggestions = ['Dune', 'Inception', 'Breaking Bad', 'Arcane', 'Interstellar'];

    return SingleChildScrollView(
      padding: const EdgeInsets.all(24.0),
      child: Column(
        children: [
          const SizedBox(height: 30),
          Container(
            padding: const EdgeInsets.all(24),
            decoration: BoxDecoration(
              color: AppColors.surfaceVariant.withValues(alpha: 0.5),
              shape: BoxShape.circle,
            ),
            child: const Icon(
              Icons.search_rounded,
              size: 52,
              color: AppColors.primaryLight,
            ),
          ),
          const SizedBox(height: 20),
          Text(
            'Explorez le catalogue',
            style: Theme.of(context).textTheme.titleLarge?.copyWith(fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 8),
          Text(
            'Tapez le nom d''un film ou d''une série pour commencer la recherche.',
            style: Theme.of(context).textTheme.bodyMedium?.copyWith(color: AppColors.textMuted),
            textAlign: TextAlign.center,
          ),
          const SizedBox(height: 30),
          // Suggestions rapides
          Text(
            'Suggestions populaires :',
            style: Theme.of(context).textTheme.bodySmall?.copyWith(color: AppColors.textSecondary),
          ),
          const SizedBox(height: 12),
          Wrap(
            spacing: 8,
            runSpacing: 8,
            alignment: WrapAlignment.center,
            children: suggestions.map((s) {
              return ActionChip(
                backgroundColor: AppColors.surfaceVariant,
                side: const BorderSide(color: AppColors.cardBorder),
                label: Text(s, style: const TextStyle(color: AppColors.textPrimary, fontSize: 12)),
                onPressed: () => _onSuggestionTap(s),
              );
            }).toList(),
          ),
        ],
      ),
    );
  }

  Widget _buildEmptyResultsState(String query) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(24.0),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Container(
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                color: AppColors.surfaceVariant.withValues(alpha: 0.5),
                shape: BoxShape.circle,
              ),
              child: const Icon(
                Icons.search_off_rounded,
                size: 48,
                color: AppColors.textMuted,
              ),
            ),
            const SizedBox(height: 20),
            Text(
              'Aucun résultat',
              style: Theme.of(context).textTheme.titleLarge?.copyWith(fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 8),
            Text(
              'Aucun contenu ne correspond à « $query ».',
              style: Theme.of(context).textTheme.bodyMedium?.copyWith(color: AppColors.textSecondary),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 6),
            Text(
              'Vérifiez l''orthographe ou essayez un autre mot-clé.',
              style: Theme.of(context).textTheme.bodySmall?.copyWith(color: AppColors.textMuted),
              textAlign: TextAlign.center,
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildResultsGrid(List<MediaItem> results) {
    return GridView.builder(
      padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 8.0),
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 2,
        childAspectRatio: 0.65,
        crossAxisSpacing: 14,
        mainAxisSpacing: 16,
      ),
      itemCount: results.length,
      itemBuilder: (context, index) {
        final item = results[index];
        return _buildResultCard(item);
      },
    );
  }

  Widget _buildResultCard(MediaItem item) {
    return GestureDetector(
      onTap: () {
        Navigator.pushNamed(
          context,
          AppRoutes.details,
          arguments: item,
        );
      },
      child: Container(
        decoration: BoxDecoration(
          color: AppColors.surface,
          borderRadius: BorderRadius.circular(AppConstants.borderRadiusMedium),
          border: Border.all(color: AppColors.cardBorder),
        ),
        clipBehavior: Clip.antiAlias,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Affiche avec badges
            Expanded(
              child: Stack(
                fit: StackFit.expand,
                children: [
                  item.fullPosterUrl.isNotEmpty
                      ? Image.network(
                          item.fullPosterUrl,
                          fit: BoxFit.cover,
                          errorBuilder: (_, _, _) => _buildCardPlaceholder(item),
                        )
                      : _buildCardPlaceholder(item),
                  // Badge Type
                  Positioned(
                    top: 6,
                    left: 6,
                    child: Container(
                      padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
                      decoration: BoxDecoration(
                        color: Colors.black.withValues(alpha: 0.7),
                        borderRadius: BorderRadius.circular(4),
                      ),
                      child: Text(
                        item.isMovie ? 'Film' : 'Série',
                        style: const TextStyle(color: Colors.white, fontSize: 10, fontWeight: FontWeight.bold),
                      ),
                    ),
                  ),
                  // Badge Note
                  Positioned(
                    top: 6,
                    right: 6,
                    child: Container(
                      padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
                      decoration: BoxDecoration(
                        color: Colors.black.withValues(alpha: 0.75),
                        borderRadius: BorderRadius.circular(4),
                      ),
                      child: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          const Icon(Icons.star_rounded, color: AppColors.rating, size: 12),
                          const SizedBox(width: 2),
                          Text(
                            item.voteAverage.toStringAsFixed(1),
                            style: const TextStyle(color: Colors.white, fontSize: 11, fontWeight: FontWeight.bold),
                          ),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
            ),
            // Informations texte
            Padding(
              padding: const EdgeInsets.all(10.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    item.title,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: const TextStyle(fontSize: 13, fontWeight: FontWeight.bold, color: Colors.white),
                  ),
                  const SizedBox(height: 2),
                  Text(
                    [
                      if (item.formattedYear.isNotEmpty) item.formattedYear,
                      if (item.genres.isNotEmpty) item.genres.first,
                    ].join(' • '),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: const TextStyle(fontSize: 11, color: AppColors.textMuted),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildCardPlaceholder(MediaItem item) {
    return Container(
      color: AppColors.surfaceVariant,
      child: Center(
        child: Icon(
          item.isMovie ? Icons.movie_outlined : Icons.tv_rounded,
          color: AppColors.textMuted,
          size: 36,
        ),
      ),
    );
  }
}
