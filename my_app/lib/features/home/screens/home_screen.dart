import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../../core/constants/app_colors.dart';
import '../../../core/constants/app_constants.dart';
import '../../../shared/widgets/hero_banner.dart';
import '../../../shared/widgets/media_card.dart';
import '../../../shared/widgets/section_header.dart';
import '../../auth/providers/auth_provider.dart';
import '../providers/media_provider.dart';

class HomeScreen extends StatefulWidget {
  final ValueChanged<int>? onNavigateTab;

  const HomeScreen({
    super.key,
    this.onNavigateTab,
  });

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      final mediaProvider = context.read<MediaProvider>();
      if (mediaProvider.trending.isEmpty) {
        mediaProvider.loadHomeData();
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    final mediaProvider = context.watch<MediaProvider>();
    final authProvider = context.watch<AuthProvider>();
    final userName = authProvider.user?.name ?? 'Cinéphile';

    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        title: Row(
          children: [
            Container(
              padding: const EdgeInsets.all(7),
              decoration: BoxDecoration(
                gradient: AppColors.primaryGradient,
                borderRadius: BorderRadius.circular(10),
              ),
              child: const Icon(Icons.movie_filter_rounded, color: Colors.white, size: 20),
            ),
            const SizedBox(width: 10),
            Text(
              AppConstants.appName,
              style: const TextStyle(fontWeight: FontWeight.w800, letterSpacing: 0.5),
            ),
          ],
        ),
        actions: [
          IconButton(
            tooltip: 'Notifications',
            icon: const Icon(Icons.notifications_none_rounded),
            onPressed: () {
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(
                  content: Text('Aucune nouvelle notification pour le moment.'),
                  duration: Duration(seconds: 2),
                ),
              );
            },
          ),
        ],
      ),
      body: RefreshIndicator(
        onRefresh: () => mediaProvider.loadHomeData(),
        color: AppColors.primaryLight,
        backgroundColor: AppColors.surface,
        child: mediaProvider.isLoading && mediaProvider.trending.isEmpty
            ? const Center(
                child: CircularProgressIndicator(
                  color: AppColors.primaryLight,
                ),
              )
            : mediaProvider.errorMessage != null
                ? _buildErrorView(mediaProvider)
                : SingleChildScrollView(
                    physics: const AlwaysScrollableScrollPhysics(),
                    padding: const EdgeInsets.only(bottom: 24),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        // Message de bienvenue
                        Padding(
                          padding: const EdgeInsets.fromLTRB(16, 12, 16, 4),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                'Bonjour, $userName 👋',
                                style: Theme.of(context).textTheme.titleLarge?.copyWith(
                                      fontWeight: FontWeight.bold,
                                      fontSize: 22,
                                    ),
                              ),
                              const SizedBox(height: 4),
                              Text(
                                'Que souhaitez-vous regarder aujourd''hui ?',
                                style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                                      color: AppColors.textSecondary,
                                    ),
                              ),
                            ],
                          ),
                        ),

                        // Fausse barre de recherche (cliquable, renvoie vers l''onglet Recherche)
                        Padding(
                          padding: const EdgeInsets.fromLTRB(16, 14, 16, 10),
                          child: InkWell(
                            onTap: () {
                              if (widget.onNavigateTab != null) {
                                widget.onNavigateTab!(1); // index 1 = Recherche
                              }
                            },
                            borderRadius: BorderRadius.circular(AppConstants.borderRadiusMedium),
                            child: Container(
                              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 13),
                              decoration: BoxDecoration(
                                color: AppColors.surfaceVariant,
                                borderRadius: BorderRadius.circular(AppConstants.borderRadiusMedium),
                                border: Border.all(color: AppColors.cardBorder),
                              ),
                              child: Row(
                                children: [
                                  const Icon(Icons.search_rounded, color: AppColors.textMuted, size: 22),
                                  const SizedBox(width: 12),
                                  Text(
                                    'Rechercher un film, une série...',
                                    style: TextStyle(color: AppColors.textMuted, fontSize: 14),
                                  ),
                                  const Spacer(),
                                  Container(
                                    padding: const EdgeInsets.all(4),
                                    decoration: BoxDecoration(
                                      color: AppColors.surfaceLight,
                                      borderRadius: BorderRadius.circular(6),
                                    ),
                                    child: const Icon(Icons.tune_rounded, color: AppColors.primaryLight, size: 16),
                                  ),
                                ],
                              ),
                            ),
                          ),
                        ),

                        // Bannière en vedette (Hero Banner)
                        if (mediaProvider.heroTrendingItem != null)
                          HeroBanner(item: mediaProvider.heroTrendingItem!),

                        // 1. Tendances du moment
                        if (mediaProvider.trending.isNotEmpty) ...[
                          const SectionHeader(title: 'Tendances du moment'),
                          SizedBox(
                            height: 255,
                            child: ListView.builder(
                              scrollDirection: Axis.horizontal,
                              padding: const EdgeInsets.symmetric(horizontal: 16),
                              itemCount: mediaProvider.trending.length,
                              itemBuilder: (context, index) {
                                return MediaCard(item: mediaProvider.trending[index]);
                              },
                            ),
                          ),
                        ],

                        // 2. Films populaires
                        if (mediaProvider.popularMovies.isNotEmpty) ...[
                          const SectionHeader(title: 'Films populaires'),
                          SizedBox(
                            height: 255,
                            child: ListView.builder(
                              scrollDirection: Axis.horizontal,
                              padding: const EdgeInsets.symmetric(horizontal: 16),
                              itemCount: mediaProvider.popularMovies.length,
                              itemBuilder: (context, index) {
                                return MediaCard(item: mediaProvider.popularMovies[index]);
                              },
                            ),
                          ),
                        ],

                        // 3. Séries populaires
                        if (mediaProvider.popularTvShows.isNotEmpty) ...[
                          const SectionHeader(title: 'Séries populaires'),
                          SizedBox(
                            height: 255,
                            child: ListView.builder(
                              scrollDirection: Axis.horizontal,
                              padding: const EdgeInsets.symmetric(horizontal: 16),
                              itemCount: mediaProvider.popularTvShows.length,
                              itemBuilder: (context, index) {
                                return MediaCard(item: mediaProvider.popularTvShows[index]);
                              },
                            ),
                          ),
                        ],

                        // 4. Films les mieux notés
                        if (mediaProvider.topRatedMovies.isNotEmpty) ...[
                          const SectionHeader(title: 'Films les mieux notés'),
                          SizedBox(
                            height: 255,
                            child: ListView.builder(
                              scrollDirection: Axis.horizontal,
                              padding: const EdgeInsets.symmetric(horizontal: 16),
                              itemCount: mediaProvider.topRatedMovies.length,
                              itemBuilder: (context, index) {
                                return MediaCard(item: mediaProvider.topRatedMovies[index]);
                              },
                            ),
                          ),
                        ],
                      ],
                    ),
                  ),
      ),
    );
  }

  Widget _buildErrorView(MediaProvider provider) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(24.0),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Icon(Icons.error_outline_rounded, color: AppColors.error, size: 50),
            const SizedBox(height: 16),
            Text(
              'Erreur de chargement',
              style: Theme.of(context).textTheme.titleLarge,
            ),
            const SizedBox(height: 8),
            Text(
              provider.errorMessage ?? 'Une erreur est survenue.',
              textAlign: TextAlign.center,
              style: Theme.of(context).textTheme.bodyMedium,
            ),
            const SizedBox(height: 20),
            ElevatedButton.icon(
              onPressed: () => provider.loadHomeData(),
              icon: const Icon(Icons.refresh_rounded),
              label: const Text('Réessayer'),
            ),
          ],
        ),
      ),
    );
  }
}
