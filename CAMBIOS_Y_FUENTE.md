# Cambios respecto a Kerosene original y cómo se compiló

Este documento explica, para revisores y usuarios, **qué se modificó** respecto a
Kerosene 0.10.2-alpha y **cómo se generó** el `Kerosene.asi` incluido. El objetivo es que
cualquiera pueda auditar que no hay código malicioso ni cambios de comportamiento: solo se
añadió el idioma español al registro de idiomas y se tradujo el texto.

## Base utilizada

- **Proyecto:** Kerosene 0.10.2-alpha, de ACDevkit y colaboradores.
- **Origen:** código fuente del paquete oficial `Kerosene-0.10.2-alpha` (MIT), compilado con
  `build.bat` (MSVC, x64).
- **Fecha de compilación:** 11/12/2026.
- **Binario resultante:** `archivos/Kerosene.asi` (2.775.552 bytes).
- **SHA-256:** `fa6f27f601b7d9a9125fdf057346b354a1bb494de01c286141882e87c7946d5f`.

No se modificó ninguna función del juego, ningún native, ningún hook, ni se añadió código de
red, telemetría o descarga. Los cambios son de internacionalización y de documentación.

## Archivos modificados

### `src/i18n.cpp` — registro de idiomas

Se sustituyó el idioma fijo (`en-US` / `zh-CN`) por una tabla de idiomas incluidos:

```cpp
struct Locale { const char* code; const char* name; };
const Locale kLocales[] = {
    {"en-US", "English (US)"},
    {"zh-CN", "简体中文"},
    {"es-419", "Español (LatAm)"},
};
```

- `setLanguage()` ahora acepta cualquier código de `kLocales` (antes solo `zh-CN`; cualquier
  otro valor caía a inglés).
- Se añadieron `languages()`, `languageCode(int)`, `languageName(int)` y `languageIndex(const
  std::string&)` para que el menú muestre los nombres y guarde el código correcto.
- El resto del cargador no cambió: sigue validando los `%d` / `%s` / `%%` contra el inglés y
  descartando traducciones incompatibles.

### `src/core.h` — declaraciones

Se declararon las funciones nuevas de `i18n` (código, nombre e índice de idioma).

### `src/settings.cpp` — fila «Language»

- La posición inicial del idioma se calcula con `i18n::languageIndex(s.language)` (antes:
  `s.language == "zh-CN" ? 1 : 0`).
- Al elegir un idioma se guarda `i18n::languageCode(...)` y la notificación muestra el nombre
  del idioma.

### `src/main.cpp` — descripción del menú

La descripción de **Menu Settings** ahora menciona los tres idiomas:
«…language (English, Simplified Chinese or Latin American Spanish)…».

### `data/locales/es-419.ini` — nuevo

Traducción completa al español latinoamericano, en UTF-8, con el mismo formato `clave=valor`
que los demás archivos de idioma. Se añadió su clave nueva (`text.AC8955B3AF1158BA`) también a
`en-US.ini` y `zh-CN.ini` para que el chino siga mostrando esa descripción traducida.

### `tools/validate_locales.py` — validación

El validador del proyecto ahora revisa también `es-419.ini`.

### Documentación

`README.md`, `docs/TRANSLATING.md`, `docs/DEVELOPING.md` y `CHANGELOG.md` del proyecto se
actualizaron para documentar el idioma nuevo.

## Cobertura de la traducción

`data/locales/es-419.ini` contiene **13.354 entradas**:

| Bloque | Entradas | Contenido |
|---|---:|---|
| `text.*` | 2.079 | Todos los textos de menús, descripciones, notificaciones y opciones |
| `name.category.*` | 1.686 | Categorías, títulos y etiquetas |
| `name.weapon.*` | 289 | Armas |
| `name.vehicle_variant.*` | 25 | Variantes (policía, militar, taxi…) |
| `name.animation.*` | 1.424 | Animaciones y escenarios |
| `name.location.*` | 1.540 | Lugares |
| `name.wardrobe_item.*` | 6.311 | Prendas y accesorios |

Los **nombres de modelos de vehículo y de peatón** (`name.vehicle.*`, `name.ped.*`) se dejan en
inglés a propósito: son nombres propios e identificadores técnicos, igual que en las
localizaciones oficiales de GTA. Cualquier clave ausente muestra el inglés automáticamente.

Terminología: *vehículo/auto, munición, dinero/efectivo, blindaje, guardar, policía, nivel de
búsqueda, teletransportar, guardaespaldas, peatón, PNJ, vestuario, teclas rápidas*; sin
modismos de España (se revisaron y corrigieron *mando → control*, *pulsa → presiona*,
*furgonetas → camionetas*, *stick → palanca*, etc.).

## Verificación

1. **Validación del proyecto:** `python tools/validate_locales.py`
   → `OK: 16000 English keys; locale files have valid format placeholders`.
2. **Simulación exacta del cargador C++** (misma función de comprobación de `i18n.cpp`, leída
   contra los archivos reales): 13.354 entradas, **0 descartadas**.
3. **Compilación:** `build.bat` con MSVC (VS 2022/2026 Build Tools, x64, `/std:c++17 /O2 /MT
   /LD /utf-8`) → `build\Kerosene.asi`, sin errores ni avisos nuevos.

## Fuente y reproducción

El código de Kerosene es MIT. Los cambios descritos son los únicos; cualquiera puede
reproducir el binario partiendo del código oficial de Kerosene 0.10.2-alpha y:

1. añadiendo la tabla `kLocales` y las funciones de idioma en `src/i18n.cpp` / `src/core.h`;
2. usando `i18n::languageIndex` / `languageCode` / `languageName` en `src/settings.cpp`;
3. copiando `data/locales/es-419.ini` del paquete;
4. compilando con `build.bat`.

Si necesitas el parche exacto o quieres revisar el código, abre un issue en el repositorio de la
traducción y se te facilita.

## Fuente del overlay y caracteres UTF-8

La fuente **Pricedown** (los títulos) solo tiene glifos ASCII 32–126 (`data/pricedown/metrics.txt`),
pero Kerosene ya resuelve el texto no latino con la **fuente normal de ViceHook**, que recibe
UTF-8: es el mismo camino que usa el chino simplificado. Además, un título con tildes o ñ pasa
automáticamente a esa fuente (`ui.cpp`: `if (pd::ready() && !hasNonAscii(title))`). Por eso esta
traducción **conserva las tildes y la ñ** en lugar de degradarlas a ASCII.
