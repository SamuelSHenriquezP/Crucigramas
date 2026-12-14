import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import '../../models/shop_item.dart';
import '../../services/ad_manager.dart';
import '../../services/game_state_provider.dart';
import '../../services/iap_service.dart';
import '../../theme/editorial_theme.dart';
import '../game/crossword_game_screen.dart';

class ShopScreen extends StatefulWidget {
  const ShopScreen({super.key});

  static final List<ShopItem> themes = [
    ShopItem(
      id: 'default_theme',
      title: 'Papel Prensa Clásico',
      description:
          'Papel marfil cálido tradicional con tinta carbón de imprenta.',
      price: 0,
      type: ShopItemType.theme,
      iconName: 'newspaper',
      data: {'bg': 0xFFF7F5EF, 'ink': 0xFF202124, 'accent': 0xFFD9A63A},
    ),
    ShopItem(
      id: 'theme_sepia_1920',
      title: 'Edición Sepia 1920',
      description:
          'Pátina envejecida de hemeroteca con tonos café y pergamino.',
      price: 250,
      type: ShopItemType.theme,
      iconName: 'history_edu',
      data: {'bg': 0xFFEFE8D8, 'ink': 0xFF3D3226, 'accent': 0xFF9E6B38},
    ),
    ShopItem(
      id: 'theme_botanical_salvia',
      title: 'Salvia & Botánica',
      description: 'Papel verde salvia natural con acentos botánicos sobrios.',
      price: 350,
      type: ShopItemType.theme,
      iconName: 'park',
      data: {'bg': 0xFFEEF3EE, 'ink': 0xFF1E3524, 'accent': 0xFF5B8A62},
    ),
    ShopItem(
      id: 'theme_financial_salmon',
      title: 'Salmón Financiero',
      description: 'Edición económica en papel rosado con tinta azul marina.',
      price: 400,
      type: ShopItemType.theme,
      iconName: 'trending_up',
      data: {'bg': 0xFFFCECE4, 'ink': 0xFF17375E, 'accent': 0xFFC25953},
    ),
    ShopItem(
      id: 'theme_royal_gold',
      title: 'Papiro Imperial',
      description:
          'Edición de lujo con orla dorada y textura de papiro selecto.',
      price: 450,
      type: ShopItemType.theme,
      iconName: 'auto_awesome',
      data: {'bg': 0xFFF9F5EA, 'ink': 0xFF2B261F, 'accent': 0xFFB8860B},
    ),
    ShopItem(
      id: 'theme_pergamino_medieval',
      title: 'Pergamino Medieval',
      description:
          'Códice manuscrito con tinta nuez de agallas e iluminación oro.',
      price: 500,
      type: ShopItemType.theme,
      iconName: 'menu_book',
      data: {'bg': 0xFFF4ECD8, 'ink': 0xFF3B2F23, 'accent': 0xFFC99700},
    ),
    ShopItem(
      id: 'theme_dark_ink',
      title: 'Tinta Nocturna',
      description: 'Edición de noche con fondo carbón mate y letras marfil.',
      price: 500,
      type: ShopItemType.theme,
      iconName: 'dark_mode',
      data: {'bg': 0xFF1E2124, 'ink': 0xFFF5F3ED, 'accent': 0xFFE5B54F},
    ),
    ShopItem(
      id: 'theme_nordic_minimal',
      title: 'Minimalismo Ártico',
      description:
          'Papel blanco nieve puro con sutiles acentos grafito y hielo.',
      price: 350,
      type: ShopItemType.theme,
      iconName: 'ac_unit',
      data: {'bg': 0xFFF8FAFC, 'ink': 0xFF0F172A, 'accent': 0xFF38BDF8},
    ),
    ShopItem(
      id: 'theme_crimson_velvet',
      title: 'Rubí & Terciopelo',
      description:
          'Crema aristocrático con tinta borgoña y detalles en oro viejo.',
      price: 550,
      type: ShopItemType.theme,
      iconName: 'diamond',
      data: {'bg': 0xFFFBF7F5, 'ink': 0xFF4A0E17, 'accent': 0xFFD4AF37},
    ),
    ShopItem(
      id: 'theme_emerald_library',
      title: 'Biblioteca Victoriana',
      description:
          'Encuadernaciones en cuero, verde bosque y apliques de latón.',
      price: 450,
      type: ShopItemType.theme,
      iconName: 'local_library',
      data: {'bg': 0xFFF4F7F4, 'ink': 0xFF0B2E1F, 'accent': 0xFFC29B38},
    ),
    ShopItem(
      id: 'theme_midnight_ocean',
      title: 'Medianoche Oceánica',
      description: 'Azul abisal de altamar con tipografía nácar y celestes.',
      price: 600,
      type: ShopItemType.theme,
      iconName: 'water',
      data: {'bg': 0xFF0B192C, 'ink': 0xFFE0F2FE, 'accent': 0xFF38BDF8},
    ),
    ShopItem(
      id: 'theme_sakura_sumie',
      title: 'Cerezo & Sumi-e',
      description: 'Papel seda japonés con rubor de cerezo y tinta pura.',
      price: 450,
      type: ShopItemType.theme,
      iconName: 'filter_vintage',
      data: {'bg': 0xFFFFF5F7, 'ink': 0xFF262626, 'accent': 0xFFF472B6},
    ),
    ShopItem(
      id: 'theme_coffee_press',
      title: 'Café & Tertulia',
      description:
          'Café vienés con notas de avellana y tinta espresso aromática.',
      price: 380,
      type: ShopItemType.theme,
      iconName: 'coffee',
      data: {'bg': 0xFFF7F2EB, 'ink': 0xFF3E2723, 'accent': 0xFFB07D4F},
    ),
    ShopItem(
      id: 'theme_marble_olympus',
      title: 'Mármol Olímpico',
      description: 'Blanco estatuario del Partenón con vetas ceniza y bronce.',
      price: 550,
      type: ShopItemType.theme,
      iconName: 'account_balance',
      data: {'bg': 0xFFF8F9FA, 'ink': 0xFF1A1A1A, 'accent': 0xFFCD7F32},
    ),
    ShopItem(
      id: 'theme_cyber_press',
      title: 'Tinta Cyber-Prensa',
      description: 'Contraste nocturno con trazos cian de alto impacto.',
      price: 600,
      type: ShopItemType.theme,
      iconName: 'bolt',
      data: {'bg': 0xFF0F172A, 'ink': 0xFF38BDF8, 'accent': 0xFFA855F7},
    ),
    // +10 nuevos papeles editoriales
    ShopItem(
      id: 'theme_linotipo_plomo',
      title: 'Linotipo & Plomo',
      description:
          'Gris tipográfico industrial con contraste de acero cepillado.',
      price: 320,
      type: ShopItemType.theme,
      iconName: 'precision_manufacturing',
      data: {'bg': 0xFFF1F3F5, 'ink': 0xFF212529, 'accent': 0xFF495057},
    ),
    ShopItem(
      id: 'theme_te_matcha',
      title: 'Té Verde Matcha',
      description:
          'Fondo ceremonial de brote verde con tintas terrosas suaves.',
      price: 360,
      type: ShopItemType.theme,
      iconName: 'eco',
      data: {'bg': 0xFFF2F6EE, 'ink': 0xFF273923, 'accent': 0xFF6B8E23},
    ),
    ShopItem(
      id: 'theme_terracota_romana',
      title: 'Terracota Clásica',
      description: 'Barro cocido de talleres mediterráneos con ocre quemado.',
      price: 420,
      type: ShopItemType.theme,
      iconName: 'temple_hindu',
      data: {'bg': 0xFFFAF1EC, 'ink': 0xFF3D1E16, 'accent': 0xFFC05640},
    ),
    ShopItem(
      id: 'theme_marfil_paris',
      title: 'Bulevar de París',
      description:
          'Crema luminoso de librería parisiense y acentos azul cobalto.',
      price: 440,
      type: ShopItemType.theme,
      iconName: 'apartment',
      data: {'bg': 0xFFFCFBF7, 'ink': 0xFF1F2A44, 'accent': 0xFF3B66A0},
    ),
    ShopItem(
      id: 'theme_violeta_atardecer',
      title: 'Crepúsculo Violeta',
      description:
          'Lila lavado de papelería artesanal con tinta ciruela oscura.',
      price: 480,
      type: ShopItemType.theme,
      iconName: 'wb_twilight',
      data: {'bg': 0xFFF6F2FA, 'ink': 0xFF2D1B46, 'accent': 0xFF7C4DFF},
    ),
    ShopItem(
      id: 'theme_tinta_prusia',
      title: 'Azul de Prusia',
      description:
          'Planos cartográficos antiguos en cianotipia e tinta profunda.',
      price: 520,
      type: ShopItemType.theme,
      iconName: 'explore',
      data: {'bg': 0xFFEDF3F8, 'ink': 0xFF0E294B, 'accent': 0xFF2C6E91},
    ),
    ShopItem(
      id: 'theme_arena_duna',
      title: 'Papiro del Desierto',
      description:
          'Arena dorada suave pensada para largas sesiones de lectura.',
      price: 390,
      type: ShopItemType.theme,
      iconName: 'landscape',
      data: {'bg': 0xFFF7F0E2, 'ink': 0xFF3E2D1C, 'accent': 0xFFB57C3C},
    ),
    ShopItem(
      id: 'theme_jade_dinastia',
      title: 'Jade Imperial',
      description:
          'Tono mineral de jade pulido con destellos dorados discretos.',
      price: 540,
      type: ShopItemType.theme,
      iconName: 'diamond',
      data: {'bg': 0xFFEBF5F2, 'ink': 0xFF12352C, 'accent': 0xFF2D8B74},
    ),
    ShopItem(
      id: 'theme_grafito_atelier',
      title: 'Grafito de Estudio',
      description:
          'Papel gris arquitectónico mate de mesa de dibujo profesional.',
      price: 470,
      type: ShopItemType.theme,
      iconName: 'architecture',
      data: {'bg': 0xFFECEEF0, 'ink': 0xFF181A1B, 'accent': 0xFF8C6D3F},
    ),
    ShopItem(
      id: 'theme_pizarra_nocturna',
      title: 'Pizarra Estelar',
      description: 'Noche astronómica en azul pizarra con tinta plata nítida.',
      price: 620,
      type: ShopItemType.theme,
      iconName: 'nights_stay',
      data: {'bg': 0xFF141B24, 'ink': 0xFFF0F4F8, 'accent': 0xFFD4A857},
    ),
  ];

