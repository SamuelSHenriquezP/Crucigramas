class DailyEventStage {
  final String category;
  final int wordCount;
  final String difficulty; // 'facil', 'medio', 'avanzado'
  final int stageCoins;

  const DailyEventStage({
    required this.category,
    required this.wordCount,
    required this.difficulty,
    required this.stageCoins,
  });

  String get difficultyLabel {
    switch (difficulty) {
      case 'facil':
        return 'Fácil';
      case 'avanzado':
        return 'Experto';
      case 'medio':
      default:
        return 'Media';
    }
  }
}

class DailyEvent {
  final String id;
  final String date;
  final String kicker;
  final String title;
  final String subtitle;
  final int rewardCoins;
  final List<DailyEventStage> stages;

  const DailyEvent({
    required this.id,
    required this.date,
    required this.kicker,
    required this.title,
    required this.subtitle,
    required this.rewardCoins,
    required this.stages,
  });

  bool get isSingleHardChallenge =>
      stages.length == 1 && stages.first.difficulty == 'avanzado';
}

class _DailyEventTemplate {
  final String kicker;
  final String title;
  final String subtitle;
  final int rewardCoins;
  final List<DailyEventStage> stages;

  const _DailyEventTemplate({
    required this.kicker,
    required this.title,
    required this.subtitle,
    required this.rewardCoins,
    required this.stages,
  });
}

