import 'dart:io';
import 'dart:convert';
import 'dart:ui' as ui;
import 'package:crucigramas/services/dictionary_repository.dart';
import 'package:crucigramas/services/game_state_provider.dart';
import 'package:crucigramas/theme/editorial_theme.dart';
import 'package:crucigramas/views/home/home_screen.dart';
import 'package:crucigramas/views/shop/shop_screen.dart';
import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:provider/provider.dart';
import 'package:shared_preferences/shared_preferences.dart';
// Google Fonts exposes this client specifically for deterministic font tests.
// ignore: implementation_imports
import 'package:google_fonts/src/google_fonts_base.dart' as font_loader;
// ignore: depend_on_referenced_packages
import 'package:http/http.dart' as http;
// ignore: depend_on_referenced_packages
import 'package:http/testing.dart';

Future<void> savePreview(WidgetTester tester, String name) async {
  await tester.runAsync(() async {
    final boundary = tester.renderObject<RenderRepaintBoundary>(
      find.byType(RepaintBoundary).first,
    );
    final image = await boundary.toImage(pixelRatio: 2);
    final data = await image.toByteData(format: ui.ImageByteFormat.png);
    Directory('verification').createSync(recursive: true);
    await File(
      'verification/$name.png',
    ).writeAsBytes(data!.buffer.asUint8List());
    image.dispose();
  });
}

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();
  setUpAll(() async {
    await DictionaryRepository().loadDictionary();
    final fontCache = Directory('build/editorial-font-cache')
      ..createSync(recursive: true);
    TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger
        .setMockMethodCallHandler(
          const MethodChannel('plugins.flutter.io/path_provider'),
          (_) async => fontCache.absolute.path,
        );
    final fonts = Directory('verification/fonts');
    if (fonts.existsSync()) {
      final manifest =
          jsonDecode(
                File('verification/fonts/manifest.json').readAsStringSync(),
              )
              as Map<String, dynamic>;
      font_loader.httpClient = MockClient((request) async {
        final hash = request.url.pathSegments.last.replaceAll('.ttf', '');
        final name = manifest[hash];
        if (name == null) throw StateError('Missing font fixture: $hash');
        return http.Response.bytes(
          File('verification/fonts/$name').readAsBytesSync(),
          200,
        );
      });
      for (final file in fonts.listSync().whereType<File>()) {
        final name = file.uri.pathSegments.last.replaceAll('.ttf', '');
        final fontName = name.replaceAll('_400', '_regular');
        await (FontLoader(fontName)..addFont(
              Future.value(ByteData.sublistView(file.readAsBytesSync())),
            ))
            .load();
      }
    }
    await (FontLoader(
      'MaterialIcons',
    )..addFont(rootBundle.load('fonts/MaterialIcons-Regular.otf'))).load();
  });

  testWidgets('home and shelves adapt, swipe, buy and equip at phone widths', (
    tester,
  ) async {
    SharedPreferences.setMockInitialValues({
      'has_saved_draft': true,
      'draft_title': 'Crucigrama Media',
      'sound_enabled': false,
      'coins': 220,
    });
    final state = GameStateProvider();
    await state.ready;
    for (final width in [320.0, 360.0, 430.0]) {
      await tester.binding.setSurfaceSize(Size(width, 800));
      await tester.pumpWidget(
        ChangeNotifierProvider.value(
          value: state,
          child: MaterialApp(
            theme: EditorialTheme.theme,
            home: const HomeScreen(),
          ),
        ),
      );
      await tester.pumpAndSettle();
      if (width == 360) await savePreview(tester, 'home-redesign');
      for (final title in [
        'EL CRUCIGRAMISTA',
        'Partida rápida',
        'Crucigrama del Día',
        'Elige tamaño, dificultad y colección',
      ]) {
        final finder = find.text(title);
        expect(finder, findsOneWidget);
        final paragraph = tester.renderObject<RenderParagraph>(finder);
        expect(
          paragraph.didExceedMaxLines,
          isFalse,
          reason: '$title at $width',
        );
      }
      final challenge = find.byKey(const ValueKey('daily-challenge-card'));
      await tester.ensureVisible(challenge);
      await tester.pumpAndSettle();
      if (width == 360) await savePreview(tester, 'challenge-redesign');
      expect(tester.getSize(challenge).height, lessThan(200));
      expect(find.text('RETO DEL DÍA'), findsOneWidget);
      expect(find.text('JUGAR ETAPA 1/3 · HISTORIA'), findsNothing);
      expect(tester.takeException(), isNull);
      await tester.pumpWidget(const SizedBox.shrink());
    }
    await state.flushPendingChanges();
    state.dispose();
    await tester.binding.setSurfaceSize(null);
    {
      SharedPreferences.setMockInitialValues({
        'coins': 1000,
        'sound_enabled': false,
      });
      final state = GameStateProvider();
      await state.ready;
      await tester.binding.setSurfaceSize(const Size(320, 800));
      await tester.pumpWidget(
        ChangeNotifierProvider.value(
          value: state,
          child: MaterialApp(
            theme: EditorialTheme.theme,
            builder: (context, child) => MediaQuery(
              data: MediaQuery.of(
                context,
              ).copyWith(textScaler: TextScaler.linear(1.3)),
              child: child!,
            ),
            home: const ShopScreen(),
          ),
        ),
      );
      await tester.pumpAndSettle();
      final shelf = find
          .byWidgetPredicate(
            (widget) =>
                widget is ListView && widget.scrollDirection == Axis.horizontal,
          )
          .first;
      await tester.ensureVisible(shelf);
      await tester.pumpAndSettle();
      await savePreview(tester, 'shop-shelves-redesign');
      await tester.drag(shelf, const Offset(-160, 0));
      await tester.pumpAndSettle();
      final sepia = find.text('Edición Sepia 1920');
      await tester.ensureVisible(sepia);
      await tester.pumpAndSettle();
      await tester.tap(sepia);
      await tester.pumpAndSettle();
      expect(state.activeThemeId, 'theme_sepia_1920');
      expect(state.coins, 750);
      expect(tester.takeException(), isNull);
      for (final category in [
        'Fuentes',
        'Dossiers',
        'Títulos',
        'Plumas',
        'Bóveda',
      ]) {
        final filter = find.text(category);
        expect(filter, findsOneWidget);
        await tester.ensureVisible(filter);
        await tester.tap(filter);
        await tester.pumpAndSettle();
        expect(tester.takeException(), isNull, reason: category);
      }
      await tester.pumpWidget(const SizedBox.shrink());
      await state.flushPendingChanges();
      state.dispose();
      await tester.binding.setSurfaceSize(null);
    }
  });
}
