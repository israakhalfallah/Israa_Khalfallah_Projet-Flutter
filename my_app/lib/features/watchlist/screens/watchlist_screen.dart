import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../../core/constants/app_colors.dart';
import '../../../core/constants/app_constants.dart';
import '../../../core/routing/app_router.dart';
import '../../../models/media_item.dart';
import '../providers/watchlist_provider.dart';

class WatchlistScreen extends StatelessWidget {
  const WatchlistScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final watchlistProvider = context.watch<WatchlistProvider>();

    return DefaultTabController(
      length: 4,
      child: Scaffold(
        backgroundColor: AppColors.background,
        appBar: AppBar(
          title: const Text('Ma Liste'),
          bottom: TabBar(
            isScrollable: true,
            tabAlignment: TabAlignment.start,
            indicatorColor: AppColors.primaryLight,
            indicatorWeight: 3,
            labelColor: AppColors.primaryLight,
            unselectedLabelColor: AppColors.textMuted,
            labelStyle: const TextStyle(fontWeight: FontWeight.bold, fontSize: 13),
            unselectedLabelStyle: const TextStyle(fontWeight: FontWeight.normal, fontSize: 13),
            tabs: [
              Tab(
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    const Icon(Icons.favorite_rounded, size: 16),
                    const SizedBox(width: 6),
                    Text('Favoris (${watchlistProvider.favorites.length})'),
                  ],
                ),
              ),
              Tab(
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    const Icon(Icons.bookmark_rounded, size: 16),
                    const SizedBox(width: 6),
                    Text('À voir (${watchlistProvider.watchlist.length})'),
                  ],
                ),
              ),
              Tab(
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    const Icon(Icons.play_circle_rounded, size: 16),
                    const SizedBox(width: 6),
                    Text('En cours (${watchlistProvider.watching.length})'),
                  ],
                ),
              ),
              Tab(
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    const Icon(Icons.check_circle_rounded, size: 16),
                    const SizedBox(width: 6),
                    Text('Vus (${watchlistProvider.watched.length})'),
                  ],
                ),
              ),
            ],
          ),
        ),
        body: TabBarView(
          children: [
            // Onglet 1 : Favoris
            _buildFavoritesList(context, watchlistProvider),

            // Onglet 2 : À regarder
            _buildWatchlistList(context, watchlistProvider),

            // Onglet 3 : En cours de visionnage
            _buildWatchingList(context, watchlistProvider),

            // Onglet 4 : Déjà regardés
            _buildWatchedList(context, watchlistProvider),
          ],
        ),
      ),
    );
  }

  Widget _buildFavoritesList(BuildContext context, WatchlistProvider provider) {
    if (provider.favorites.isEmpty) {
      return _buildEmptyState(
        context,
        icon: Icons.favorite_border_rounded,
        title: 'Aucun favori pour le moment',
        subtitle: 'Ajoutez vos films et séries préférés en cliquant sur le cœur dans leur fiche.',
      );
    }

    return ListView.builder(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
      itemCount: provider.favorites.length,
      itemBuilder: (context, index) {
        final fav = provider.favorites[index];
        final item = MediaItem(
          tmdbId: fav.tmdbId,
          title: fav.title,
          mediaType: fav.mediaType,
          posterPath: fav.posterPath,
          voteAverage: fav.voteAverage,
        );

        return _buildItemCard(
          context,
          title: fav.title,
          posterUrl: fav.fullPosterUrl,
          mediaType: fav.mediaType,
          rating: fav.voteAverage,
          subtitle: 'Ajouté le ${_formatDate(fav.addedAt)}',
          onTap: () => Navigator.pushNamed(context, AppRoutes.details, arguments: item),
          actions: [
            IconButton(
              tooltip: 'Retirer des favoris',
              icon: const Icon(Icons.favorite_rounded, color: AppColors.error),
              onPressed: () {
                provider.toggleFavorite(item);
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(
                    content: Text('« ${fav.title} » retiré des favoris.'),
                    duration: const Duration(seconds: 2),
                  ),
                );
              },
            ),
          ],
        );
      },
    );
  }

  Widget _buildWatchlistList(BuildContext context, WatchlistProvider provider) {
    if (provider.watchlist.isEmpty) {
      return _buildEmptyState(
        context,
        icon: Icons.bookmark_border_rounded,
        title: 'Votre liste À regarder est vide',
        subtitle: 'Enregistrez les contenus que vous prévoyez de regarder prochainement.',
      );
    }

    return ListView.builder(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
      itemCount: provider.watchlist.length,
      itemBuilder: (context, index) {
        final entry = provider.watchlist[index];
        final item = MediaItem(
          tmdbId: entry.tmdbId,
          title: entry.title,
          mediaType: entry.mediaType,
          posterPath: entry.posterPath,
          voteAverage: entry.voteAverage,
        );

        return _buildItemCard(
          context,
          title: entry.title,
          posterUrl: entry.fullPosterUrl,
          mediaType: entry.mediaType,
          rating: entry.voteAverage,
          subtitle: 'Ajouté le ${_formatDate(entry.addedAt)}',
          onTap: () => Navigator.pushNamed(context, AppRoutes.details, arguments: item),
          actions: [
            IconButton(
              tooltip: 'Passer à En cours',
              icon: const Icon(Icons.play_circle_outline_rounded, color: AppColors.accent),
              onPressed: () {
                provider.toggleWatching(item);
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(
                    content: Text('« ${entry.title} » déplacé vers En cours !'),
                    duration: const Duration(seconds: 2),
                  ),
                );
              },
            ),
            IconButton(
              tooltip: 'Marquer comme vu',
              icon: const Icon(Icons.check_circle_outline_rounded, color: AppColors.success),
              onPressed: () {
                provider.markAsWatched(item);
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(
                    content: Text('« ${entry.title} » marqué comme vu !'),
                    duration: const Duration(seconds: 2),
                  ),
                );
              },
            ),
            IconButton(
              tooltip: 'Retirer de la liste',
              icon: const Icon(Icons.delete_outline_rounded, color: AppColors.textMuted),
              onPressed: () {
                provider.removeFromWatchlist(entry.tmdbId, entry.mediaType);
              },
            ),
          ],
        );
      },
    );
  }

  Widget _buildWatchingList(BuildContext context, WatchlistProvider provider) {
    if (provider.watching.isEmpty) {
      return _buildEmptyState(
        context,
        icon: Icons.play_circle_outline_rounded,
        title: 'Aucun contenu en cours',
        subtitle: 'Suivez ici les séries et films que vous êtes en train de regarder.',
      );
    }

    return ListView.builder(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
      itemCount: provider.watching.length,
      itemBuilder: (context, index) {
        final entry = provider.watching[index];
        final item = MediaItem(
          tmdbId: entry.tmdbId,
          title: entry.title,
          mediaType: entry.mediaType,
          posterPath: entry.posterPath,
          voteAverage: entry.voteAverage,
        );

        return _buildItemCard(
          context,
          title: entry.title,
          posterUrl: entry.fullPosterUrl,
          mediaType: entry.mediaType,
          rating: entry.voteAverage,
          subtitle: 'Commencé le ${_formatDate(entry.addedAt)}',
          onTap: () => Navigator.pushNamed(context, AppRoutes.details, arguments: item),
          actions: [
            IconButton(
              tooltip: 'Marquer comme vu',
              icon: const Icon(Icons.check_circle_outline_rounded, color: AppColors.success),
              onPressed: () {
                provider.markAsWatched(item);
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(
                    content: Text('« ${entry.title} » marqué comme vu !'),
                    duration: const Duration(seconds: 2),
                  ),
                );
              },
            ),
            IconButton(
              tooltip: 'Retirer de En cours',
              icon: const Icon(Icons.delete_outline_rounded, color: AppColors.textMuted),
              onPressed: () {
                provider.removeFromWatching(entry.tmdbId, entry.mediaType);
              },
            ),
          ],
        );
      },
    );
  }

  Widget _buildWatchedList(BuildContext context, WatchlistProvider provider) {
    if (provider.watched.isEmpty) {
      return _buildEmptyState(
        context,
        icon: Icons.check_circle_outline_rounded,
        title: 'Aucun contenu visionné',
        subtitle: 'Marquez vos films et séries terminés pour suivre votre historique et vos statistiques.',
      );
    }

    return ListView.builder(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
      itemCount: provider.watched.length,
      itemBuilder: (context, index) {
        final entry = provider.watched[index];
        final item = MediaItem(
          tmdbId: entry.tmdbId,
          title: entry.title,
          mediaType: entry.mediaType,
          posterPath: entry.posterPath,
        );

        return _buildItemCard(
          context,
          title: entry.title,
          posterUrl: entry.fullPosterUrl,
          mediaType: entry.mediaType,
          personalRating: entry.personalRating,
          subtitle: 'Vu le ${_formatDate(entry.watchedAt)}',
          onTap: () => Navigator.pushNamed(context, AppRoutes.details, arguments: item),
          actions: [
            IconButton(
              tooltip: 'Retirer de l''historique',
              icon: const Icon(Icons.delete_outline_rounded, color: AppColors.textMuted),
              onPressed: () {
                provider.removeFromWatched(entry.tmdbId, entry.mediaType);
              },
            ),
          ],
        );
      },
    );
  }

  Widget _buildItemCard(
    BuildContext context, {
    required String title,
    required String posterUrl,
    required String mediaType,
    double? rating,
    double? personalRating,
    required String subtitle,
    required VoidCallback onTap,
    required List<Widget> actions,
  }) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      decoration: BoxDecoration(
        color: AppColors.surface,
        borderRadius: BorderRadius.circular(AppConstants.borderRadiusMedium),
        border: Border.all(color: AppColors.cardBorder),
      ),
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(AppConstants.borderRadiusMedium),
        child: Padding(
          padding: const EdgeInsets.all(10.0),
          child: Row(
            children: [
              // Vignette Affiche
              ClipRRect(
                borderRadius: BorderRadius.circular(8),
                child: Container(
                  width: 55,
                  height: 80,
                  color: AppColors.surfaceVariant,
                  child: posterUrl.isNotEmpty
                      ? Image.network(
                          posterUrl,
                          fit: BoxFit.cover,
                          errorBuilder: (_, _, _) => const Icon(Icons.movie_outlined, color: AppColors.textMuted),
                        )
                      : const Icon(Icons.movie_outlined, color: AppColors.textMuted),
                ),
              ),
              const SizedBox(width: 14),

              // Informations
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        Container(
                          padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
                          decoration: BoxDecoration(
                            color: AppColors.surfaceVariant,
                            borderRadius: BorderRadius.circular(4),
                          ),
                          child: Text(
                            mediaType == 'movie' ? 'Film' : 'Série',
                            style: const TextStyle(color: AppColors.textSecondary, fontSize: 10, fontWeight: FontWeight.bold),
                          ),
                        ),
                        if (personalRating != null) ...[
                          const SizedBox(width: 8),
                          Row(
                            children: [
                              const Icon(Icons.star_rounded, color: AppColors.rating, size: 14),
                              const SizedBox(width: 2),
                              Text(
                                '${personalRating.toStringAsFixed(1)} / 10',
                                style: const TextStyle(
                                  color: AppColors.rating,
                                  fontSize: 12,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                            ],
                          ),
                        ] else if (rating != null) ...[
                          const SizedBox(width: 8),
                          Row(
                            children: [
                              const Icon(Icons.star_rounded, color: AppColors.rating, size: 14),
                              const SizedBox(width: 2),
                              Text(
                                rating.toStringAsFixed(1),
                                style: const TextStyle(color: Colors.white, fontSize: 12, fontWeight: FontWeight.bold),
                              ),
                            ],
                          ),
                        ],
                      ],
                    ),
                    const SizedBox(height: 6),
                    Text(
                      title,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: const TextStyle(fontSize: 15, fontWeight: FontWeight.bold, color: Colors.white),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      subtitle,
                      style: const TextStyle(fontSize: 11, color: AppColors.textMuted),
                    ),
                  ],
                ),
              ),

              // Boutons d''action
              Row(
                mainAxisSize: MainAxisSize.min,
                children: actions,
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildEmptyState(
    BuildContext context, {
    required IconData icon,
    required String title,
    required String subtitle,
  }) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(32.0),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Container(
              padding: const EdgeInsets.all(24),
              decoration: BoxDecoration(
                color: AppColors.surfaceVariant.withValues(alpha: 0.5),
                shape: BoxShape.circle,
              ),
              child: Icon(icon, size: 48, color: AppColors.textMuted),
            ),
            const SizedBox(height: 20),
            Text(
              title,
              style: Theme.of(context).textTheme.titleLarge?.copyWith(fontWeight: FontWeight.bold),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 8),
            Text(
              subtitle,
              style: Theme.of(context).textTheme.bodyMedium?.copyWith(color: AppColors.textMuted),
              textAlign: TextAlign.center,
            ),
          ],
        ),
      ),
    );
  }

  String _formatDate(DateTime date) {
    final day = date.day.toString().padLeft(2, '0');
    final month = date.month.toString().padLeft(2, '0');
    final year = date.year;
    return '$day/$month/$year';
  }
}