class DailyEventRepository {
  static const List<_DailyEventTemplate> _templates = [
    _DailyEventTemplate(
      kicker: 'CIRCUITO DE 3 TEMAS',
      title: 'Ruta de las Artes',
      subtitle: 'Completa 3 crucigramas (Arte, Literatura y Música) y gana +280 monedas.',
      rewardCoins: 280,
      stages: [
        DailyEventStage(category: 'Arte', wordCount: 6, difficulty: 'facil', stageCoins: 60),
        DailyEventStage(category: 'Literatura', wordCount: 9, difficulty: 'medio', stageCoins: 90),
        DailyEventStage(category: 'Música', wordCount: 9, difficulty: 'medio', stageCoins: 100),
      ],
    ),
    _DailyEventTemplate(
      kicker: 'EDICIÓN MAESTRA · MUY DIFÍCIL',
      title: 'Desafío Experto: Astronomía',
      subtitle: 'Supera 1 crucigrama maestro de 12 palabras avanzadas y gana +260 monedas.',
      rewardCoins: 260,
      stages: [
        DailyEventStage(category: 'Astronomía', wordCount: 12, difficulty: 'avanzado', stageCoins: 200),
      ],
    ),
    _DailyEventTemplate(
      kicker: 'MARATÓN DE 4 TEMAS',
      title: 'Expedición Científica',
      subtitle: 'Completa 4 crucigramas (Ciencia, Tecnología, Medicina y Naturaleza) y gana +380 monedas.',
      rewardCoins: 380,
      stages: [
        DailyEventStage(category: 'Ciencia', wordCount: 6, difficulty: 'facil', stageCoins: 60),
        DailyEventStage(category: 'Tecnología', wordCount: 6, difficulty: 'medio', stageCoins: 80),
        DailyEventStage(category: 'Medicina', wordCount: 9, difficulty: 'medio', stageCoins: 90),
        DailyEventStage(category: 'Naturaleza', wordCount: 9, difficulty: 'medio', stageCoins: 100),
      ],
    ),
    _DailyEventTemplate(
      kicker: 'CIRCUITO DE 3 TEMAS',
      title: 'Crónica del Mundo Antiguo',
      subtitle: 'Completa 3 crucigramas (Historia, Mitología y Arquitectura) y gana +300 monedas.',
      rewardCoins: 300,
      stages: [
        DailyEventStage(category: 'Historia', wordCount: 9, difficulty: 'facil', stageCoins: 70),
        DailyEventStage(category: 'Mitología', wordCount: 9, difficulty: 'medio', stageCoins: 90),
        DailyEventStage(category: 'Arquitectura', wordCount: 9, difficulty: 'avanzado', stageCoins: 120),
      ],
    ),
    _DailyEventTemplate(
      kicker: 'GRAN MARATÓN · 5 TEMAS',
      title: 'Gira Enciclopédica',
      subtitle: 'Completa 5 crucigramas breves de saberes variados y gana +480 monedas.',
      rewardCoins: 480,
      stages: [
        DailyEventStage(category: 'Geografía', wordCount: 6, difficulty: 'facil', stageCoins: 50),
        DailyEventStage(category: 'Gastronomía', wordCount: 6, difficulty: 'facil', stageCoins: 50),
        DailyEventStage(category: 'Cine', wordCount: 6, difficulty: 'facil', stageCoins: 60),
        DailyEventStage(category: 'Deportes', wordCount: 6, difficulty: 'medio', stageCoins: 70),
        DailyEventStage(category: 'Comunicación', wordCount: 6, difficulty: 'medio', stageCoins: 80),
      ],
    ),
    _DailyEventTemplate(
      kicker: 'EDICIÓN MAESTRA · MUY DIFÍCIL',
      title: 'Desafío Experto: Filosofía',
      subtitle: 'Supera 1 crucigrama maestro de 12 palabras avanzadas y gana +270 monedas.',
      rewardCoins: 270,
      stages: [
        DailyEventStage(category: 'Filosofía', wordCount: 12, difficulty: 'avanzado', stageCoins: 200),
      ],
    ),
    _DailyEventTemplate(
      kicker: 'CIRCUITO DE 3 TEMAS',
      title: 'Tarde de Escenario',
      subtitle: 'Completa 3 crucigramas (Teatro, Cine y Entretenimiento) y gana +250 monedas.',
      rewardCoins: 250,
      stages: [
        DailyEventStage(category: 'Teatro', wordCount: 6, difficulty: 'facil', stageCoins: 60),
        DailyEventStage(category: 'Cine', wordCount: 9, difficulty: 'medio', stageCoins: 80),
        DailyEventStage(category: 'Entretenimiento', wordCount: 9, difficulty: 'medio', stageCoins: 90),
      ],
    ),
    _DailyEventTemplate(
      kicker: 'MARATÓN DE 4 TEMAS',
      title: 'Mesa de Redacción',
      subtitle: 'Completa 4 crucigramas (Lenguaje, Derecho, Economía y Educación) y gana +400 monedas.',
      rewardCoins: 400,
      stages: [
        DailyEventStage(category: 'Lenguaje', wordCount: 6, difficulty: 'facil', stageCoins: 60),
        DailyEventStage(category: 'Derecho', wordCount: 6, difficulty: 'medio', stageCoins: 80),
        DailyEventStage(category: 'Economía', wordCount: 9, difficulty: 'medio', stageCoins: 90),
        DailyEventStage(category: 'Educación', wordCount: 9, difficulty: 'avanzado', stageCoins: 110),
      ],
    ),
    _DailyEventTemplate(
      kicker: 'EDICIÓN MAESTRA · MUY DIFÍCIL',
      title: 'Desafío Experto: Lenguaje',
      subtitle: 'Supera 1 crucigrama maestro de 12 palabras avanzadas y gana +280 monedas.',
      rewardCoins: 280,
      stages: [
        DailyEventStage(category: 'Lenguaje', wordCount: 12, difficulty: 'avanzado', stageCoins: 200),
      ],
    ),
    _DailyEventTemplate(
      kicker: 'CIRCUITO DE 3 TEMAS',
      title: 'Mente & Vida Cotidiana',
      subtitle: 'Completa 3 crucigramas (Psicología, Hogar y Gastronomía) y gana +270 monedas.',
      rewardCoins: 270,
      stages: [
        DailyEventStage(category: 'Hogar', wordCount: 6, difficulty: 'facil', stageCoins: 60),
        DailyEventStage(category: 'Gastronomía', wordCount: 9, difficulty: 'medio', stageCoins: 85),
        DailyEventStage(category: 'Psicología', wordCount: 9, difficulty: 'medio', stageCoins: 100),
      ],
    ),
    _DailyEventTemplate(
      kicker: 'GRAN MARATÓN · 5 TEMAS',
      title: 'Vuelta Cultural de Hoy',
      subtitle: 'Completa 5 crucigramas temáticos cortos y llévate +500 monedas.',
      rewardCoins: 500,
      stages: [
        DailyEventStage(category: 'Arte', wordCount: 6, difficulty: 'facil', stageCoins: 55),
        DailyEventStage(category: 'Historia', wordCount: 6, difficulty: 'facil', stageCoins: 55),
        DailyEventStage(category: 'Ciencia', wordCount: 6, difficulty: 'facil', stageCoins: 60),
        DailyEventStage(category: 'Literatura', wordCount: 6, difficulty: 'medio', stageCoins: 75),
        DailyEventStage(category: 'Tecnología', wordCount: 6, difficulty: 'medio', stageCoins: 85),
      ],
    ),
    _DailyEventTemplate(
      kicker: 'EDICIÓN MAESTRA · MUY DIFÍCIL',
      title: 'Desafío Experto: Medicina',
      subtitle: 'Supera 1 crucigrama maestro de 12 palabras avanzadas y gana +275 monedas.',
      rewardCoins: 275,
      stages: [
        DailyEventStage(category: 'Medicina', wordCount: 12, difficulty: 'avanzado', stageCoins: 200),
      ],
    ),
  ];

  static DailyEvent forDate(String dateString) {
    int hash = 0;
    for (final code in dateString.codeUnits) {
      hash = (hash * 31 + code) & 0x7fffffff;
    }
    final template = _templates[hash % _templates.length];
    return DailyEvent(
      id: 'event_$dateString',
      date: dateString,
      kicker: template.kicker,
      title: template.title,
      subtitle: template.subtitle,
      rewardCoins: template.rewardCoins,
      stages: template.stages,
    );
  }
}
