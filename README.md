# Kerosene · Traducción al Español (LatAm) — v0.10.2-alpha

> **Note for PortWatch moderators (English):** this repository is an **unofficial, community-made Latin
> American Spanish (es-419) translation** of **Kerosene**, a single-player GTA VI menu/trainer released
> under the MIT licence. It is **not affiliated** with Rockstar Games, Take-Two Interactive, ACDevkit or
> the Kerosene team, and it contains **no game files**. The package ships a rebuilt `Kerosene.asi` made
> from the upstream MIT source (only the language registry and one UI description changed) plus the
> locale file `data/locales/es-419.ini`. Upstream project: <https://github.com/ACDevkit/Kerosene> (MIT).
> Translator: **cizana9804** · Support: <https://buymeacoffee.com/cizana9804>

---

## ¿Qué es esto?

Esta es una **traducción comunitaria, no oficial, al español latinoamericano (es-419)** de
**Kerosene 0.10.2-alpha**, el menú de mods para el modo historia de **GTA VI** (build de Xbox Series
1.0.2.1) que corre sobre **ViceHook** en emuladores como **VODKA Launcher**, **LarpCity (larp)**,
larp-amd, MiniXS, Nerr, darner, VIctory o foxhound.

No es un mod nuevo ni un menú distinto: es **el mismo Kerosene**, con todos sus textos, descripciones,
notificaciones, opciones, categorías, armas, animaciones, ubicaciones y prendas de vestir traducidos al
español latinoamericano, con la terminología de la saga (*vehículo*, *auto*, *munición*, *dinero*,
*blindaje*, *guardar*, *policía*, *nivel de búsqueda*…) y sin modismos de España.

