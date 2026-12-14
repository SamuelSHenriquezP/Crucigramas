import 'package:flutter_test/flutter_test.dart';
import 'package:crucigramas/main.dart';
import 'package:crucigramas/services/game_state_provider.dart';
import 'package:crucigramas/views/shop/shop_screen.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:shared_preferences/shared_preferences.dart';

void main() {
  testWidgets('CrucigramasApp smoke test', (WidgetTester tester) async {
    SharedPreferences.setMockInitialValues({});
    await tester.pumpWidget(const CrucigramasApp());
    await tester.pumpAndSettle();
    expect(find.byType(CrucigramasApp), findsOneWidget);
    expect(find.text('Partida rápida'), findsOneWidget);
  });

  testWidgets('ShopScreen renders unified editorial style and category filters', (WidgetTester tester) async {
    SharedPreferences.setMockInitialValues({});
    await tester.pumpWidget(
      ChangeNotifierProvider(
        create: (_) => GameStateProvider(),
        child: const MaterialApp(home: ShopScreen()),
      ),
    );
    await tester.pumpAndSettle();
    expect(find.text('Quiosco'), findsOneWidget);
    expect(find.text('MI EDICIÓN'), findsOneWidget);
    await tester.tap(find.text('Plumas'));
    await tester.pumpAndSettle();
    expect(find.text('Plumas y sellos'), findsOneWidget);
  });
}
