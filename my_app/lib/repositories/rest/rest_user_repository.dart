import '../../core/network/api_client.dart';
import '../../core/network/api_config.dart';
import '../../models/user.dart';
import '../user_repository.dart';

class RestUserRepository implements UserRepository {
  final ApiClient apiClient;

  RestUserRepository({required this.apiClient});

  // ─── PROFIL COURANT ──────────────────────────────────────────────────────
  @override
  Future<User?> getCurrentUser() async {
    try {
      final response = await apiClient.get(ApiConfig.authProfile);
      if (response != null && response is Map<String, dynamic>) {
        return _utilisateurFromJson(response);
      }
    } catch (_) {}
    return null;
  }

  // ─── CONNEXION ───────────────────────────────────────────────────────────
  // Spring Boot attend : { "email": "...", "motDePasse": "..." }
  @override
  Future<User> login(String email, String password) async {
    final response = await apiClient.post(
      ApiConfig.authLogin,
      body: {
        'email': email,
        'motDePasse': password,
      },
    );

    if (response is Map<String, dynamic>) {
      if (response.containsKey('token')) {
        apiClient.setAuthToken(response['token'].toString());
      }
      if (response.containsKey('user') &&
          response['user'] is Map<String, dynamic>) {
        return _utilisateurFromJson(response['user'] as Map<String, dynamic>);
      }
      return _utilisateurFromJson(response);
    }
    throw Exception('Réponse inattendue lors de la connexion.');
  }

  // ─── INSCRIPTION ─────────────────────────────────────────────────────────
  // Spring Boot attend : { "nom": "...", "prenom": "...", "email": "...", "motDePasse": "..." }
  @override
  Future<User> register(String name, String email, String password) async {
    final parts = name.trim().split(' ');
    final prenom = parts.isNotEmpty ? parts.first : name;
    final nom = parts.length > 1 ? parts.sublist(1).join(' ') : prenom;

    final response = await apiClient.post(
      ApiConfig.authRegister,
      body: {
        'nom': nom,
        'prenom': prenom,
        'email': email,
        'motDePasse': password,
      },
    );

    if (response is Map<String, dynamic>) {
      if (response.containsKey('token')) {
        apiClient.setAuthToken(response['token'].toString());
      }
      if (response.containsKey('user') &&
          response['user'] is Map<String, dynamic>) {
        return _utilisateurFromJson(response['user'] as Map<String, dynamic>);
      }
      return _utilisateurFromJson(response);
    }
    throw Exception('Réponse inattendue lors de l''inscription.');
  }

  // ─── MISE A JOUR DU PROFIL ───────────────────────────────────────────────
  @override
  Future<User> updateProfile(User user) async {
    final response = await apiClient.put(
      ApiConfig.authProfile,
      body: user.toJson(),
    );
    if (response is Map<String, dynamic>) {
      return _utilisateurFromJson(response);
    }
    return user;
  }

  // ─── DÉCONNEXION ─────────────────────────────────────────────────────────
  @override
  Future<void> logout() async {
    apiClient.clearAuthToken();
  }

  // ─── HELPER ───────────────────────────────────────────────────────────────
  // Spring Boot renvoie { "id": 1, "nom": "Khalfallah", "prenom": "Elyes", "email": "..." }
  User _utilisateurFromJson(Map<String, dynamic> json) {
    final nom    = json['nom']?.toString()    ?? '';
    final prenom = json['prenom']?.toString() ?? '';
    final fullName = prenom.isNotEmpty ? '$prenom $nom' : nom;

    return User(
      id: (json['id'] as num?)?.toInt() ?? 0,  // Spring renvoie un entier
      name: fullName.isEmpty ? (json['name']?.toString() ?? '') : fullName,
      email: json['email']?.toString() ?? '',
      avatarUrl: null,
      createdAt: DateTime.now(),
    );
  }
}