  static final List<ShopItem> fonts = [
    ShopItem(
      id: 'font_playfair',
      title: 'Playfair Display',
      description:
          'Clásica serif de titulares nobles y prestancia periodística.',
      price: 0,
      type: ShopItemType.font,
      iconName: 'font_download',
    ),
    ShopItem(
      id: 'font_cinzel',
      title: 'Cinzel Romana',
      description: 'Inspirada en las inscripciones monumentales de Roma.',
      price: 250,
      type: ShopItemType.font,
      iconName: 'font_download',
    ),
    ShopItem(
      id: 'font_lora',
      title: 'Lora Poética',
      description: 'Trazos suaves y equilibrados para lectura literaria.',
      price: 300,
      type: ShopItemType.font,
      iconName: 'font_download',
    ),
    ShopItem(
      id: 'font_merriweather',
      title: 'Merriweather',
      description: 'Diseño robusto y nítido para columnas densas.',
      price: 350,
      type: ShopItemType.font,
      iconName: 'font_download',
    ),
    ShopItem(
      id: 'font_roboto_slab',
      title: 'Roboto Slab',
      description: 'Tipografía de bloque de máquinas de imprenta del siglo XX.',
      price: 400,
      type: ShopItemType.font,
      iconName: 'font_download',
    ),
    ShopItem(
      id: 'font_eb_garamond',
      title: 'EB Garamond',
      description:
          'Canon renacentista de las letras humanistas de alta imprenta.',
      price: 350,
      type: ShopItemType.font,
      iconName: 'font_download',
    ),
    ShopItem(
      id: 'font_cormorant',
      title: 'Cormorant Garamond',
      description: 'Estética aristocrática con remates finos para portadas.',
      price: 400,
      type: ShopItemType.font,
      iconName: 'font_download',
    ),
    ShopItem(
      id: 'font_baskerville',
      title: 'Libre Baskerville',
      description:
          'Cumbre de la imprenta británica del siglo XVIII, sobria y clara.',
      price: 350,
      type: ShopItemType.font,
      iconName: 'font_download',
    ),
    ShopItem(
      id: 'font_bodoni',
      title: 'Bodoni Moda',
      description: 'Contraste geométrico y sofisticación editorial italiana.',
      price: 450,
      type: ShopItemType.font,
      iconName: 'font_download',
    ),
    ShopItem(
      id: 'font_courier',
      title: 'Courier Prime',
      description: 'Máquina de escribir auténtica de redacción y teletipos.',
      price: 300,
      type: ShopItemType.font,
      iconName: 'font_download',
    ),
    ShopItem(
      id: 'font_space_mono',
      title: 'Space Mono',
      description: 'Monoespaciado geométrico para ediciones vanguardistas.',
      price: 350,
      type: ShopItemType.font,
      iconName: 'font_download',
    ),
    ShopItem(
      id: 'font_alegreya',
      title: 'Alegreya Clásica',
      description: 'Diseñada expresamente para novelas, ensayos y literatura.',
      price: 380,
      type: ShopItemType.font,
      iconName: 'font_download',
    ),
    ShopItem(
      id: 'font_spectral',
      title: 'Spectral Moderna',
      description: 'Serif cristalina optimizada para lectura prolongada.',
      price: 300,
      type: ShopItemType.font,
      iconName: 'font_download',
    ),
    // +8 nuevas tipografías
    ShopItem(
      id: 'font_josefin_slab',
      title: 'Josefin Slab',
      description:
          'Remates escandinavos con aire geométrico de los años treinta.',
      price: 340,
      type: ShopItemType.font,
      iconName: 'font_download',
    ),
    ShopItem(
      id: 'font_bitter',
      title: 'Bitter Editorial',
      description:
          'Slab contemporánea concebida para periódicos digitales claros.',
      price: 360,
      type: ShopItemType.font,
      iconName: 'font_download',
    ),
    ShopItem(
      id: 'font_zilla_slab',
      title: 'Zilla Slab',
      description: 'Trazos mecánicos firmes de revista técnica de actualidad.',
      price: 390,
      type: ShopItemType.font,
      iconName: 'font_download',
    ),
    ShopItem(
      id: 'font_crimson_pro',
      title: 'Crimson Pro',
      description: 'Inspirada en tipografías de libro europeo clásico.',
      price: 410,
      type: ShopItemType.font,
      iconName: 'font_download',
    ),
    ShopItem(
      id: 'font_dm_serif',
      title: 'DM Serif Display',
      description:
          'Titulares expresivos de gran contraste y ritmo contemporáneo.',
      price: 460,
      type: ShopItemType.font,
      iconName: 'font_download',
    ),
    ShopItem(
      id: 'font_newsreader',
      title: 'Newsreader Prensa',
      description: 'Diseñada específicamente para diarios de lectura diaria.',
      price: 430,
      type: ShopItemType.font,
      iconName: 'font_download',
    ),
    ShopItem(
      id: 'font_ibm_plex_mono',
      title: 'IBM Plex Mono',
      description: 'Precisión de archivo técnico con espaciado uniforme.',
      price: 370,
      type: ShopItemType.font,
      iconName: 'font_download',
    ),
    ShopItem(
      id: 'font_abril_fatface',
      title: 'Abril Fatface',
      description:
          'Cabecera histórica de gran presencia tipográfica en portada.',
      price: 490,
      type: ShopItemType.font,
      iconName: 'font_download',
    ),
  ];

