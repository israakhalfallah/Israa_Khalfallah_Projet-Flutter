# CinéTrack

Application mobile et web développée avec **Flutter** pour découvrir des films et séries, gérer ses listes personnelles (**Favoris**, **À voir**, **En cours**, **Vus**), attribuer des notes/avis et consulter ses statistiques.

## Fonctionnalités principales

- **Authentification Firebase** : inscription, connexion, gestion de session persistante et déconnexion.
- **Accueil & Découverte** : tendances du moment, films populaires, séries populaires et films les mieux notés (affiches TMDB).
- **Recherche & Filtrage** : recherche par titre, genre ou résumé, avec filtre *Tous / Films / Séries*.
- **Détails & Suivi** : fiche complète (synopsis, note publique, durée/saisons) et ajout vers *Favoris*, *À regarder*, *En cours*, *Déjà vu* et notation personnelle (1 à 10) avec commentaire.
- **Ma Liste** : suivi des 4 catégories (*Favoris*, *À voir*, *En cours*, *Vus*) avec changement de statut et suppression.
- **Statistiques & Profil** : compteurs personnels, graphique de répartition Films/Séries, modification du profil et bascule **Thème sombre / Thème clair**.

## Architecture du projet (`lib/`)

```text
lib/
├── core/           # Thème (sombre/clair), routage, validateurs, client HTTP
├── features/       # Écrans et Providers (auth, home, search, details, watchlist, statistics, profile)
├── models/         # Modèles de données (Movie, TvShow, User, WatchlistItem, Favorite, WatchedHistory, Rating)
├── repositories/   # Interfaces abstraites + implémentations (firebase, rest, mock) et RepositoryFactory
└── shared/         # Widgets réutilisables (HeroBanner, MediaCard, SectionHeader)
```

## Liaison avec le backend SOA (Spring Boot + MySQL)

- L'authentification est gérée par **Firebase Authentication**.
- Les actions de suivi (*À voir*, *En cours*, *Vus*, *Favoris*, *Notes/Avis*) communiquent via HTTP/JSON (`ApiClient`) avec l'API REST Spring Boot (`cinema-infinity`, port `8081`) :
  - `GET /api/films?statut=avoir|encours|vu`
  - `POST /api/films`, `PUT /api/films/{id}`, `DELETE /api/films/{id}`
  - `POST /api/avis`

## Lancer le projet

1. Démarrer **MySQL** (XAMPP) et le backend Spring Boot **`cinema-infinity`** sur le port `8081`.
2. Installer les dépendances Flutter et lancer l'application :

```bash
cd my_app
flutter pub get
flutter run -d chrome
```

3. Exécuter les tests automatisés :

```bash
flutter test
```