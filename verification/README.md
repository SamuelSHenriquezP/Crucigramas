# Verificación visual de portada y kiosco

Las capturas `home-redesign.png`, `challenge-redesign.png` y `shop-shelves-redesign.png` se generan con `flutter test test/editorial_layout_test.dart`.

La prueba comprueba títulos completos a 320, 360 y 430 píxeles de ancho, el tamaño compacto del reto y la compra/equipamiento desde un carrusel con texto al 130 %. Los archivos de `fonts/` son las fuentes originales que ya utiliza `google_fonts`, descargadas desde `fonts.gstatic.com` para representar la interfaz y simular sus peticiones sin red. `fonts/manifest.json` relaciona sus hashes originales con los archivos locales. Estas fuentes son material de verificación y no se añaden al paquete de la aplicación.

Para regenerarlas, ejecutar `python verification/prepare_fonts.py` desde la raíz de Crucigramas después de instalar las dependencias. El script lee la versión instalada de `google_fonts` desde `.dart_tool/package_config.json`.