  static final List<ShopItem> dossiers = [
    ShopItem(
      id: 'dossier_mitologia',
      title: 'Mitología & Olimpo',
      description: 'Panteón griego, héroes homéricos y leyendas antiguas.',
      price: 300,
      type: ShopItemType.dossier,
      iconName: 'fort',
      assetPath: 'assets/images/dossier_filosofia.png',
      data: {'category': 'Mitología'},
    ),
    ShopItem(
      id: 'dossier_filosofia',
      title: 'Filosofía & Mente',
      description: 'Grandes pensadores, ética y corrientes del intelecto.',
      price: 350,
      type: ShopItemType.dossier,
      iconName: 'psychology',
      assetPath: 'assets/images/dossier_filosofia.png',
      data: {'category': 'Filosofía'},
    ),
    ShopItem(
      id: 'dossier_ciencia_cuantica',
      title: 'Ciencia & Cosmos',
      description: 'Física, química, leyes naturales y método científico.',
      price: 400,
      type: ShopItemType.dossier,
      iconName: 'science',
      assetPath: 'assets/images/dossier_ciencia.png',
      data: {'category': 'Ciencia'},
    ),
    ShopItem(
      id: 'dossier_gastronomia_mundo',
      title: 'Gastronomía & Sabores',
      description: 'Alta cocina, especias del mundo y técnicas culinarias.',
      price: 300,
      type: ShopItemType.dossier,
      iconName: 'restaurant',
      assetPath: 'assets/images/dossier_arte.png',
      data: {'category': 'Gastronomía'},
    ),
    ShopItem(
      id: 'dossier_cine_opera',
      title: 'Cine de Culto & Pantallas',
      description: 'Directores de culto, séptimo arte y clásicos del cine.',
      price: 350,
      type: ShopItemType.dossier,
      iconName: 'movie',
      assetPath: 'assets/images/dossier_entretenimiento.png',
      data: {'category': 'Cine'},
    ),
    ShopItem(
      id: 'dossier_historia_antigua',
      title: 'Historia & Civilizaciones',
      description: 'Imperios, dinastías y grandes hitos del pasado.',
      price: 400,
      type: ShopItemType.dossier,
      iconName: 'account_balance',
      assetPath: 'assets/images/dossier_historia.png',
      data: {'category': 'Historia'},
    ),
    ShopItem(
      id: 'dossier_literatura_universal',
      title: 'Literatura & Clásicos',
      description: 'Obras cumbre de la narrativa universal y poetas.',
      price: 350,
      type: ShopItemType.dossier,
      iconName: 'menu_book',
      assetPath: 'assets/images/dossier_literatura.png',
      data: {'category': 'Literatura'},
    ),
    ShopItem(
      id: 'dossier_musica_maestros',
      title: 'Música Clásica & Armonía',
      description: 'Sinfonías, instrumentos y genios compositores.',
      price: 300,
      type: ShopItemType.dossier,
      iconName: 'music_note',
      assetPath: 'assets/images/dossier_entretenimiento.png',
      data: {'category': 'Música'},
    ),
    ShopItem(
      id: 'dossier_geografia_maravillas',
      title: 'Geografía & Rutas',
      description: 'Cumbres nevadas, estrechos marítimos y capitales.',
      price: 350,
      type: ShopItemType.dossier,
      iconName: 'public',
      assetPath: 'assets/images/dossier_geografia.png',
      data: {'category': 'Geografía'},
    ),
    ShopItem(
      id: 'dossier_naturaleza_fauna',
      title: 'Naturaleza & Ecosistemas',
      description: 'Flora exótica, especies asombrosas y biomas.',
      price: 300,
      type: ShopItemType.dossier,
      iconName: 'nature',
      assetPath: 'assets/images/dossier_geografia.png',
      data: {'category': 'Naturaleza'},
    ),
    ShopItem(
      id: 'dossier_arquitectura_monumentos',
      title: 'Arquitectura & Diseños',
      description: 'Catedrales góticas, templos y estructuras maestras.',
      price: 350,
      type: ShopItemType.dossier,
      iconName: 'apartment',
      assetPath: 'assets/images/dossier_historia.png',
      data: {'category': 'Arquitectura'},
    ),
    ShopItem(
      id: 'dossier_tecnologia_inventos',
      title: 'Grandes Inventos',
      description: 'De la imprenta de tipos móviles a la computación.',
      price: 400,
      type: ShopItemType.dossier,
      iconName: 'precision_manufacturing',
      assetPath: 'assets/images/dossier_tecnologia.png',
      data: {'category': 'Tecnología'},
    ),
    ShopItem(
      id: 'dossier_economia_comercio',
      title: 'Economía & Monedas',
      description: 'Mercados globales, finanzas y términos del comercio.',
      price: 350,
      type: ShopItemType.dossier,
      iconName: 'payments',
      assetPath: 'assets/images/dossier_historia.png',
      data: {'category': 'Economía'},
    ),
    ShopItem(
      id: 'dossier_arte_vanguardias',
      title: 'Arte & Vanguardias',
      description: 'Impresionismo, cubismo, escultura y pinceladas.',
      price: 400,
      type: ShopItemType.dossier,
      iconName: 'palette',
      assetPath: 'assets/images/dossier_arte.png',
      data: {'category': 'Arte'},
    ),
    // +8 nuevos dossiers temáticos jugables
    ShopItem(
      id: 'dossier_astronomia_estelar',
      title: 'Astronomía & Eclipses',
      description: 'Constelaciones, nebulosas, exoplanetas y telescopios.',
      price: 380,
      type: ShopItemType.dossier,
      iconName: 'nights_stay',
      assetPath: 'assets/images/dossier_ciencia.png',
      data: {'category': 'Astronomía'},
    ),
    ShopItem(
      id: 'dossier_derecho_leyes',
      title: 'Derecho & Códigos',
      description: 'Jurisprudencia clásica, tratados y términos legales.',
      price: 360,
      type: ShopItemType.dossier,
      iconName: 'gavel',
      assetPath: 'assets/images/dossier_historia.png',
      data: {'category': 'Derecho'},
    ),
    ShopItem(
      id: 'dossier_medicina_anatomia',
      title: 'Medicina & Anatomía',
      description: 'Ciencias de la salud, órganos, diagnóstico y clínica.',
      price: 390,
      type: ShopItemType.dossier,
      iconName: 'medical_services',
      assetPath: 'assets/images/dossier_ciencia.png',
      data: {'category': 'Medicina'},
    ),
    ShopItem(
      id: 'dossier_psicologia_alma',
      title: 'Psicología & Conducta',
      description: 'Cognición, memoria, percepción y corrientes clínicas.',
      price: 350,
      type: ShopItemType.dossier,
      iconName: 'psychology_alt',
      assetPath: 'assets/images/dossier_filosofia.png',
      data: {'category': 'Psicología'},
    ),
    ShopItem(
      id: 'dossier_teatro_tragedia',
      title: 'Teatro & Dramaturgia',
      description: 'Bambalinas, tragedias griegas y puestas en escena.',
      price: 330,
      type: ShopItemType.dossier,
      iconName: 'theater_comedy',
      assetPath: 'assets/images/dossier_entretenimiento.png',
      data: {'category': 'Teatro'},
    ),
    ShopItem(
      id: 'dossier_deportes_olimpicos',
      title: 'Deportes & Olimpiadas',
      description: 'Disciplinas atléticas, récords y trofeos históricos.',
      price: 310,
      type: ShopItemType.dossier,
      iconName: 'emoji_events',
      assetPath: 'assets/images/dossier_entretenimiento.png',
      data: {'category': 'Deportes'},
    ),
    ShopItem(
      id: 'dossier_lenguaje_etimologia',
      title: 'Raíces & Etimología',
      description: 'Vocablos selectos, figuras retóricas y gramática.',
      price: 370,
      type: ShopItemType.dossier,
      iconName: 'spellcheck',
      assetPath: 'assets/images/dossier_literatura.png',
      data: {'category': 'Lenguaje'},
    ),
    ShopItem(
      id: 'dossier_comunicacion_prensa',
      title: 'Prensa & Redacción',
      description: 'Vocabulario de rotativas, titulares y periodismo.',
      price: 320,
      type: ShopItemType.dossier,
      iconName: 'newspaper',
      assetPath: 'assets/images/dossier_literatura.png',
      data: {'category': 'Comunicación'},
    ),
  ];