- **Idioma:** Español (LatAm) — código `es-419`.
- **Versión traducida:** Kerosene **0.10.2-alpha** (12/2026).
- **Traductor:** [cizana9804](https://github.com/cizana9804).
- **Proyecto original:** [ACDevkit/Kerosene](https://github.com/ACDevkit/Kerosene) · [kerosene.gg](https://kerosene.gg).
- **Licencia:** MIT (ver [`LICENSE`](LICENSE)).
- **Solo modo historia.** Kerosene nunca toca el modo online. Este paquete no incluye ni enlaza archivos del juego.

## Requisitos

| Requisito | Detalle |
|---|---|
| Juego | GTA VI, build de Xbox Series **1.0.2.1** (la que soporta Kerosene 0.10.2). |
| Emulador | **VODKA Launcher** (`vodka-win64\mods`) o **LarpCity / larp** (`Larp\mods`). También funciona en los demás entornos que cargan Kerosene. |
| ViceHook | **Obligatorio.** Viene con el Kerosene original; si ya tenías Kerosene instalado, ya lo tienes. |
| Windows | Windows 10 u 11 de 64 bits. |

> Este paquete **no incluye ViceHook.dll**: es una traducción y una recompilación de Kerosene, no una
> redistribución del hook. Si nunca instalaste Kerosene, instala primero el Kerosene original y luego
> aplica esta traducción encima.

## Contenido del paquete

```
release_kerosene_es/
├─ Instalar_Kerosene_ES.bat      Instalador automático (busca VODKA/LarpCity, respalda y copia)
├─ README.md                     Este archivo
├─ LICENSE                       Licencia MIT de Kerosene (ACDevkit y colaboradores)
├─ CREDITOS.txt                  Créditos completos y agradecimientos
├─ TERCEROS.txt                  Avisos y licencias de material de terceros (NativeDB, landmarks, ViceHook…)
├─ CAMBIOS_Y_FUENTE.md           Qué se cambió respecto al Kerosene original y cómo se compiló
├─ SHA256SUMS.txt                Huellas SHA-256 de los archivos principales
└─ archivos/
   ├─ Kerosene.asi               Plugin compilado con el idioma español incluido
   └─ Kerosene/                  Datos del menú (locales, banner, pricedown, themes y listas)
      ├─ locales/en-US.ini
      ├─ locales/es-419.ini      Traducción completa al español latinoamericano
      ├─ locales/zh-CN.ini
      ├─ banner.png
      ├─ pricedown/
      ├─ themes/
      └─ locations.txt · peds.txt · scenarios.txt · vehicles.txt · weapons.txt
```

## Instalación automática (recomendada)

1. **Cierra GTA VI, VODKA y LarpCity.** Si el juego está abierto, `Kerosene.asi` no se puede reemplazar.
2. Descomprime el ZIP completo en cualquier carpeta (por ejemplo, el Escritorio). No separes el `.bat`
   de la carpeta `archivos`.
3. Haz doble clic en **`Instalar_Kerosene_ES.bat`**.
4. El instalador:
   - busca automáticamente carpetas `vodka-win64\mods` y `Larp\mods` en el Escritorio, Descargas,
     Documentos, OneDrive, `%LOCALAPPDATA%` y los discos locales;
   - te muestra las que encuentre, con su estado (ViceHook sí/no, Kerosene ya instalado sí/no);
   - te deja elegir una, o pegar/arrastrar manualmente la ruta de tu carpeta `mods`;
   - **guarda un respaldo** (`Kerosene.asi.bak` y una copia `Kerosene_bak_FECHA`) antes de copiar;
   - copia los archivos nuevos **sin borrar** tus `settings.ini`, `state.ini`, `outfits.ini`,
     `saved_npcs.ini`, marcadores ni atuendos guardados;
   - comprueba que `Kerosene.asi` y `locales\es-419.ini` hayan quedado en su sitio y muestra un resumen.
5. Abre el juego y activa el idioma (siguiente apartado).

> El instalador no necesita permisos de administrador si tu carpeta de mods está en tu perfil de
> usuario (lo normal). Si instalaste el emulador en `C:\Program Files`, ejecútalo como administrador.

## Instalación manual

1. Cierra el juego y el emulador.
2. Localiza tu carpeta de mods:
   - **VODKA Launcher:** `...\vodka-win64\mods`
   - **LarpCity / larp:** `...\Larp\mods` (o la carpeta `mods` de tu fork de larp)
3. Copia dentro de esa carpeta:
   - `archivos\Kerosene.asi`
   - la carpeta `archivos\Kerosene` (completa)
4. Si ya había un Kerosene, renombra antes `Kerosene.asi` a `Kerosene.asi.bak` y haz una copia de la
   carpeta `Kerosene` si quieres conservar la versión anterior.

## Activar el español

1. Abre el juego y espera la notificación de que Kerosene está listo.
2. Abre el menú (por defecto **F4** en larp/LarpCity y **F4** en Vodka; **F7** en VIctory; **F6** en darner).
3. Ve a **Ajustes del menú → Idioma** y elige **Español (LatAm)**.
4. Recarga Kerosene (ViceHook, tecla **Insert**) o reinicia el juego.

También puedes fijarlo a mano en `Kerosene\settings.ini`:

```ini
language=es-419
```

## Desinstalar o volver atrás

- **Volver al Kerosene anterior:** borra `Kerosene.asi` y renombra `Kerosene.asi.bak` a `Kerosene.asi`.
  La carpeta `Kerosene_bak_FECHA` contiene los datos anteriores por si necesitas restaurarlos.
- **Quitar la traducción sin tocar el menú:** en `Kerosene\settings.ini` pon `language=en-US` (o
  `zh-CN`), o cambia el idioma desde Ajustes del menú.
- **Desinstalar Kerosene por completo:** borra `Kerosene.asi` y la carpeta `Kerosene` de `mods`.

## Avisos importantes

- **No uses el `update.bat` del Kerosene original con esta traducción.** El actualizador descarga la
  versión oficial (inglés/chino) y reemplazaría este `Kerosene.asi` y el archivo `es-419.ini`. Para
  actualizar, espera a que esta traducción publique su propia versión.
- **Solo modo historia.** No uses Kerosene en sesiones online.
- Esta traducción se apoya en el sistema de traducciones de Kerosene (0.10.0) y en el mismo mecanismo
  que usa el chino simplificado. Las tildes y la ñ se dibujan correctamente con la fuente del overlay;
  los títulos con acentos pasan de la fuente Pricedown a la fuente normal, igual que el chino.
- Los nombres de **modelos de vehículo y de peatón** se dejan en su idioma original: son nombres
  propios e identificadores técnicos, como en las localizaciones oficiales de GTA.

## Créditos

Traducción al español latinoamericano y paquete de distribución: **cizana9804**.

**Kerosene** es un proyecto de **ACDevkit y colaboradores**, publicado bajo licencia MIT en
<https://github.com/ACDevkit/Kerosene> (espejo: <https://git.kerosene.gg/ACDevKit/Kerosene>; web:
<https://kerosene.gg>). Sin su trabajo no existiría este paquete. Créditos principales:

- **ACDevkit y todos los colaboradores de Kerosene** — el menú, el código y las herramientas.
- **xuanwoa** ([PR #15](https://github.com/ACDevkit/Kerosene/pull/15)) — el sistema de traducciones
  (`src/i18n.cpp`, `data/locales`, `docs/TRANSLATING.md`, `tools/validate_locales.py`) y la traducción
  al chino simplificado, sobre la que se apoya esta traducción.
- **wangziyi12939** — el trabajo independiente de zh-CN (ancho y salto de línea CJK, títulos no latinos
  en la fuente normal) que sigue el texto chino.
- **Ethan Aldrich / ViceHook** (<https://github.com/0x000NULL/vicehook>, MIT) — el hook y el overlay
  sobre el que corre Kerosene.
- **ScriptHook VI / GTA VI NativeDB** (CC BY 4.0) — nombres y firmas de natives.
- **GTA VI Landmarks Data** (CC BY 4.0, gtadb.org) — posiciones de las ubicaciones.
- **woxa99, Gamen0ut, Marek-Codex, lixiangwuxian, Kyuhl, Modmee, KLVS, Z-ROX, holdmysocks,
  wangziyi12939, dschmidt10, NaVAWU, lemonteaau, arcalone, nvianin, KillianG, letilav0/VISE,
  oakboat/gta6master, worldsmithh y los demás colaboradores** — las funciones, la investigación y los
  ports que forman Kerosene.
- **Los autores de los emuladores** (VODKA, larp/LarpCity, VIctory, darner, etc.) — hacen posible
  ejecutar el juego en PC.

La lista completa y detallada está en el `README.md` y el `release\THIRD-PARTY.txt` del proyecto
original; en este paquete se incluye como **`TERCEROS.txt`**. Este paquete conserva la licencia MIT y
los avisos de terceros.

## Licencia

Kerosene es **MIT**: copyright (c) 2026 ACDevkit y los colaboradores de Kerosene. Se incluye el texto
completo en [`LICENSE`](LICENSE). Puedes copiar, modificar y redistribuir el software siempre que
conserves el aviso de copyright y la licencia. Este paquete es un trabajo derivado no oficial y se
distribuye **tal cual**, sin garantía.

**No afiliado a Rockstar Games ni a Take-Two Interactive.** GTA y Grand Theft Auto son marcas de sus
propietarios. No se incluyen archivos del juego.

## Verificación de archivos

Consulta [`SHA256SUMS.txt`](SHA256SUMS.txt). En PowerShell:

```powershell
Get-FileHash .\archivos\Kerosene.asi -Algorithm SHA256
Get-FileHash .\archivos\Kerosene\locales\es-419.ini -Algorithm SHA256
```

## Apoya la traducción

Si te resulta útil, puedes invitar un café: **<https://buymeacoffee.com/cizana9804>**. Es opcional y
no desbloquea nada; Kerosene y esta traducción son gratuitos.

---

## Publicar en GitHub y vincularlo en PortWatch

PortWatch **no usa un archivo `.portwatch`**: su catálogo de mods enlaza directamente al repositorio
público del creador (GitHub, GitLab, Codeberg o Forgejo) y las releases se alojan en ese repositorio.
No hay que subir un manifiesto especial. Pasos exactos:

### 1. Crear el repositorio en GitHub

1. Entra en <https://github.com/new> con tu cuenta **cizana9804**.
2. Nombre sugerido: **`kerosene-es`**. Visibilidad: **Public**.
3. Descripción sugerida (PortWatch la usa como resumen):
   `Traducción no oficial al español latinoamericano (es-419) de Kerosene 0.10.2-alpha para GTA VI (VODKA / LarpCity).`
4. Temas (topics): `gta6`, `gta-vi`, `kerosene`, `traduccion`, `spanish`, `es-419`, `mod-menu`,
   `vicehook`, `vodka-launcher`, `larpcity`.
5. Sube el contenido de esta carpeta: `README.md`, `LICENSE`, `CREDITOS.txt`, `TERCEROS.txt`,
   `CAMBIOS_Y_FUENTE.md`, `SHA256SUMS.txt`, `Instalar_Kerosene_ES.bat` y la carpeta `archivos/` (o el ZIP como release, ver abajo).

> **Si publicas desde el repositorio original de Kerosene:** su `.gitignore` excluye `*.asi`, así que
> el binario no se subiría con `git add .`. Añádelo con
> `git add -f release_kerosene_es/archivos/Kerosene.asi`, o mejor crea el repositorio nuevo solo con
> el contenido de `release_kerosene_es/`.

### 2. Crear la release

1. En el repositorio: **Releases → Draft a new release**.
2. Etiqueta: **`v0.10.2-alpha-es.1`**. Título: `Kerosene ES (LatAm) 0.10.2-alpha`.
3. Notas: pega el apartado «¿Qué es esto?» de este README y el registro de cambios.
4. Adjunta el ZIP **`Kerosene-ES-419-0.10.2-alpha.zip`** en *Assets*.
5. Marca **Set as the latest release** y publica.

### 3. Enviar el mod a PortWatch

1. Entra en <https://portwatch-vi.xyz/mods/> e inicia sesión.
2. Pulsa **Submit a mod** y pega la URL del repositorio: `https://github.com/cizana9804/kerosene-es`.
3. Categoría: **menus** (es un menú/trainer traducido). Nombre: `Kerosene ES (LatAm)`.
4. Descripción corta: la misma del repositorio. Si puedes, añade una captura del menú en español.
5. En «worked on»/builds, marca **VODKA** y **LarpCity** si lo has probado en ellos.
6. Envía. La revisión es manual; el mod aparece cuando lo aprueben.
7. Si PortWatch pide verificar la propiedad del repositorio, te dará un texto tipo
   `portwatch-verify-xxxxxxxx`; pégalo en la **descripción del repositorio** de GitHub (Settings →
   Description) y guarda. Es el mismo método que usan otros mods del catálogo.

Consejo: mantén la release y el README actualizados; PortWatch lee el repositorio y muestra su
descripción, licencia, estrellas y última release automáticamente.
