import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mobile/core/utils/validators.dart';
import 'package:mobile/features/auth/providers/auth_provider.dart';
import 'package:mobile/features/auth/screens/login_screen.dart';
import 'package:mobile/repositories/mock/mock_user_repository.dart';
import 'package:provider/provider.dart';

void main() {
  group('Tests Authentification et Formulaires', () {
    test('Validators e-mail', () {
      expect(Validators.email(''), isNotNull);
      expect(Validators.email('invalide'), isNotNull);
      expect(Validators.email('test@cinetrack'), isNotNull);
      expect(Validators.email('etudiant@universite.fr'), isNull);
    });

    test('Validators mot de passe et confirmation', () {
      expect(Validators.password('12345'), isNotNull);
      expect(Validators.password('123456'), isNull);
      expect(Validators.confirmPassword('secret1', 'secret2'), isNotNull);
      expect(Validators.confirmPassword('secret1', 'secret1'), isNull);
    });

    test('AuthProvider login et logout', () async {
      final mockRepo = MockUserRepository();
      final authProvider = AuthProvider(userRepository: mockRepo);

      // Statut initial
      await authProvider.checkAuthStatus();
      expect(authProvider.isAuthenticated, true);

      // Déconnexion
      await authProvider.logout();
      expect(authProvider.isAuthenticated, false);
      expect(authProvider.user, isNull);

      // Connexion erronée
      final failure = await authProvider.login('invalide', '123456');
      expect(failure, false);
      expect(authProvider.errorMessage, isNotNull);

      // Connexion réussie
      final success = await authProvider.login('jean@cinetrack.fr', 'secret123');
      expect(success, true);
      expect(authProvider.isAuthenticated, true);
    });

    testWidgets('LoginScreen affichage des champs et validation', (WidgetTester tester) async {
      final authProvider = AuthProvider(userRepository: MockUserRepository());

      await tester.pumpWidget(
        MaterialApp(
          home: ChangeNotifierProvider.value(
            value: authProvider,
            child: const LoginScreen(),
          ),
        ),
      );

      expect(find.text('Connexion'), findsOneWidget);
      expect(find.text('Adresse e-mail'), findsOneWidget);
      expect(find.text('Mot de passe'), findsOneWidget);
      expect(find.text('Se connecter'), findsOneWidget);
      expect(find.text('S''inscrire'), findsOneWidget);
    });
  });
}