  static final List<ShopItem> titles = [
    ShopItem(
      id: 'title_cronista',
      title: 'Cronista Aprendiz',
      description: 'Iniciación en las letras y los crucigramas diarios.',
      price: 0,
      type: ShopItemType.title,
      iconName: 'edit_note',
    ),
    ShopItem(
      id: 'title_corresponsal',
      title: 'Corresponsal Especial',
      description: 'Viajero incansable de palabras de primera plana.',
      price: 150,
      type: ShopItemType.title,
      iconName: 'flight_takeoff',
    ),
    ShopItem(
      id: 'title_critico',
      title: 'Crítico Literario',
      description: 'Ojo analítico ante las definiciones más enigmáticas.',
      price: 250,
      type: ShopItemType.title,
      iconName: 'rate_review',
    ),
    ShopItem(
      id: 'title_hemeroteca',
      title: 'Investigador de Hemeroteca',
      description: 'Especialista en vocablos arcanos y etimologías.',
      price: 350,
      type: ShopItemType.title,
      iconName: 'find_in_page',
    ),
    ShopItem(
      id: 'title_columnista',
      title: 'Columnista Titular',
      description: 'Firma de renombre con espacio fijo en la opinión.',
      price: 450,
      type: ShopItemType.title,
      iconName: 'article',
    ),
    ShopItem(
      id: 'title_maestro',
      title: 'Maestro de la Lengua',
      description: 'Erudición comprobada y dominio del léxico castellano.',
      price: 600,
      type: ShopItemType.title,
      iconName: 'school',
    ),
    ShopItem(
      id: 'title_redactor_jefe',
      title: 'Redactor Jefe',
      description: 'Autoridad que aprueba cada edición antes de imprenta.',
      price: 800,
      type: ShopItemType.title,
      iconName: 'workspace_premium',
    ),
    ShopItem(
      id: 'title_pulitzer',
      title: 'Premio de Intelecto',
      description: 'Galardón honorífico a la destreza mental sobresaliente.',
      price: 1200,
      type: ShopItemType.title,
      iconName: 'military_tech',
    ),
    ShopItem(
      id: 'title_academico',
      title: 'Académico de Honor',
      description: 'Sillón vitalicio y custodio del esplendor de las letras.',
      price: 1500,
      type: ShopItemType.title,
      iconName: 'verified',
    ),
    ShopItem(
      id: 'title_escriba_supremo',
      title: 'Escriba Supremo',
      description: 'Leyenda viva de la imprenta. Todo tablero cede ante ti.',
      price: 2000,
      type: ShopItemType.title,
      iconName: 'shield',
    ),
    // +8 nuevos títulos honoríficos
    ShopItem(
      id: 'title_corrector_estilo',
      title: 'Corrector de Estilo',
      description: 'Pulidor incansable de erratas y definiciones finas.',
      price: 220,
      type: ShopItemType.title,
      iconName: 'spellcheck',
    ),
    ShopItem(
      id: 'title_tipografo',
      title: 'Maestro Tipógrafo',
      description: 'Artesano de tipos móviles, cajas altas y galeras.',
      price: 390,
      type: ShopItemType.title,
      iconName: 'text_fields',
    ),
    ShopItem(
      id: 'title_archivista',
      title: 'Archivista Mayor',
      description: 'Guardián de tomos antiguos y suplementos dominicales.',
      price: 520,
      type: ShopItemType.title,
      iconName: 'inventory_2',
    ),
    ShopItem(
      id: 'title_lexicografo',
      title: 'Lexicógrafo Titular',
      description: 'Redactor de acepciones precisas del gran diccionario.',
      price: 700,
      type: ShopItemType.title,
      iconName: 'menu_book',
    ),
    ShopItem(
      id: 'title_decano_prensa',
      title: 'Decano de Prensa',
      description: 'Décadas firmando crónicas de culto en primera página.',
      price: 950,
      type: ShopItemType.title,
      iconName: 'account_balance',
    ),
    ShopItem(
      id: 'title_canciller_letras',
      title: 'Canciller de las Letras',
      description: 'Diploma honorífico de las altas casas editoriales.',
      price: 1350,
      type: ShopItemType.title,
      iconName: 'badge',
    ),
    ShopItem(
      id: 'title_oraculo_vocablos',
      title: 'Oráculo de Vocablos',
      description: 'Resuelve encrucijadas imposibles en cuestión de segundos.',
      price: 1750,
      type: ShopItemType.title,
      iconName: 'auto_awesome',
    ),
    ShopItem(
      id: 'title_mecenas_imprenta',
      title: 'Mecenas de Imprenta',
      description: 'Patrono ilustre de la cultura y las ediciones de gala.',
      price: 2400,
      type: ShopItemType.title,
      iconName: 'workspace_premium',
    ),
  ];

  static final List<ShopItem> quills = [
    ShopItem(
      id: 'quill_redaccion_base',
      title: 'Lápiz de Redacción',
      description: 'Grafito hexagonal tradicional de mesa de crucigramas.',
      price: 0,
      type: ShopItemType.quill,
      iconName: 'edit',
    ),
    ShopItem(
      id: 'quill_poeta',
      title: 'Pluma del Poeta',
      description: 'Pluma de ganso tallada para redactores clásicos.',
      price: 120,
      type: ShopItemType.quill,
      iconName: 'feather',
    ),
    ShopItem(
      id: 'quill_vintage_1920',
      title: 'Estilográfica 1920',
      description: 'Clásica pluma de celuloide con plumín de acero suizo.',
      price: 280,
      type: ShopItemType.quill,
      iconName: 'draw',
    ),
    ShopItem(
      id: 'quill_bronce',
      title: 'Pluma de Bronce',
      description: 'Pieza forjada para escribas de actas y tratados.',
      price: 400,
      type: ShopItemType.quill,
      iconName: 'hardware',
    ),
    ShopItem(
      id: 'quill_sello_cera',
      title: 'Sello Ex-Libris Cera',
      description: 'Lacre escarlata para autenticar ediciones completas.',
      price: 500,
      type: ShopItemType.quill,
      iconName: 'approval',
    ),
    ShopItem(
      id: 'quill_oro_24k',
      title: 'Pluma de Oro 24K',
      description: 'Joya de orfebrería con plumín bañado en oro.',
      price: 750,
      type: ShopItemType.quill,
      iconName: 'star',
    ),
    ShopItem(
      id: 'quill_obsidiana',
      title: 'Pluma de Obsidiana',
      description: 'Piedra volcánica pulida para trazos imborrables.',
      price: 1000,
      type: ShopItemType.quill,
      iconName: 'shield',
    ),
    ShopItem(
      id: 'quill_sello_platino',
      title: 'Gran Sello Platino',
      description: 'Máxima distinción tipográfica de la Casa Editora.',
      price: 1200,
      type: ShopItemType.quill,
      iconName: 'verified_user',
    ),
    // +8 nuevas plumas y sellos
    ShopItem(
      id: 'quill_tinta_china',
      title: 'Pincel Tinta China',
      description: 'Cerda fina de caligrafía oriental sobre papel arroz.',
      price: 190,
      type: ShopItemType.quill,
      iconName: 'brush',
    ),
    ShopItem(
      id: 'quill_cala_bambu',
      title: 'Cálamo de Bambú',
      description: 'Caña cortada a bisel para manuscritos medievales.',
      price: 240,
      type: ShopItemType.quill,
      iconName: 'create',
    ),
    ShopItem(
      id: 'quill_plata_ley',
      title: 'Pluma Plata de Ley',
      description: 'Cuerpo guilloché de plata esterlina pulida a mano.',
      price: 460,
      type: ShopItemType.quill,
      iconName: 'drive_file_rename_outline',
    ),
    ShopItem(
      id: 'quill_ebano',
      title: 'Estilográfica Ébano',
      description: 'Madera noble africana con anillo de latón cepillado.',
      price: 580,
      type: ShopItemType.quill,
      iconName: 'stylus',
    ),
    ShopItem(
      id: 'quill_marfil_tallado',
      title: 'Pluma Marfil Tallado',
      description: 'Instrumento de escritorio con incrustaciones finas.',
      price: 680,
      type: ShopItemType.quill,
      iconName: 'history_edu',
    ),
    ShopItem(
      id: 'quill_cobre_imprenta',
      title: 'Grabador de Cobre',
      description: 'Buril de precisión para planchas e ilustraciones.',
      price: 840,
      type: ShopItemType.quill,
      iconName: 'construction',
    ),
    ShopItem(
      id: 'quill_rubi_real',
      title: 'Sello Rubí Redacción',
      description: 'Estampilla carmesí reservada a editores laureados.',
      price: 1100,
      type: ShopItemType.quill,
      iconName: 'workspace_premium',
    ),
    ShopItem(
      id: 'quill_diamante_negro',
      title: 'Plumín Diamante Negro',
      description: 'Punta eterna de iridio negro para coleccionistas.',
      price: 1450,
      type: ShopItemType.quill,
      iconName: 'diamond',
    ),
  ];

