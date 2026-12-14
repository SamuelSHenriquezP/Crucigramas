import 'package:crucigramas/models/daily_event.dart';
import 'package:crucigramas/services/dictionary_repository.dart';
import 'package:crucigramas/services/game_state_provider.dart';
import 'package:crucigramas/theme/editorial_theme.dart';
import 'package:crucigramas/views/shop/shop_screen.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  setUpAll(() async {
    await DictionaryRepository().loadDictionary();
  });

  group('Daily Events & Expanded Editorial Shop Tests', () {
    test('DailyEventRepository rotates across 3, 4, 5-stage and single-hard events using real categories', () {
      final repoCategories = DictionaryRepository().getCategories().toSet();
      final countsSeen = <int>{};
      bool sawSingleHard = false;

      for (int day = 1; day <= 30; day++) {
        final dateStr = '2026-11-${day.toString().padLeft(2, '0')}';
        final ev = DailyEventRepository.forDate(dateStr);
        expect(ev.stages, isNotEmpty);
        expect(ev.rewardCoins, greaterThanOrEqualTo(250));
        countsSeen.add(ev.stages.length);
        if (ev.isSingleHardChallenge) {
          sawSingleHard = true;
          expect(ev.stages.single.difficulty, equals('avanzado'));
          expect(ev.stages.single.wordCount, greaterThanOrEqualTo(12));
        }
        for (final stage in ev.stages) {
          expect(repoCategories.contains(stage.category), isTrue,
              reason: 'Missing category ${stage.category}');
        }
      }

      expect(countsSeen.containsAll({1, 3, 4, 5}), isTrue);
      expect(sawSingleHard, isTrue);
    });

    test('startDailyEventStage tracks progress, survives draft resume, and pays final bonus once', () async {
      SharedPreferences.setMockInitialValues({
        'coins': 200,
        'sound_enabled': false,
      });
      final gameState = GameStateProvider();
      await gameState.ready;

      final event = gameState.todayDailyEvent;
      expect(gameState.dailyEventProgress, equals(0));
      expect(gameState.isDailyEventCompletedToday, isFalse);

      int expectedCoins = 200;

      for (int s = 0; s < event.stages.length; s++) {
        await gameState.startDailyEventStage();
        var board = gameState.currentBoard!;
        expect(board.category, equals(event.stages[s].category));
        expect(gameState.isDailyEventLevel, isTrue);

        // Save draft mid-game and resume on first stage to verify persistence
        if (s == 0) {
          gameState.saveLevelDraft();
          await gameState.flushPendingChanges();
          await gameState.resumeSavedDraft();
          expect(gameState.isDailyEventLevel, isTrue);
          board = gameState.currentBoard!;
        }

        // Fill every playable cell except the last one, then complete via onKeyInput
        int? lastR;
        int? lastC;
        String lastChar = '';
        for (int r = 0; r < board.rows; r++) {
          for (int c = 0; c < board.cols; c++) {
            final cell = board.grid[r][c];
            if (!cell.isBlack) {
              cell.userChar = cell.solutionChar;
              lastR = r;
              lastC = c;
              lastChar = cell.solutionChar;
            }
          }
        }
        board.grid[lastR!][lastC!].userChar = '';
        gameState.selectCell(lastR, lastC);
        gameState.onKeyInput(lastChar);

        expect(gameState.isLevelComplete, isTrue);
        expect(gameState.lastBoardAdvancedDailyEvent, isTrue);
        expect(gameState.dailyEventProgress, equals(s + 1));

        expectedCoins += event.stages[s].stageCoins;
        if (s == event.stages.length - 1) {
          expectedCoins += event.rewardCoins;
          expect(gameState.isDailyEventCompletedToday, isTrue);
          expect(gameState.lastEventBonusEarned, equals(event.rewardCoins));
        } else {
          expect(gameState.isDailyEventCompletedToday, isFalse);
          expect(gameState.lastEventBonusEarned, equals(0));
        }
        expect(gameState.coins, equals(expectedCoins));
      }

      await gameState.flushPendingChanges();

      // Reload state and verify daily event completion persists
      final reloaded = GameStateProvider();
      await reloaded.ready;
      expect(reloaded.isDailyEventCompletedToday, isTrue);
      expect(reloaded.dailyEventProgress, equals(event.stages.length));
      expect(reloaded.currentDailyEventStage, isNull);
    });

    test('Shop catalog adds +42 items with unique IDs, working fonts, and equipQuill persistence', () async {
      // Original catalog had 59 items; expanded adds +43 (incl. default quill) = 102
      expect(ShopScreen.totalCatalogCount, greaterThanOrEqualTo(99));

      final allItems = [
        ...ShopScreen.themes,
        ...ShopScreen.fonts,
        ...ShopScreen.dossiers,
        ...ShopScreen.titles,
        ...ShopScreen.quills,
      ];
      final ids = allItems.map((e) => e.id).toList();
      expect(ids.toSet().length, equals(ids.length), reason: 'Duplicate shop IDs found');

      for (final fontItem in ShopScreen.fonts) {
        expect(
          EditorialTheme.supportedFontIds.contains(fontItem.id),
          isTrue,
          reason: 'Missing font support for ${fontItem.id}',
        );
      }

      SharedPreferences.setMockInitialValues({'coins': 500});
      final gameState = GameStateProvider();
      await gameState.ready;

      expect(gameState.buyShopItem('quill_tinta_china', 190), isTrue);
      gameState.equipQuill('quill_tinta_china');
      expect(gameState.activeQuillId, equals('quill_tinta_china'));
      await gameState.flushPendingChanges();

      final reloaded = GameStateProvider();
      await reloaded.ready;
      expect(reloaded.activeQuillId, equals('quill_tinta_china'));
    });
  });
}
