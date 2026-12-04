import '../../models/user.dart';
import '../user_repository.dart';

class MockUserRepository implements UserRepository {
  User? _currentUser = User(
    id: 1,
    name: 'Alexandre Dupont',
    email: 'alexandre.dupont@cinetrack.fr',
    avatarUrl: 'https://images.unsplash.com/photo-1535713875002-d1d0cf377fde?w=200',
    createdAt: DateTime.now().subtract(const Duration(days: 90)),
  );

  @override
  Future<User?> getCurrentUser() async {
    return _currentUser;
  }

  @override
  Future<User> login(String email, String password) async {
    if (email.trim().isEmpty || password.trim().isEmpty) {
      throw Exception('Veuillez renseigner votre email et mot de passe.');
    }
    if (!email.contains('@')) {
      throw Exception('Format d''email invalide.');
    }
    if (password.length < 6) {
      throw Exception('Le mot de passe doit comporter au moins 6 caractères.');
    }

    _currentUser = User(
      id: 1,
      name: email.split('@').first.replaceAll('.', ' ').toUpperCase(),
      email: email,
      avatarUrl: 'https://images.unsplash.com/photo-1535713875002-d1d0cf377fde?w=200',
      createdAt: DateTime.now(),
    );
    return _currentUser!;
  }

  @override
  Future<User> register(String name, String email, String password) async {
    if (name.trim().isEmpty) {
      throw Exception('Le nom complet est obligatoire.');
    }
    if (!email.contains('@')) {
      throw Exception('Format d''email invalide.');
    }
    if (password.length < 6) {
      throw Exception('Le mot de passe doit comporter au moins 6 caractères.');
    }

    _currentUser = User(
      id: DateTime.now().millisecondsSinceEpoch,
      name: name,
      email: email,
      avatarUrl: 'https://images.unsplash.com/photo-1535713875002-d1d0cf377fde?w=200',
      createdAt: DateTime.now(),
    );
    return _currentUser!;
  }

  @override
  Future<User> updateProfile(User user) async {
    _currentUser = user;
    return _currentUser!;
  }

  @override
  Future<void> logout() async {
    _currentUser = null;
  }
}