  static int get totalCatalogCount =>
      themes.length +
      fonts.length +
      dossiers.length +
      titles.length +
      quills.length;

  @override
  State<ShopScreen> createState() => _ShopScreenState();
}

class _ShopScreenState extends State<ShopScreen> {
  // 'todo', 'theme', 'font', 'dossier', 'title', 'quill', 'boveda'
  String _selectedFilter = 'todo';

  static const List<Map<String, String>> _filters = [
    {'id': 'todo', 'label': 'Todo'},
    {'id': 'theme', 'label': 'Papeles'},
    {'id': 'font', 'label': 'Fuentes'},
    {'id': 'dossier', 'label': 'Dossiers'},
    {'id': 'title', 'label': 'Títulos'},
    {'id': 'quill', 'label': 'Plumas'},
    {'id': 'boveda', 'label': 'Bóveda'},
  ];

  String _titleForId(List<ShopItem> items, String id, String fallback) {
    return items.where((e) => e.id == id).map((e) => e.title).firstOrNull ??
        fallback;
  }

  @override
  Widget build(BuildContext context) {
    final gameState = Provider.of<GameStateProvider>(context);
    final activeThemeTitle = _titleForId(
      ShopScreen.themes,
      gameState.activeThemeId,
      'Papel Prensa',
    );
    final activeFontTitle = _titleForId(
      ShopScreen.fonts,
      gameState.activeFontId,
      'Playfair',
    );
    final activeTitleName = _titleForId(
      ShopScreen.titles,
      gameState.activeTitleId,
      'Cronista Aprendiz',
    );
    final activeQuillName = _titleForId(
      ShopScreen.quills,
      gameState.activeQuillId,
      'Lápiz de Redacción',
    );

    final unlockedCount = ShopScreen.themes
        .followedBy(ShopScreen.fonts)
        .followedBy(ShopScreen.dossiers)
        .followedBy(ShopScreen.titles)
        .followedBy(ShopScreen.quills)
        .where((item) => gameState.isItemUnlocked(item.id))
        .length;

    return Scaffold(
      backgroundColor: EditorialTheme.background,
      body: SafeArea(
        child: Column(
          children: [
            // Header identical to Inicio / Explorar
            Padding(
              padding: const EdgeInsets.fromLTRB(12, 12, 20, 10),
              child: Row(
                children: [
                  if (ModalRoute.of(context)?.canPop ?? false)
                    IconButton(
                      visualDensity: VisualDensity.compact,
                      icon: const Icon(
                        Icons.arrow_back_sharp,
                        size: 20,
                        color: EditorialTheme.inkDark,
                      ),
                      onPressed: () => Navigator.pop(context),
                    )
                  else
                    const SizedBox(width: 8),
                  Expanded(
                    child: Text(
                      "Quiosco",
                      style: GoogleFonts.libreBaskerville(
                        fontSize: 19,
                        fontWeight: FontWeight.w700,
                        color: EditorialTheme.inkDark,
                      ),
                    ),
                  ),
                  Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 10,
                      vertical: 5,
                    ),
                    decoration: BoxDecoration(
                      color: EditorialTheme.surface,
                      border: Border.all(
                        color: EditorialTheme.borderLine,
                        width: 0.9,
                      ),
                    ),
                    child: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        const Icon(
                          Icons.monetization_on_outlined,
                          size: 14,
                          color: EditorialTheme.accent,
                        ),
                        const SizedBox(width: 5),
                        Text(
                          "${gameState.coins}",
                          style: GoogleFonts.plusJakartaSans(
                            fontSize: 12,
                            fontWeight: FontWeight.w700,
                            fontFeatures: const [FontFeature.tabularFigures()],
                            color: EditorialTheme.inkDark,
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
            Container(height: 0.8, color: EditorialTheme.borderLine),

            // Category filter strip matching Inicio pill style
            Container(
              color: EditorialTheme.background,
              padding: const EdgeInsets.symmetric(vertical: 10),
              child: SingleChildScrollView(
                scrollDirection: Axis.horizontal,
                physics: const BouncingScrollPhysics(),
                padding: const EdgeInsets.symmetric(horizontal: 20),
                child: Row(
                  children: _filters.map((f) {
                    final id = f['id']!;
                    final selected = _selectedFilter == id;
                    return Padding(
                      padding: const EdgeInsets.only(right: 8),
                      child: GestureDetector(
                        onTap: () {
                          HapticFeedback.selectionClick();
                          setState(() => _selectedFilter = id);
                        },
                        child: AnimatedContainer(
                          duration: const Duration(milliseconds: 160),
                          padding: const EdgeInsets.symmetric(
                            horizontal: 12,
                            vertical: 7,
                          ),
                          decoration: BoxDecoration(
                            border: Border(
                              bottom: BorderSide(
                                color: selected
                                    ? EditorialTheme.inkDark
                                    : Colors.transparent,
                                width: 1.5,
                              ),
                            ),
                          ),
                          child: Text(
                            f['label']!,
                            style: GoogleFonts.plusJakartaSans(
                              fontSize: 11.5,
                              fontWeight: selected
                                  ? FontWeight.w700
                                  : FontWeight.w600,
                              color: selected
                                  ? EditorialTheme.inkDark
                                  : EditorialTheme.textSecondary,
                            ),
                          ),
                        ),
                      ),
                    );
                  }).toList(),
                ),
              ),
            ),
            Container(height: 0.8, color: EditorialTheme.borderLine),

            // Body
            Expanded(
              child: ListView(
                physics: const BouncingScrollPhysics(),
                padding: const EdgeInsets.fromLTRB(20, 16, 20, 28),
                children: [
                  Padding(
                    padding: const EdgeInsets.only(bottom: 8),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          children: [
                            Expanded(
                              child: Text(
                                'MI EDICIÓN',
                                style: GoogleFonts.plusJakartaSans(
                                  fontSize: 9,
                                  fontWeight: FontWeight.w700,
                                  letterSpacing: 1.3,
                                  color: EditorialTheme.accent,
                                ),
                              ),
                            ),
                            Text(
                              '$unlockedCount / ${ShopScreen.totalCatalogCount}',
                              style: GoogleFonts.plusJakartaSans(
                                fontSize: 11,
                                color: EditorialTheme.textSecondary,
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(height: 9),
                        Text(
                          activeTitleName,
                          style: EditorialTheme.getEditorialFont(
                            fontId: gameState.activeFontId,
                            fontSize: 18,
                          ),
                        ),
                        const SizedBox(height: 5),
                        Text(
                          '$activeFontTitle · $activeThemeTitle · $activeQuillName',
                          style: GoogleFonts.plusJakartaSans(
                            fontSize: 11,
                            height: 1.5,
                            color: EditorialTheme.textSecondary,
                          ),
                        ),
                        const SizedBox(height: 12),
                        InkWell(
                          onTap: () =>
                              AdManager.showRewardedAdForCoins(context),
                          child: Padding(
                            padding: const EdgeInsets.symmetric(vertical: 9),
                            child: Row(
                              children: [
                                const Icon(
                                  Icons.play_circle_outline_rounded,
                                  size: 17,
                                  color: EditorialTheme.textSecondary,
                                ),
                                const SizedBox(width: 8),
                                Expanded(
                                  child: Text(
                                    'Patrocinio',
                                    style: GoogleFonts.plusJakartaSans(
                                      fontSize: 11,
                                    ),
                                  ),
                                ),
                                Text(
                                  '+50 monedas',
                                  style: GoogleFonts.plusJakartaSans(
                                    fontSize: 11,
                                    fontWeight: FontWeight.w600,
                                    color: EditorialTheme.accent,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                  if (_selectedFilter == 'todo' ||
                      _selectedFilter == 'theme') ...[
                    const SizedBox(height: 22),
                    _buildSectionHeader(
                      kicker: "PAPEL PRENSA · ${ShopScreen.themes.length}",
                      title: "Estilos de papel y tinta",
                    ),
                    const SizedBox(height: 10),
                    _buildShelf(
                      ShopScreen.themes,
                      (item) => _buildThemeCard(context, gameState, item),
                    ),
                  ],

                  if (_selectedFilter == 'todo' ||
                      _selectedFilter == 'font') ...[
                    const SizedBox(height: 22),
                    _buildSectionHeader(
                      kicker: "TIPOGRAFÍA · ${ShopScreen.fonts.length}",
                      title: "Fuentes de imprenta",
                    ),
                    const SizedBox(height: 10),
                    _buildShelf(
                      ShopScreen.fonts,
                      (item) => _buildFontCard(context, gameState, item),
                    ),
                  ],

                  if (_selectedFilter == 'todo' ||
                      _selectedFilter == 'dossier') ...[
                    const SizedBox(height: 22),
                    _buildSectionHeader(
                      kicker: "TEMÁTICAS · ${ShopScreen.dossiers.length}",
                      title: "Dossiers especializados",
                    ),
                    const SizedBox(height: 10),
                    _buildShelf(
                      ShopScreen.dossiers,
                      (item) => _buildDossierCard(context, gameState, item),
                    ),
                  ],

                  if (_selectedFilter == 'todo' ||
                      _selectedFilter == 'title') ...[
                    const SizedBox(height: 22),
                    _buildSectionHeader(
                      kicker: "RANGOS · ${ShopScreen.titles.length}",
                      title: "Títulos de redacción",
                    ),
                    const SizedBox(height: 10),
                    _buildShelf(
                      ShopScreen.titles,
                      (item) => _buildTitleCard(context, gameState, item),
                    ),
                  ],

                  if (_selectedFilter == 'todo' ||
                      _selectedFilter == 'quill') ...[
                    const SizedBox(height: 22),
                    _buildSectionHeader(
                      kicker: "COLECCIÓN · ${ShopScreen.quills.length}",
                      title: "Plumas y sellos",
                    ),
                    const SizedBox(height: 10),
                    _buildShelf(
                      ShopScreen.quills,
                      (item) => _buildQuillCard(context, gameState, item),
                    ),
                  ],

                  if (_selectedFilter == 'todo' ||
                      _selectedFilter == 'boveda') ...[
                    const SizedBox(height: 22),
                    _buildSectionHeader(
                      kicker: "BÓVEDA · ${IapService.storeProducts.length}",
                      title: "Monedas y pase VIP",
                    ),
                    const SizedBox(height: 10),
                    _buildShelf(
                      IapService.storeProducts,
                      (item) => _buildIapCard(context, gameState, item),
                    ),
                  ],
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildSectionHeader({required String kicker, required String title}) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          kicker,
          style: GoogleFonts.plusJakartaSans(
            fontSize: 9,
            fontWeight: FontWeight.w800,
            letterSpacing: 1.3,
            color: EditorialTheme.textSecondary,
          ),
        ),
        const SizedBox(height: 3),
        Text(
          title,
          style: GoogleFonts.libreBaskerville(
            fontSize: 16.5,
            fontWeight: FontWeight.w700,
            color: EditorialTheme.inkDark,
          ),
        ),
      ],
    );
  }

  Widget _buildShelf<T>(List<T> items, Widget Function(T item) builder) {
    // Leave part of the next cover visible to invite a horizontal swipe.
    final width = (MediaQuery.sizeOf(context).width * 0.60).clamp(190.0, 250.0);
    final textScale = MediaQuery.textScalerOf(context).scale(12) / 12;
    return Container(
      padding: const EdgeInsets.only(bottom: 12),
      decoration: const BoxDecoration(
        border: Border(bottom: BorderSide(color: Color(0xFFD8D5CE), width: 2)),
      ),
      child: SizedBox(
        height: 252 + (textScale - 1).clamp(0.0, 1.5) * 110,
        child: ListView.separated(
          key: ValueKey('shop-shelf-${items.first.hashCode}'),
          scrollDirection: Axis.horizontal,
          physics: const BouncingScrollPhysics(),
          itemCount: items.length,
          separatorBuilder: (_, _) => const SizedBox(width: 16),
          itemBuilder: (_, index) =>
              SizedBox(width: width, child: builder(items[index])),
        ),
      ),
    );
  }

  Widget _buildCover({
    required Widget child,
    Color color = const Color(0xFFF3F1EB),
  }) => Container(
    height: 94,
    width: double.infinity,
    alignment: Alignment.center,
    color: color,
    child: child,
  );

  Widget _buildEditorialCardShell({
    required Widget header,
    required Widget preview,
    required Widget body,
    required Widget footer,
    VoidCallback? onTap,
  }) {
    return Material(
      color: Colors.white,
      child: InkWell(
        onTap: onTap,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            preview,
            Padding(
              padding: const EdgeInsets.only(top: 12, bottom: 8),
              child: header,
            ),
            Expanded(child: body),
            const SizedBox(height: 8),
            footer,
          ],
        ),
      ),
    );
  }

  Widget _buildActionBar({
    required String label,
    required IconData icon,
    required Color bgColor,
    required Color fgColor,
    Color? borderColor,
  }) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 9, vertical: 7),
      decoration: BoxDecoration(
        color: bgColor,
        border: Border.all(color: borderColor ?? bgColor, width: 0.8),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Expanded(
            child: Text(
              label,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: GoogleFonts.plusJakartaSans(
                fontSize: 9.5,
                fontWeight: FontWeight.w800,
                letterSpacing: 0.7,
                color: fgColor,
              ),
            ),
          ),
          const SizedBox(width: 4),
          Icon(icon, size: 12, color: fgColor),
        ],
      ),
    );
  }

  Widget _buildThemeCard(
    BuildContext context,
    GameStateProvider gameState,
    ShopItem item,
  ) {
    final isUnlocked = gameState.isItemUnlocked(item.id);
    final isEquipped = gameState.activeThemeId == item.id;
    final bgVal = item.data?['bg'] as int? ?? 0xFFF7F5EF;
    final inkVal = item.data?['ink'] as int? ?? 0xFF202124;
    final accVal = item.data?['accent'] as int? ?? 0xFFD9A63A;

    void handleTap() {
      if (isEquipped) return;
      if (isUnlocked) {
        gameState.equipTheme(item.id);
      } else if (gameState.coins >= item.price) {
        gameState.buyShopItem(item.id, item.price);
        gameState.equipTheme(item.id);
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            backgroundColor: EditorialTheme.success,
            content: Text("¡Has adquirido ${item.title}!"),
          ),
        );
      } else {
        _showNeedCoinsSnackBar(context);
      }
    }

    return _buildEditorialCardShell(
      preview: _buildCover(
        color: Color(bgVal),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(
              'EL CRUCIGRAMISTA',
              style: GoogleFonts.libreBaskerville(
                fontSize: 10,
                fontWeight: FontWeight.w700,
                color: Color(inkVal),
              ),
            ),
            const SizedBox(height: 9),
            SizedBox(
              width: 56,
              height: 40,
              child: GridView.count(
                crossAxisCount: 7,
                physics: const NeverScrollableScrollPhysics(),
                children: List.generate(
                  35,
                  (i) => Container(
                    margin: const EdgeInsets.all(0.5),
                    decoration: BoxDecoration(
                      color: [3, 7, 12, 18, 27, 31].contains(i)
                          ? Color(inkVal)
                          : null,
                      border: Border.all(
                        color: Color(inkVal).withValues(alpha: 0.5),
                        width: 0.5,
                      ),
                    ),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
      onTap: handleTap,
      header: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            "PAPEL",
            style: GoogleFonts.plusJakartaSans(
              fontSize: 8.5,
              fontWeight: FontWeight.w800,
              letterSpacing: 1.2,
              color: isEquipped
                  ? EditorialTheme.accent
                  : EditorialTheme.textSecondary,
            ),
          ),
          Row(
            children: [
              Container(
                width: 14,
                height: 14,
                decoration: BoxDecoration(
                  color: Color(bgVal),
                  border: Border.all(color: EditorialTheme.inkDark, width: 0.7),
                ),
              ),
              const SizedBox(width: 3),
              Container(
                width: 9,
                height: 14,
                decoration: BoxDecoration(
                  color: Color(inkVal),
                  border: Border.all(
                    color: EditorialTheme.borderLine,
                    width: 0.5,
                  ),
                ),
              ),
              const SizedBox(width: 3),
              Container(width: 9, height: 14, color: Color(accVal)),
            ],
          ),
        ],
      ),
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            item.title,
            maxLines: 2,
            overflow: TextOverflow.ellipsis,
            style: GoogleFonts.plusJakartaSans(
              fontSize: 13.5,
              fontWeight: FontWeight.w700,
              color: EditorialTheme.inkDark,
            ),
          ),
          const SizedBox(height: 3),
          Text(
            item.description,
            maxLines: 2,
            overflow: TextOverflow.ellipsis,
            style: GoogleFonts.plusJakartaSans(
              fontSize: 10.5,
              height: 1.3,
              color: EditorialTheme.textSecondary,
            ),
          ),
        ],
      ),
      footer: isEquipped
          ? _buildActionBar(
              label: "EN USO",
              icon: Icons.check_sharp,
              bgColor: const Color(0xFFEDEDED),
              fgColor: EditorialTheme.inkDark,
              borderColor: EditorialTheme.inkDark,
            )
          : isUnlocked
          ? _buildActionBar(
              label: "USAR",
              icon: Icons.arrow_forward_sharp,
              bgColor: EditorialTheme.primary,
              fgColor: Colors.white,
            )
          : _buildActionBar(
              label: "${item.price} MON.",
              icon: Icons.arrow_forward_sharp,
              bgColor: const Color(0xFFF4F3EF),
              fgColor: EditorialTheme.inkDark,
            ),
    );
  }

  Widget _buildFontCard(
    BuildContext context,
    GameStateProvider gameState,
    ShopItem item,
  ) {
    final isUnlocked = gameState.isItemUnlocked(item.id);
    final isEquipped = gameState.activeFontId == item.id;

    void handleTap() {
      if (isEquipped) return;
      if (isUnlocked) {
        gameState.equipFont(item.id);
      } else if (gameState.coins >= item.price) {
        gameState.buyShopItem(item.id, item.price);
        gameState.equipFont(item.id);
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            backgroundColor: EditorialTheme.success,
            content: Text("¡Tipografía ${item.title} activada!"),
          ),
        );
      } else {
        _showNeedCoinsSnackBar(context);
      }
    }

    return _buildEditorialCardShell(
      preview: _buildCover(
        child: Text(
          'Aa',
          style: EditorialTheme.getEditorialFont(
            fontId: item.id,
            fontSize: 48,
            fontWeight: FontWeight.w400,
          ),
        ),
      ),
      onTap: handleTap,
      header: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            "FUENTE",
            style: GoogleFonts.plusJakartaSans(
              fontSize: 8.5,
              fontWeight: FontWeight.w800,
              letterSpacing: 1.2,
              color: isEquipped
                  ? EditorialTheme.accent
                  : EditorialTheme.textSecondary,
            ),
          ),
          Text(
            "Aa Gg",
            style: EditorialTheme.getEditorialFont(
              fontId: item.id,
              fontSize: 13,
              fontWeight: FontWeight.w700,
              color: EditorialTheme.inkDark,
            ),
          ),
        ],
      ),
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            item.title,
            maxLines: 2,
            overflow: TextOverflow.ellipsis,
            style: EditorialTheme.getEditorialFont(
              fontId: item.id,
              fontSize: 14,
              fontWeight: FontWeight.w700,
              color: EditorialTheme.inkDark,
            ),
          ),
          const SizedBox(height: 3),
          Text(
            item.description,
            maxLines: 2,
            overflow: TextOverflow.ellipsis,
            style: GoogleFonts.plusJakartaSans(
              fontSize: 10.5,
              height: 1.3,
              color: EditorialTheme.textSecondary,
            ),
          ),
        ],
      ),
      footer: isEquipped
          ? _buildActionBar(
              label: "ACTIVA",
              icon: Icons.check_sharp,
              bgColor: const Color(0xFFEDEDED),
              fgColor: EditorialTheme.inkDark,
              borderColor: EditorialTheme.inkDark,
            )
          : isUnlocked
          ? _buildActionBar(
              label: "ACTIVAR",
              icon: Icons.arrow_forward_sharp,
              bgColor: EditorialTheme.primary,
              fgColor: Colors.white,
            )
          : _buildActionBar(
              label: "${item.price} MON.",
              icon: Icons.arrow_forward_sharp,
              bgColor: const Color(0xFFF4F3EF),
              fgColor: EditorialTheme.inkDark,
            ),
    );
  }

  Widget _buildDossierCard(
    BuildContext context,
    GameStateProvider gameState,
    ShopItem item,
  ) {
    final isUnlocked = gameState.isItemUnlocked(item.id);
    final category = item.data?['category'] as String? ?? 'Todos';

    void handleTap() {
      if (isUnlocked) {
        gameState.startNewLevel(title: category, category: category);
        Navigator.push(
          context,
          MaterialPageRoute(builder: (ctx) => const CrosswordGameScreen()),
        );
      } else if (gameState.coins >= item.price) {
        gameState.buyShopItem(item.id, item.price);
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            backgroundColor: EditorialTheme.success,
            content: Text("¡Dossier ${item.title} desbloqueado!"),
          ),
        );
      } else {
        _showNeedCoinsSnackBar(context);
      }
    }

