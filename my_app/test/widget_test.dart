import 'package:flutter_test/flutter_test.dart';
import 'package:mobile/app.dart';
import 'package:mobile/core/network/api_config.dart';
import 'package:mobile/core/routing/app_router.dart';

void main() {
  testWidgets('Vérification du chargement de CineTrackApp et de la barre de navigation', (WidgetTester tester) async {
    final previousMockMode = ApiConfig.useMockData;
    ApiConfig.setMockMode(true);
    addTearDown(() => ApiConfig.setMockMode(previousMockMode));

    await tester.pumpWidget(const CineTrackApp(initialRoute: AppRoutes.main));
    await tester.pumpAndSettle();

    // Vérifie que les libellés de la barre de navigation sont présents
    expect(find.text('Accueil'), findsWidgets);
    expect(find.text('Recherche'), findsOneWidget);
    expect(find.text('Ma liste'), findsOneWidget);
    expect(find.text('Statistiques'), findsOneWidget);
    expect(find.text('Profil'), findsOneWidget);
  });
}
