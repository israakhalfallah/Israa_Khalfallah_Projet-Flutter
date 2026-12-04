import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../../core/constants/app_colors.dart';
import '../../../core/constants/app_constants.dart';
import '../../../models/media_item.dart';
import '../../../models/movie.dart';
import '../../../models/tv_show.dart';
import '../../watchlist/providers/watchlist_provider.dart';

class DetailsScreen extends StatefulWidget {
  final MediaItem item;

  const DetailsScreen({
    super.key,
    required this.item,
  });

  @override
  State<DetailsScreen> createState() => _DetailsScreenState();
}

class _DetailsScreenState extends State<DetailsScreen> {
  @override
  Widget build(BuildContext context) {
    final watchlistProvider = context.watch<WatchlistProvider>();
    final item = widget.item;

    final isFav = watchlistProvider.isFavorite(item.tmdbId, item.mediaType);
    final inWatchlist = watchlistProvider.isInWatchlist(item.tmdbId, item.mediaType);
    final isWatching = watchlistProvider.isWatching(item.tmdbId, item.mediaType);
    final isWatched = watchlistProvider.isWatched(item.tmdbId, item.mediaType);
    final personalRating = watchlistProvider.getPersonalRating(item.tmdbId, item.mediaType);

    // Durée ou saisons si disponible
    String? durationOrSeasons;
    if (item is Movie && item.formattedRuntime.isNotEmpty) {
      durationOrSeasons = item.formattedRuntime;
    } else if (item is TvShow) {
      durationOrSeasons = item.formattedSeasons;
    }

    return Scaffold(
      backgroundColor: AppColors.background,
      body: CustomScrollView(
        slivers: [
          // AppBar avec Backdrop immersif
          SliverAppBar(
            expandedHeight: 280,
            pinned: true,
            backgroundColor: AppColors.surface,
            leading: IconButton(
              icon: Container(
                padding: const EdgeInsets.all(8),
                decoration: BoxDecoration(
                  color: Colors.black.withValues(alpha: 0.5),
                  shape: BoxShape.circle,
                ),
                child: const Icon(Icons.arrow_back_ios_new_rounded, color: Colors.white, size: 18),
              ),
              onPressed: () => Navigator.pop(context),
            ),
            actions: [
              IconButton(
                icon: Container(
                  padding: const EdgeInsets.all(8),
                  decoration: BoxDecoration(
                    color: Colors.black.withValues(alpha: 0.5),
                    shape: BoxShape.circle,
                  ),
                  child: Icon(
                    isFav ? Icons.favorite_rounded : Icons.favorite_border_rounded,
                    color: isFav ? AppColors.error : Colors.white,
                    size: 20,
                  ),
                ),
                onPressed: () {
                  watchlistProvider.toggleFavorite(item);
                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(
                      content: Text(
                        isFav
                            ? '${item.title} retiré de vos favoris.'
                            : '${item.title} ajouté à vos favoris !',
                      ),
                      duration: const Duration(seconds: 2),
                    ),
                  );
                },
              ),
            ],
            flexibleSpace: FlexibleSpaceBar(
              background: Stack(
                fit: StackFit.expand,
                children: [
                  if (item.fullBackdropUrl.isNotEmpty)
                    Image.network(
                      item.fullBackdropUrl,
                      fit: BoxFit.cover,
                      errorBuilder: (_, _, _) => Container(color: AppColors.surfaceVariant),
                    )
                  else
                    Container(color: AppColors.surfaceVariant),
                  Container(
                    decoration: const BoxDecoration(
                      gradient: LinearGradient(
                        begin: Alignment.topCenter,
                        end: Alignment.bottomCenter,
                        colors: [
                          Colors.transparent,
                          Color(0x800B0B12),
                          AppColors.background,
                        ],
                        stops: [0.3, 0.7, 1.0],
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),

          // Contenu détaillé
          SliverToBoxAdapter(
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Bloc Affiche + Titre & Métadonnées principales
                  Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      // Affiche
                      ClipRRect(
                        borderRadius: BorderRadius.circular(AppConstants.borderRadiusMedium),
                        child: Container(
                          width: 110,
                          height: 160,
                          color: AppColors.surfaceVariant,
                          child: item.fullPosterUrl.isNotEmpty
                              ? Image.network(
                                  item.fullPosterUrl,
                                  fit: BoxFit.cover,
                                  errorBuilder: (_, _, _) => const Icon(
                                    Icons.movie_outlined,
                                    size: 40,
                                    color: AppColors.textMuted,
                                  ),
                                )
                              : const Icon(
                                  Icons.movie_outlined,
                                  size: 40,
                                  color: AppColors.textMuted,
                                ),
                        ),
                      ),
                      const SizedBox(width: 16),
                      // Titre & Badges
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              item.title,
                              style: Theme.of(context).textTheme.titleLarge?.copyWith(
                                    fontWeight: FontWeight.bold,
                                    fontSize: 20,
                                  ),
                            ),
                            const SizedBox(height: 8),
                            // Badge Type + Année + Durée
                            Wrap(
                              spacing: 8,
                              runSpacing: 6,
                              children: [
                                _buildBadge(
                                  item.isMovie ? 'Film' : 'Série',
                                  color: AppColors.primaryLight,
                                ),
                                if (item.formattedYear.isNotEmpty)
                                  _buildBadge(item.formattedYear),
                                if (durationOrSeasons != null)
                                  _buildBadge(durationOrSeasons),
                              ],
                            ),
                            const SizedBox(height: 12),
                            // Note TMDB
                            Row(
                              children: [
                                const Icon(Icons.star_rounded, color: AppColors.rating, size: 22),
                                const SizedBox(width: 6),
                                Text(
                                  item.voteAverage.toStringAsFixed(1),
                                  style: const TextStyle(
                                    fontWeight: FontWeight.bold,
                                    fontSize: 16,
                                    color: Colors.white,
                                  ),
                                ),
                                const SizedBox(width: 4),
                                Text(
                                  '/ 10 (${item.voteCount} votes)',
                                  style: const TextStyle(
                                    color: AppColors.textMuted,
                                    fontSize: 12,
                                  ),
                                ),
                              ],
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 20),

                  // Barre des boutons d''action rapide
                  Container(
                    padding: const EdgeInsets.symmetric(vertical: 12, horizontal: 8),
                    decoration: BoxDecoration(
                      color: AppColors.surface,
                      borderRadius: BorderRadius.circular(AppConstants.borderRadiusMedium),
                      border: Border.all(color: AppColors.cardBorder),
                    ),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceAround,
                      children: [
                        _buildActionButton(
                          icon: inWatchlist ? Icons.bookmark_added_rounded : Icons.bookmark_add_outlined,
                          label: 'À regarder',
                          isActive: inWatchlist,
                          activeColor: AppColors.primaryLight,
                          onTap: () {
                            watchlistProvider.toggleWatchlist(item);
                            ScaffoldMessenger.of(context).showSnackBar(
                              SnackBar(
                                content: Text(
                                  inWatchlist
                                      ? 'Retiré de votre liste À regarder.'
                                      : 'Ajouté à votre liste À regarder !',
                                ),
                                duration: const Duration(seconds: 2),
                              ),
                            );
                          },
                        ),
                        _buildActionButton(
                          icon: isWatching ? Icons.play_circle_filled_rounded : Icons.play_circle_outline_rounded,
                          label: 'En cours',
                          isActive: isWatching,
                          activeColor: AppColors.accent,
                          onTap: () {
                            watchlistProvider.toggleWatching(item);
                            ScaffoldMessenger.of(context).showSnackBar(
                              SnackBar(
                                content: Text(
                                  isWatching
                                      ? 'Retiré de vos visionnages en cours.'
                                      : '« ${item.title} » ajouté à En cours !',
                                ),
                                duration: const Duration(seconds: 2),
                              ),
                            );
                          },
                        ),
                        _buildActionButton(
                          icon: isWatched ? Icons.check_circle_rounded : Icons.check_circle_outline_rounded,
                          label: isWatched ? 'Déjà vu' : 'Marquer vu',
                          isActive: isWatched,
                          activeColor: AppColors.success,
                          onTap: () {
                            if (isWatched) {
                              watchlistProvider.removeFromWatched(item.tmdbId, item.mediaType);
                            } else {
                              watchlistProvider.markAsWatched(item);
                              ScaffoldMessenger.of(context).showSnackBar(
                                SnackBar(
                                  content: Text('« ${item.title} » marqué comme vu !'),
                                  duration: const Duration(seconds: 2),
                                ),
                              );
                            }
                          },
                        ),
                        _buildActionButton(
                          icon: Icons.star_rate_rounded,
                          label: personalRating != null
                              ? '${personalRating.score.toStringAsFixed(1)} / 10'
                              : 'Noter',
                          isActive: personalRating != null,
                          activeColor: AppColors.rating,
                          onTap: () => _showRatingDialog(context, watchlistProvider, personalRating?.score),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 24),

                  // Genres
                  if (item.genres.isNotEmpty) ...[
                    Text(
                      'Genres',
                      style: Theme.of(context).textTheme.titleMedium?.copyWith(
                            fontWeight: FontWeight.bold,
                          ),
                    ),
                    const SizedBox(height: 10),
                    Wrap(
                      spacing: 8,
                      runSpacing: 8,
                      children: item.genres.map((genre) {
                        return Container(
                          padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 6),
                          decoration: BoxDecoration(
                            color: AppColors.surfaceVariant,
                            borderRadius: BorderRadius.circular(20),
                            border: Border.all(color: AppColors.cardBorder),
                          ),
                          child: Text(
                            genre,
                            style: const TextStyle(
                              color: AppColors.textSecondary,
                              fontSize: 12,
                              fontWeight: FontWeight.w500,
                            ),
                          ),
                        );
                      }).toList(),
                    ),
                    const SizedBox(height: 24),
                  ],

                  // Synopsis / Description
                  Text(
                    'Synopsis',
                    style: Theme.of(context).textTheme.titleMedium?.copyWith(
                          fontWeight: FontWeight.bold,
                        ),
                  ),
                  const SizedBox(height: 10),
                  Text(
                    (item.overview != null && item.overview!.isNotEmpty)
                        ? item.overview!
                        : 'Aucune description disponible pour ce contenu.',
                    style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                          color: AppColors.textSecondary,
                          height: 1.6,
                        ),
                  ),
                  const SizedBox(height: 40),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildBadge(String text, {Color? color}) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
      decoration: BoxDecoration(
        color: (color ?? AppColors.surfaceLight).withValues(alpha: 0.25),
        borderRadius: BorderRadius.circular(6),
        border: Border.all(
          color: (color ?? AppColors.cardBorder).withValues(alpha: 0.6),
        ),
      ),
      child: Text(
        text,
        style: TextStyle(
          color: color ?? AppColors.textSecondary,
          fontSize: 11,
          fontWeight: FontWeight.w600,
        ),
      ),
    );
  }

  Widget _buildActionButton({
    required IconData icon,
    required String label,
    required bool isActive,
    required Color activeColor,
    required VoidCallback onTap,
  }) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(10),
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(
              icon,
              color: isActive ? activeColor : AppColors.textMuted,
              size: 24,
            ),
            const SizedBox(height: 4),
            Text(
              label,
              style: TextStyle(
                color: isActive ? activeColor : AppColors.textSecondary,
                fontSize: 11,
                fontWeight: isActive ? FontWeight.bold : FontWeight.normal,
              ),
            ),
          ],
        ),
      ),
    );
  }

  void _showRatingDialog(
    BuildContext context,
    WatchlistProvider provider,
    double? existingRating,
  ) {
    double currentScore = existingRating ?? 8.0;
    final commentController = TextEditingController(
      text: provider.getPersonalRating(widget.item.tmdbId, widget.item.mediaType)?.comment ?? '',
    );

    showDialog(
      context: context,
      builder: (ctx) {
        return StatefulBuilder(
          builder: (context, setDialogState) {
            return AlertDialog(
              backgroundColor: AppColors.surface,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(AppConstants.borderRadiusMedium),
                side: const BorderSide(color: AppColors.cardBorder),
              ),
              title: Row(
                children: [
                  const Icon(Icons.star_rounded, color: AppColors.rating, size: 28),
                  const SizedBox(width: 8),
                  Expanded(
                    child: Text(
                      'Noter ${widget.item.title}',
                      style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                    ),
                  ),
                ],
              ),
              content: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text(
                    '${currentScore.toStringAsFixed(1)} / 10',
                    style: const TextStyle(
                      fontSize: 32,
                      fontWeight: FontWeight.w800,
                      color: AppColors.rating,
                    ),
                  ),
                  const SizedBox(height: 12),
                  SliderTheme(
                    data: SliderTheme.of(context).copyWith(
                      activeTrackColor: AppColors.primary,
                      inactiveTrackColor: AppColors.surfaceLight,
                      thumbColor: AppColors.rating,
                      overlayColor: AppColors.rating.withValues(alpha: 0.2),
                    ),
                    child: Slider(
                      value: currentScore,
                      min: 1.0,
                      max: 10.0,
                      divisions: 18,
                      label: currentScore.toStringAsFixed(1),
                      onChanged: (val) {
                        setDialogState(() {
                          currentScore = val;
                        });
                      },
                    ),
                  ),
                  const SizedBox(height: 12),
                  TextField(
                    controller: commentController,
                    maxLines: 2,
                    decoration: const InputDecoration(
                      hintText: 'Ajouter un commentaire ou avis...',
                      filled: true,
                    ),
                  ),
                ],
              ),
              actions: [
                TextButton(
                  onPressed: () => Navigator.pop(ctx),
                  child: const Text('Annuler', style: TextStyle(color: AppColors.textMuted)),
                ),
                ElevatedButton(
                  onPressed: () {
                    provider.rateMedia(
                      widget.item.tmdbId,
                      widget.item.mediaType,
                      currentScore,
                      comment: commentController.text.trim().isNotEmpty
                          ? commentController.text.trim()
                          : null,
                    );
                    Navigator.pop(ctx);
                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(
                        content: Text('Note de ${currentScore.toStringAsFixed(1)}/10 enregistrée !'),
                        backgroundColor: AppColors.success,
                      ),
                    );
                  },
                  child: const Text('Enregistrer'),
                ),
              ],
            );
          },
        );
      },
    );
  }
}