    return _buildEditorialCardShell(
      preview: _buildCover(
        child: Icon(
          Icons.menu_book_outlined,
          size: 42,
          color: EditorialTheme.primary,
        ),
      ),
      onTap: handleTap,
      header: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            "DOSSIER",
            style: GoogleFonts.plusJakartaSans(
              fontSize: 8.5,
              fontWeight: FontWeight.w800,
              letterSpacing: 1.2,
              color: isUnlocked
                  ? EditorialTheme.success
                  : EditorialTheme.accent,
            ),
          ),
          const Icon(
            Icons.menu_book_outlined,
            size: 14,
            color: EditorialTheme.inkDark,
          ),
        ],
      ),
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            item.title,
            maxLines: 2,
            overflow: TextOverflow.ellipsis,
            style: GoogleFonts.plusJakartaSans(
              fontSize: 13.5,
              fontWeight: FontWeight.w700,
              color: EditorialTheme.inkDark,
            ),
          ),
          const SizedBox(height: 3),
          Text(
            item.description,
            maxLines: 2,
            overflow: TextOverflow.ellipsis,
            style: GoogleFonts.plusJakartaSans(
              fontSize: 10.5,
              height: 1.3,
              color: EditorialTheme.textSecondary,
            ),
          ),
        ],
      ),
      footer: isUnlocked
          ? _buildActionBar(
              label: "JUGAR TEMA",
              icon: Icons.arrow_forward_sharp,
              bgColor: const Color(0xFFEDEDED),
              fgColor: EditorialTheme.inkDark,
              borderColor: EditorialTheme.success,
            )
          : _buildActionBar(
              label: "${item.price} MON.",
              icon: Icons.arrow_forward_sharp,
              bgColor: const Color(0xFFF4F3EF),
              fgColor: EditorialTheme.inkDark,
            ),
    );
  }

  Widget _buildTitleCard(
    BuildContext context,
    GameStateProvider gameState,
    ShopItem item,
  ) {
    final isUnlocked = gameState.isItemUnlocked(item.id);
    final isEquipped = gameState.activeTitleId == item.id;

    void handleTap() {
      if (isEquipped) return;
      if (isUnlocked) {
        gameState.equipTitle(item.id);
      } else if (gameState.coins >= item.price) {
        gameState.buyShopItem(item.id, item.price);
        gameState.equipTitle(item.id);
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            backgroundColor: EditorialTheme.success,
            content: Text("¡Has obtenido el título de ${item.title}!"),
          ),
        );
      } else {
        _showNeedCoinsSnackBar(context);
      }
    }

    return _buildEditorialCardShell(
      preview: _buildCover(
        child: Icon(
          Icons.workspace_premium_outlined,
          size: 42,
          color: EditorialTheme.accent,
        ),
      ),
      onTap: handleTap,
      header: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            "RANGO",
            style: GoogleFonts.plusJakartaSans(
              fontSize: 8.5,
              fontWeight: FontWeight.w800,
              letterSpacing: 1.2,
              color: isEquipped
                  ? EditorialTheme.accent
                  : EditorialTheme.textSecondary,
            ),
          ),
          Icon(
            isEquipped ? Icons.military_tech : Icons.workspace_premium_outlined,
            size: 14,
            color: isEquipped ? EditorialTheme.accent : EditorialTheme.inkDark,
          ),
        ],
      ),
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            item.title,
            maxLines: 2,
            overflow: TextOverflow.ellipsis,
            style: GoogleFonts.plusJakartaSans(
              fontSize: 13.5,
              fontWeight: FontWeight.w700,
              color: EditorialTheme.inkDark,
            ),
          ),
          const SizedBox(height: 3),
          Text(
            item.description,
            maxLines: 2,
            overflow: TextOverflow.ellipsis,
            style: GoogleFonts.plusJakartaSans(
              fontSize: 10.5,
              height: 1.3,
              color: EditorialTheme.textSecondary,
            ),
          ),
        ],
      ),
      footer: isEquipped
          ? _buildActionBar(
              label: "EQUIPADO",
              icon: Icons.check_sharp,
              bgColor: const Color(0xFFEDEDED),
              fgColor: EditorialTheme.inkDark,
              borderColor: EditorialTheme.inkDark,
            )
          : isUnlocked
          ? _buildActionBar(
              label: "EQUIPAR",
              icon: Icons.arrow_forward_sharp,
              bgColor: EditorialTheme.primary,
              fgColor: Colors.white,
            )
          : _buildActionBar(
              label: "${item.price} MON.",
              icon: Icons.arrow_forward_sharp,
              bgColor: const Color(0xFFF4F3EF),
              fgColor: EditorialTheme.inkDark,
            ),
    );
  }

  Widget _buildQuillCard(
    BuildContext context,
    GameStateProvider gameState,
    ShopItem item,
  ) {
    final isUnlocked = gameState.isItemUnlocked(item.id);
    final isEquipped = gameState.activeQuillId == item.id;

    void handleTap() {
      if (isEquipped) return;
      if (isUnlocked) {
        gameState.equipQuill(item.id);
      } else if (gameState.coins >= item.price) {
        gameState.buyShopItem(item.id, item.price);
        gameState.equipQuill(item.id);
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            backgroundColor: EditorialTheme.success,
            content: Text("¡Has añadido ${item.title} a tu estuche!"),
          ),
        );
      } else {
        _showNeedCoinsSnackBar(context);
      }
    }

    return _buildEditorialCardShell(
      preview: _buildCover(
        child: Icon(
          Icons.draw_outlined,
          size: 42,
          color: EditorialTheme.primary,
        ),
      ),
      onTap: handleTap,
      header: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            "PLUMA",
            style: GoogleFonts.plusJakartaSans(
              fontSize: 8.5,
              fontWeight: FontWeight.w800,
              letterSpacing: 1.2,
              color: isEquipped
                  ? EditorialTheme.accent
                  : EditorialTheme.textSecondary,
            ),
          ),
          Icon(
            Icons.edit_outlined,
            size: 14,
            color: isEquipped ? EditorialTheme.accent : EditorialTheme.inkDark,
          ),
        ],
      ),
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            item.title,
            maxLines: 2,
            overflow: TextOverflow.ellipsis,
            style: GoogleFonts.plusJakartaSans(
              fontSize: 13.5,
              fontWeight: FontWeight.w700,
              color: EditorialTheme.inkDark,
            ),
          ),
          const SizedBox(height: 3),
          Text(
            item.description,
            maxLines: 2,
            overflow: TextOverflow.ellipsis,
            style: GoogleFonts.plusJakartaSans(
              fontSize: 10.5,
              height: 1.3,
              color: EditorialTheme.textSecondary,
            ),
          ),
        ],
      ),
      footer: isEquipped
          ? _buildActionBar(
              label: "EN MANO",
              icon: Icons.check_sharp,
              bgColor: const Color(0xFFEDEDED),
              fgColor: EditorialTheme.inkDark,
              borderColor: EditorialTheme.inkDark,
            )
          : isUnlocked
          ? _buildActionBar(
              label: "USAR",
              icon: Icons.arrow_forward_sharp,
              bgColor: EditorialTheme.primary,
              fgColor: Colors.white,
            )
          : _buildActionBar(
              label: "${item.price} MON.",
              icon: Icons.arrow_forward_sharp,
              bgColor: const Color(0xFFF4F3EF),
              fgColor: EditorialTheme.inkDark,
            ),
    );
  }

  Widget _buildIapCard(
    BuildContext context,
    GameStateProvider gameState,
    IapItem item,
  ) {
    final isVip = item.isVipPackage;
    final isSubscribed = gameState.hasNoAds && isVip;

    return _buildEditorialCardShell(
      preview: _buildCover(
        child: Icon(
          isVip ? Icons.workspace_premium_outlined : Icons.toll_outlined,
          size: 42,
          color: EditorialTheme.accent,
        ),
      ),
      onTap: isSubscribed
          ? null
          : () => IapService.processPurchase(context, item),
      header: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            isVip ? "PASE VIP" : "FONDO",
            style: GoogleFonts.plusJakartaSans(
              fontSize: 8.5,
              fontWeight: FontWeight.w800,
              letterSpacing: 1.2,
              color: isVip ? EditorialTheme.accent : EditorialTheme.primary,
            ),
          ),
          Icon(
            isVip ? Icons.workspace_premium : Icons.monetization_on_outlined,
            size: 14,
            color: isVip ? EditorialTheme.accent : EditorialTheme.inkDark,
          ),
        ],
      ),
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            item.title,
            maxLines: 2,
            overflow: TextOverflow.ellipsis,
            style: GoogleFonts.plusJakartaSans(
              fontSize: 13.5,
              fontWeight: FontWeight.w700,
              color: EditorialTheme.inkDark,
            ),
          ),
          const SizedBox(height: 3),
          Text(
            item.description,
            maxLines: 2,
            overflow: TextOverflow.ellipsis,
            style: GoogleFonts.plusJakartaSans(
              fontSize: 10.5,
              height: 1.3,
              color: EditorialTheme.textSecondary,
            ),
          ),
        ],
      ),
      footer: isSubscribed
          ? _buildActionBar(
              label: "VIP ACTIVO",
              icon: Icons.check_sharp,
              bgColor: const Color(0xFFEDEDED),
              fgColor: EditorialTheme.inkDark,
              borderColor: EditorialTheme.inkDark,
            )
          : _buildActionBar(
              label: item.price,
              icon: Icons.arrow_forward_sharp,
              bgColor: isVip ? EditorialTheme.inkDark : EditorialTheme.primary,
              fgColor: Colors.white,
            ),
    );
  }

  static void _showNeedCoinsSnackBar(BuildContext context) {
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        backgroundColor: EditorialTheme.error,
        content: Text(
          "No tienes suficientes Monedas. ¡Completa eventos diarios o crucigramas!",
        ),
      ),
    );
  }
}
