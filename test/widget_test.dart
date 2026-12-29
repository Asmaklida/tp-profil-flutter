import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:profile_exercice/main.dart';

void main() {
  testWidgets('Le profil affiche les tags et les boutons Like / Follow',
      (WidgetTester tester) async {
    await tester.pumpWidget(const ProfileApp());

    expect(find.text('Nom du profil'), findsOneWidget);
    expect(find.byType(Stack), findsWidgets);
    expect(find.byType(Positioned), findsWidgets);
    expect(find.byType(Wrap), findsOneWidget);
    expect(find.text('Flutter'), findsOneWidget);
    expect(find.text('Dart'), findsOneWidget);
    expect(find.text('UI/UX'), findsOneWidget);
    expect(find.text('Like'), findsOneWidget);
    expect(find.text('+ Follow'), findsOneWidget);
  });

  testWidgets('Like et Follow mettent à jour l’état avec setState()',
      (WidgetTester tester) async {
    await tester.pumpWidget(const ProfileApp());

    // État initial
    expect(find.byIcon(Icons.favorite_border), findsOneWidget);
    expect(find.byIcon(Icons.add), findsOneWidget);

    // Cliquer sur Like
    await tester.tap(find.text('Like'));
    await tester.pump();
    expect(find.byIcon(Icons.favorite), findsOneWidget);

    // Cliquer à nouveau sur Like
    await tester.tap(find.text('Like'));
    await tester.pump();
    expect(find.byIcon(Icons.favorite_border), findsOneWidget);

    // Cliquer sur Follow
    await tester.tap(find.text('+ Follow'));
    await tester.pump();
    expect(find.text('Following'), findsOneWidget);
    expect(find.byIcon(Icons.check), findsOneWidget);

    // Se désabonner
    await tester.tap(find.text('Following'));
    await tester.pump();
    expect(find.text('+ Follow'), findsOneWidget);
  });
}
