import 'package:firebase_auth/firebase_auth.dart' as fb;
import '../../core/network/api_client.dart';
import '../../models/user.dart';
import '../user_repository.dart';

class FirebaseUserRepository implements UserRepository {
  final fb.FirebaseAuth _auth;
  final ApiClient? apiClient;

  FirebaseUserRepository({
    fb.FirebaseAuth? auth,
    this.apiClient,
  }) : _auth = auth ?? fb.FirebaseAuth.instance;

  Future<void> _syncApiToken(fb.User? fbUser) async {
    if (apiClient == null) return;
    if (fbUser == null) {
      apiClient!.clearAuthToken();
      return;
    }
    try {
      final token = await fbUser.getIdToken();
      if (token != null && token.isNotEmpty) {
        apiClient!.setAuthToken(token);
      }
    } catch (_) {}
  }

  @override
  Future<User?> getCurrentUser() async {
    final fbUser = _auth.currentUser;
    if (fbUser == null) {
      apiClient?.clearAuthToken();
      return null;
    }
    await _syncApiToken(fbUser);

    return User(
      id: fbUser.uid.hashCode,
      name: fbUser.displayName ?? 'Utilisateur CinéTrack',
      email: fbUser.email ?? '',
      avatarUrl: fbUser.photoURL,
      createdAt: fbUser.metadata.creationTime,
    );
  }

  @override
  Future<User> login(String email, String password) async {
    try {
      final credential = await _auth.signInWithEmailAndPassword(
        email: email.trim(),
        password: password,
      );
      final fbUser = credential.user;
      if (fbUser == null) {
        throw Exception('Impossible de récupérer les informations de connexion.');
      }
      return (await getCurrentUser()) ??
          User(
            id: fbUser.uid.hashCode,
            name: fbUser.displayName ?? 'Utilisateur CinéTrack',
            email: fbUser.email ?? email.trim(),
            createdAt: fbUser.metadata.creationTime,
          );
    } on fb.FirebaseAuthException catch (e) {
      throw Exception(_mapFirebaseAuthError(e.code));
    }
  }

  @override
  Future<User> register(String name, String email, String password) async {
    try {
      final credential = await _auth.createUserWithEmailAndPassword(
        email: email.trim(),
        password: password,
      );
      final fbUser = credential.user;
      if (fbUser == null) {
        throw Exception('Impossible de créer le compte utilisateur.');
      }

      final cleanName = name.trim();
      await fbUser.updateDisplayName(cleanName);
      await fbUser.reload();
      await _syncApiToken(_auth.currentUser ?? fbUser);

      return User(
        id: fbUser.uid.hashCode,
        name: cleanName,
        email: email.trim(),
        createdAt: fbUser.metadata.creationTime ?? DateTime.now(),
      );
    } on fb.FirebaseAuthException catch (e) {
      throw Exception(_mapFirebaseAuthError(e.code));
    }
  }

  @override
  Future<User> updateProfile(User user) async {
    final fbUser = _auth.currentUser;
    if (fbUser == null) {
      throw Exception('Aucun utilisateur connecté.');
    }

    await fbUser.updateDisplayName(user.name);
    await fbUser.reload();
    await _syncApiToken(_auth.currentUser ?? fbUser);
    return user;
  }

  @override
  Future<void> logout() async {
    apiClient?.clearAuthToken();
    await _auth.signOut();
  }

  String _mapFirebaseAuthError(String code) {
    switch (code) {
      case 'invalid-email':
        return 'Adresse e-mail invalide.';
      case 'user-disabled':
        return 'Ce compte a été désactivé.';
      case 'user-not-found':
      case 'wrong-password':
      case 'invalid-credential':
        return 'E-mail ou mot de passe incorrect.';
      case 'email-already-in-use':
        return 'Cette adresse e-mail est déjà utilisée.';
      case 'weak-password':
        return 'Le mot de passe est trop faible (6 caractères minimum).';
      case 'too-many-requests':
        return 'Trop de tentatives. Veuillez réessayer dans quelques minutes.';
      case 'network-request-failed':
        return 'Erreur réseau. Vérifiez votre connexion Internet.';
      default:
        return 'Erreur d''authentification Firebase ($code).';
    }
  }
}