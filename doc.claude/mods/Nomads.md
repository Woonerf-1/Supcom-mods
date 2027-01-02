# Mod: Nomads

| | |
|---|---|
| **Ordner** | `LOUD\usermods\Nomads\` |
| **VFS-Pfad** | `/mods/nomads/` |
| **Anzeigename** | Nomads |
| **uid** | `B1CD51F1-6724-40D6-9B2B-639E24AB11DF` |
| **Version** | 0.1 |
| **Typ** | Sim-Mod (`ui_only = false`), Fraktions-Mod fuer Custom Factions |
| **Abhaengigkeit** | `requires = { 'custom-factions' }` (Custom Factions, uid `custom-factions`) |
| **Icon** | `/mods/nomads/Nomads.dds` - Abzeichen aus dem Fraktions-Logo (64x64 A8R8G8B8) |
| **Status** | **Neuaufbau abgeschlossen 2026-10-22 (Phasen 1-8), im Spiel ungetestet.** Braucht den Custom-Factions-Stand aus `uebergabe\CustomFactions\` |
| **Quelle** | `nomads-4-loud`, seit 2026-10-22 in `doc.claude\_Altlasten\nomads-4-loud\` (unveraendert archiviert) |

Alle Pfade relativ zu `$FA`. Plan und Entscheidungen: [Nomads_Plan.md](Nomads_Plan.md).

---

## 1. Zweck

Neuaufbau der Nomads-Fraktion fuer LOUD (Paul, 2026-10-22), sauber und so, dass weitere optionale Fraktionen
daneben bestehen koennen:

- **Kein `LoudDataPath.lua`-Patch.** Alles liegt unter `/mods/nomads/`; Anmeldung der Fraktion ueber Custom
  Factions (Front-End-Hooks per `frontend_hookdir`). **Ausnahme seit 2026-11-12 (Paul):** Dateien, die LOUD nur an
  festen Wurzelpfaden sucht, liefert das Archiv `usermods\NomadsRoot.scd` (Abschnitt 6).
- **Hook statt Vollkopie.** Kein Shadow (fuegt keine neuen Dateien hinzu, Abschnitt 6).
- **Fraktionsneutrales gehoert nach Custom Factions** (Paul): Nomads liefert nur Daten (Felder im Fraktionseintrag,
  eigene Dateien). Die generischen Hooks liegen als Uebergabe in `doc.claude\uebergabe\CustomFactions\`.
- **Adjacency nicht:** die Adjacency-Werte der Quelle sind der eigenstaendige Mod `AdjacencyRebalance`.

## 2. Bestand

```
LOUD\usermods\Nomads\                3192 Dateien, 405 MB
  mod_info.lua                       frontend_hookdir, requires Custom Factions
  Nomads.dds                         Mod-Icon
  units\         804 Dateien  269 MB 109 Einheiten: XNA 14, XNB 47, XNC 4, XNL 23, XNO 2, XNS 9, XNY 1, ZNB 6, CNB 2
  textures\     1473          42 MB  Skin ui\nomads, Einheiten-Icons, Partikel, Fraktions-Icons
  sounds\         32          44 MB  Soundbanks (LOUD bindet <mod>\sounds automatisch an /sounds)
  movies\          1          24 MB  nomads_load.sfd (Ladebildschirm)
  env\            14          14 MB  Tarmacs
  meshes\         11           7 MB  Kartenrand
  effects\       621           3 MB  Emitter, Strahlen, Entities
  projectiles\   148         0,7 MB
  lua\            29         0,7 MB  Fraktionseintrag, Klassen, Waffen, Effekte, Faehigkeiten-Panel, KI-Vorlagen
  loc\             2                 Quelltexte (LOUD laedt sie nicht, Abschnitt 5)
  hook\           26                 Spiel-Hooks (Abschnitt 4)
  hook_frontend\   4                 Front-End-Hooks (Abschnitt 3)
  root\           25                 Tasks und Strategie-Icons fuer NomadsRoot.scd (bis 2026-11-12 shadow\, Abschnitt 6)

LOUD\usermods\NomadsRoot.scd          471 Dateien, 2,2 MB, an / eingebunden (Abschnitt 6)
```

Nicht uebernommen aus der Quelle (Plan Abschnitt 2): `icons\hook\` (Kopie von `hook\`), Entwicklungsordner,
Wurzel-Mount-Dateien (`CopyLoudDataPath.bat`, `LoudDataPath.lua`, `mount_nomads.lua`, `init_nomads.lua`),
`shadow\lua\sim\AdjacencyBuffs.lua`, Zufalls-Icon, `units\XSS0302` (veraltete, schwaechere Kopie des
Seraphim-Schlachtschiffs aus LOUD), `effects\particle.fx` (globaler Shader, Abschnitt 8), 4 dateigleiche
Partikeltexturen, die Veteranen-Layout-Datei, 12 Strategie-Icons, die LOUD selbst hat, sowie 7 tote bzw.
fehlbenannte Dateien (PNG als `.dds`/`.jpg`, "... copy.dds"; jetzt `_Altlasten\Nomads\`).

## 3. Fraktion, Front-End und Lobby

**Fraktionseintrag:** `lua\NomadsFaction.lua` (eine Quelle fuer Front-End und Spiel). Pflichtfelder laut Uebergabe
Custom Factions 3a vorhanden; alle UI-Pfade absolut `/mods/nomads/...` (`UIUtil.UIFile` uebernimmt vorhandene
absolute Pfade, `lua/ui/uiutil.lua` Z. 357-361). `loadingTexture = '/UEF_load.dds'` ist LOUDs eigenes Bild.

| Datei | Zweck |
|---|---|
| `hook_frontend\lua\factions.lua`, `hook\lua\factions.lua` | haengen Nomads an `Factions`, ergaenzen `FactionIndexMap`/`FactionDesToKey`; der Spiel-Hook ist fuer Ladebildschirm und Sim noetig (Uebergabe 3a) |
| `hook_frontend\lua\ui\lobby\aiNames.lua` | `ainames.nomads`, 57 Namen (ohne Eintrag bricht die Lobby mit KI ab, `lobby.lua` Z. 1451/1454) |
| `hook_frontend\lua\ui\help\tooltips.lua` | `lob_nomads`, `restricted_units_nomads` |
| `lua\CustomUnitRestrictions\nomads.lua` | Einheitenbeschraenkung "No Nomads" (Kategorie `NOMADS`) |

**Felder fuer Custom Factions** (Vertrag: `uebergabe\CustomFactions\README.md` Abschnitt 1): `BuildingPrefixes`,
`BuildingTemplatesFile`, `PreBuildUnits`, `LayoutFallback = 1`, `TauntsFile`, `AdjacencyBeam`, `Category`,
`DisplayName`, `FactionInUnitBp`. Nicht ausgewertet, fuer spaetere KI-Arbeit: `BaseTemplatesFile`,
`UpgradeTemplatesFile`, `PlatoonTemplateKey`.

Belegt per `LOUD\bin\LOUD.log` 2026-10-22 01:00: Front-End-Hooks angewendet, `Nomads: Fraktion angehaengt, Index 5`.

## 4. Spiel-Hooks

Jeder Hook gegen den aktuellen LOUD-Stand (`LOUD\gamedata\lua.scd`) geprueft; Kommentar im Kopf jeder Datei.

### 4.1 Umgebaut (Quelle war FAF-Stand oder brach LOUD)

| Hook | Inhalt | Warum umgebaut |
|---|---|---|
| `aibrain.lua` | Faehigkeiten-Verwaltung (EnsureAbilities, SetSpecialAbility, SetUnitSpecialAbility, CheckAbilities, GetUnitsWithAbility, GetSpecialAbilityParam) | LOUD hat kein `CreateBrainShared`; Tabellen entstehen bei Bedarf. Vorab-Bau ging nach Custom Factions |
| `abilitydefinition.lua` | Nomads-Faehigkeiten nur ergaenzt, wo der Name fehlt | Quelle ueberschrieb LOUDs `TargetLocation`/`EXScryTarget`; Leisten-Plaetze neu (LaunchNuke/LaunchTacMissile 12, AreaBombardment/Capacitor 9, IntelProbe 10) |
| `SimCallbacks.lua` | `ActivateCapacitor`, `AutoCapacitor` | Signatur `(data, units)` wie LOUD |
| `SimSync.lua`, `usersync.lua` | Sync der Faehigkeiten-Leiste | EntityID bzw. Pruefung auf `UnitAbilitiesTable` |
| `proptree.lua` | Wrapper um `Tree.OnDamage` nur fuer `BlackholeDamage`/`BlackholeDeathNuke` | Quelle ersetzte LOUDs Baum fast ganz (ohne Feuer-Uebergreifen) |
| `sim\buffdefinitions.lua` | nur `ACU_T2/T3/T4_Engineering_NMD` | doppelte Buffs lehnt LOUD ab (`BuffBlueprints.lua` Z. 41-43) |
| `ui\controls\worldview.lua` | Zielkreuze der Nomads-Faehigkeiten | greift nur bei `mode[2].Behaviour` (sonst Absturz bei LOUDs `TargetLocation`) |
| `ui\game\orders.lua` | nur `GetCurrentSelection()` | Rest war FAF |
| `ui\game\unitview.lua`, `ui\game\layouts\unitview_{left,mini,right}.lua` | Capacitor-Symbol und -Balken | doppelter Hintergrund entfernt, ohne `SetBG`, absolute Texturpfade; Skin-Name ueber `UIUtil.GetCurrentSkinName()` (Abschnitt 11) |
| `skins\skins.lua` | Skin `nomads` (texturesPath `/mods/nomads/textures/ui/nomads`) | doppelter Eintrag `dialogColumnColor` entfernt |
| `ui\help\tooltips.lua` | Spiel-Tooltips | Lobby-Eintraege nach `hook_frontend` |
| `ui\game\buildmodedata.lua` | Baumodus (Taste B) | Fabrik-IDs auf znb95xx/96xx, nicht existierende IDs (xal0203, xnb4203, xnl0109, xns0301) und Quantentor-Vorgaben entfernt, doppeltes `['D']` behoben |
| `ui\uiutil.lua` (Spiel und Front-End) | installiert `lua\NomadsLoc.lua`; nur Spiel: Huelle um `SetCurrentSkin`, neu `GetCurrentSkinName()` | Texte, Abschnitt 5; Skin-Name, Abschnitt 11 |

### 4.2 Neu

| Hook | Inhalt |
|---|---|
| `hotbuild\buildingtab.lua` | 79 Eintraege in LOUDs Hotbuild-Gruppen; 11 FAF-Gruppen ohne LOUD-Gegenstueck ausgelassen (Quelle `keymap\unitkeygroups.lua`) |
| `hotbuild\upgradetab.lua` | 19 Ausbau-Zuordnungen; kein Hydrocarbon-Ausbau (LOUD fuehrt fuer keine Fraktion einen) |
| `system\Blueprints.lua` | Hydrocarbon-Kraftwerke CNB1202/CNB1302 nur mit ImprovedHydrocarbonPowerPlants (Abschnitt 7) |

### 4.3 Unveraendert uebernommen

`armordefinition.lua` (Nomads-Ruestungstypen), `TerrainTypes.lua` (Schwebe-Effekte), `utilities.lua`
(`GetAllUnitsInSphere`), `ui\game\gamemain.lua` (Faehigkeiten-Leiste), `ui\help\unitdescription.lua` (+ CNB-Texte).

### 4.4 Entfallen

| Hook der Quelle | Grund |
|---|---|
| `aibrainPlans`, `sim\ScenarioUtilities`, `AI\AIBehaviors`, `AI\AIBuilders\*`, `AI\OpAI\*`, `AI\PlatoonTemplates\*` | tote FAF-Reste (Ziele fehlen in LOUD) |
| `platoon` | brach LOUDs Experimental-KI |
| `sim\Buff.lua` | brach die KI-Cheat-Buffs (`RemoveBuff` lieferte nil) |
| `EffectUtilities`, `BuildingTemplates`, `tarmacs`, `ui\dialogs\createunit(filters)`, `ui\game\taunt`, `AI\sorianutilities`, `editor\MiscBuildConditions` | fraktionsneutral, jetzt Uebergabe Custom Factions (Abschnitt 9) |
| `defaultantiprojectile`, `game`, `kirvesweapons` (0 B), `shield`, `version`, `maui`, `options`, `etc`, `effects`, `projectiles` (CAANanoDart) | FAF-Stand bzw. ohne Wirkung in LOUD |
| `ui\game\missiontext`, `nomads_avatars`, `ui\lobby`, `ui\menus`, `ui\notify`, `unitviewDetail_*`, `user\UserScriptCommand`, `keymap\*` | FAF-Dateien, die LOUD nicht hat |
| `lua\CustomFactions\Nomads.lua`, `lua\nomadsbuffs.lua` | ersetzt durch `NomadsFaction.lua` bzw. ungenutzt |

## 5. Texte und Sprueche

- **Texte:** LOUD laedt nur `/loc/<sprache>/strings_db.lua` (`lua/system/Localization.lua` Z. 18-45); die
  Nomads-Textdatei wuerde nicht gelesen. `lua\NomadsLoc.lua` erweitert das globale `LOC` einmal je State, nur fuer
  die 504 Schluessel aus `lua\NomadsStrings.lua`, die LOUDs `strings_db` nicht hat (2 Doppelte bleiben LOUD).
- **Sprueche:** 18 Stueck in `lua\NomadsTaunts.lua` (Nichols 10, Benson 8), angemeldet ueber `TauntsFile`. Die
  Nummern vergibt Custom Factions fortlaufend ab 65 (Nomads als einzige Zusatzfraktion: `/65` bis `/82`); die
  Quelle belegte fest 99-116 und haette mit jeder weiteren Fraktion kollidiert. Kommt eine weitere Fraktion in der
  Reihenfolge davor, verschiebt sich der Block - Paul: so lassen. KI-Sprueche: `sorianutilities` am Fraktionsindex.

## 6. Wurzel-Archiv `NomadsRoot.scd` (Dateien an festen Pfaden)

**Problem.** LOUD bindet einen Mod-Ordner nur unter `/mods/<name>/` ein (dazu `<mod>\sounds` an `/sounds`); nur
Archive (`.scd`/`.zip`) in `usermods\` kommen an `/` (`LOUD\bin\CommonDataPath.lua`, `mount_mod`/`mount_mods`).
Einige Dateien sucht LOUD aber nur an festen Wurzelpfaden:

| Was | Gesucht unter | Beleg (`Repos\Git-LOUD\gamedata\lua\lua\...`) |
|---|---|---|
| Upgrade-Icons (`Enhancements.*.Icon`) | `/textures/ui/common/game/<Icon>_btn_*.dds` (Einheiten `xn...` haben kein Fraktionsprefix) | `ui\game\construction.lua` Z. 505-643 |
| Einheiten-Icons im Baumenue | `/textures/ui/common/icons/units/<IconName>_icon.dds` | `ui\game\gamecommon.lua` Z. 14-60 |
| Order-Icons der Faehigkeiten-Leiste | `UIUtil.UIFile('/game/orders/...')`; Skin-Kette endet bei `default` = `/textures/ui/common` | `ui\uiutil.lua` Z. 357-402, `skins\skins.lua` Z. 18/46/140-142 |
| Strategie-Icons | `/textures/ui/common/game/strategicicons/` | Engine |
| Sim-Tasks (`IssueScript`) | `/lua/sim/tasks/<Name>.lua` | Engine |
| Bodenplatten (`Display.Tarmacs[].Albedo = "Tarmacs/..."`) | `/env/common/decals/Tarmacs/` | Engine (Log Testlauf 3) |
| Partikeltexturen per Name (`CreateLightParticle` u. a.) | `/textures/particles/<name>.dds` | Engine (Log Testlauf 3) |

Der eingebaute Ausweg `Display.AlternateUpgradeIconPath`/`EXIconPaths` wirkt nicht: `BlackopsBlueprintLocator`
(`BlackopsIconSearch.lua` Z. 11), der die Tabellen fuellt, wird in LOUD nirgends aufgerufen.

**`shadowdir` fuegt keine neuen Dateien hinzu** (belegt, Testlauf 2, Abschnitt 11): die Strategie-Icons
`icon_land1_aa_arty`, `icon_land2_stunner`, `icon_land3_armored` lagen nur in `shadow\` (weder in LOUD noch im
BrewLAN-Icon-Paket) und meldeten trotzdem `Unable to load texture`. Der Ordner heisst jetzt `root\`, `shadowdir`
steht nicht mehr in `mod_info.lua`.

**Loesung (Paul, 2026-11-12).** `doc.claude\tools\Build-NomadsRoot.ps1` packt `Nomads\textures\ui\common\**` (als
`textures/ui/common/**`) und `Nomads\root\**` (Pfade wie im Ordner) nach `usermods\NomadsRoot.scd`. Ausgelassen wird
jede Datei, die schon in einem von LOUD eingebundenen Archiv liegt (`LOUD\gamedata\*.scd`, `gamedata\*.scd`,
`LOUD\bin\BrewLAN-StrategicIconsOverhaul-*.scd`): das Archiv fuegt nur hinzu, ersetzt nichts. Seit 2026-11-13
ausserdem `Nomads\env\common\decals\**` (als `env/common/decals/**`) und die Partikeltexturen aus
`Nomads\textures\particles\`, deren Namen im Nomads-Lua als Zeichenkette stehen (Stand 2026-11-13: 492 Dateien,
6,4 MB, darunter 14 Tarmacs und 7 Partikel; nicht der ganze Ordner, 24 MB). Stand 2026-11-12:
471 Dateien gepackt, 36 Strategie-Icons ausgelassen (factoryhq2/3, gunship1/2_engineer, node3_counterintel - LOUD
bzw. BrewLAN liefern sie). Namen im Archiv klein, feste Zeitstempel.

- **Nach jeder Aenderung** an `Nomads\textures\ui\common\` oder `Nomads\root\` das Skript neu ausfuehren und
  `NomadsRoot.scd` mitcommitten. Die Dateien bleiben zusaetzlich unter `/mods/nomads/` erreichbar (Hooks nutzen dort
  absolute Pfade).
- **Immer eingebunden**, auch ohne aktiven Nomads-Mod (Archive in `usermods\` kennen keinen Schalter). Unschaedlich,
  weil nur neue Namen; Einschraenkung bleibt, dass `/lua/sim/tasks/LaunchNuke.lua` usw. auch ohne Nomads existieren.
- **Ungeprueft:** dass die Tasks aus dem Archiv geladen werden (Faehigkeiten-Leiste: Orbital-Schlag, Sonde, Nuke,
  Taktikrakete) - TODO, Testlauf 3.

## 7. Hydrocarbon-Kraftwerke (nur mit ImprovedHydrocarbonPowerPlants)

- CNB1202 Eckard (Improved Hydrocarbon Power Plant, Stufe 2) und CNB1302 Guenter (Advanced Hydrocarbon Power Plant,
  Stufe 3) aus Colins `NOMADS-try_b4_ur_BI` (jetzt `_Altlasten`), mit Icons.
- XNB1102 Basic Hydrocarbon Power Plant verweist von sich aus auf cnb1202 (`units\XNB1102\XNB1102_unit.bp`
  Z. 89-121), wie LOUDs T1-Kraftwerke auf die Einheiten aus ImprovedHydrocarbonPowerPlants. Werte identisch mit
  dessen Satz (Stufe 2: 21000 E, 1750 M, Bauzeit 2000, 875 E/s; Stufe 3: 64250 E, 4250 M, 5400, 4075 E/s).
- **Wo:** in Nomads (Paul: Fraktionsinhalte gehoeren nicht in andere Mods). Die Vermischung von Fraktions- und
  Inhalts-Mods ist grundsaetzlich noch zu besprechen (TODO).
- **Schalter:** `hook\lua\system\Blueprints.lua`, Wrapper um `RegisterAllBlueprints` (LOUD `lua/system/Blueprints.lua`
  Z. 499; nach allen `ModBlueprints`-Hooks, Z. 1335/1339). Fehlen beb1202/beb1302, werden CNB1202/CNB1302 nicht
  registriert (XNB1102 ohne Ausbau, wie LOUD ohne den Mod). Sonst uebernehmen sie Adjacency, RegenRate und
  StorageEnergy vom UEF-Gegenstueck - also die Mod-Manager-Einstellungen von ImprovedHydrocarbonPowerPlants.
  Log: `Nomads: verbesserte Hydrocarbon-Kraftwerke aktiv` bzw. `inaktiv`.
- **Angepasst:** Script-Importe `/mods/nomads/lua/...`, Klassen CNB1202/CNB1302, Name "Guenter" mit ue (Paul),
  neutrale Hilfetexte statt Colins Scherztexten. Mesh/Texturen = XNB1102 (dateigleich), groesser skaliert.

## 8. Pfade und Pruefung (Phase 8, 2026-10-22)

- **Umschreibung (Phase 2):** 1127 Pfade auf `/mods/nomads/` in 492 Dateien (Skripte im Session-Scratchpad
  `nomads\paths.ps1`, `nomads\vfsindex.ps1`). `nomadseffecttemplate.lua`: `EmtBpPath` bleibt LOUDs
  `/effects/emitters/`, 38 Verwendungen auf `EmtBpPathNomads`.
- **Pruefung ueber den ganzen Mod:** 969 Verweise auf `/mods/nomads/...` loesen auf (bis auf Pfad-Anfaenge, an die
  zur Laufzeit etwas angehaengt wird); 1188 Verweise auf LOUD-Pfade loesen auf.
- **22 Verweise ins Leere, schon in der Quelle:** Meteor2-6 (`/env/RedRocks/Props/Boulder0[2-6]_albedo.dds`),
  11 Projektile mit `/projectiles/CIFMolecularResonanceShell01/...` bzw. `/projectiles/TDFGauss01/...`
  (NAnnihilator1, NAPRound1/2, NAPRoundOC1, NArtilleryShell1/2, NGattlingRound1/2, NKineticRound1/2,
  NParticleBlastArtilleryShell1, NSplittingArtilleryShell1), `units\XNB9002` (Lod0), `units\XNC0003` (3 Texturen),
  `units\XNL0301` (Animation `Afold_2`). Ungeprueft, ob sie im Spiel stoeren (TODO).
  **2026-12-21:** XNB9002 nutzt jetzt das Mesh von XNB9001, XNL0301 die vorhandene `XNL0301_Afold2.sca`.
- ASCII, Klammer- und Blockbilanz aller neuen und geaenderten Lua-Dateien geprueft.
- `nomads-4-loud` laut Git unveraendert (3327 Dateien) und dann archiviert.

**Shader-Namen (Paul 2026-10-22, Tippfehler bei XNO2302 Deadline):** LOUDs `effects.scd`, `effects/mesh.fx` fuehrt
die Nomads-Shader ohne "s" (abstractTechnique `NomadBuild`, `NomadUnit`, `NomadPowerArmor`, `NomadPhaseShield`,
`ShieldNomad` ...); FAF schreibt `NomadsBuild` usw. Einziger Verweis im Mod war `units\XNO2302\XNO2302_BuildMesh.bp`
(`NomadsBuild` -> `NomadBuild`). Dazu `BuildMeshBlueprint` in `XNO2302_unit.bp` auf die Mesh-Id, die LOUD vergibt
(klein, ohne `.bp`: `/mods/nomads/units/xno2302/xno2302_buildmesh`, `Blueprints.lua` Z. 124-132, 377-380).
Ungeprueft: LOUDs `NomadBuild` gibt es nur in niedriger und mittlerer Qualitaet - Verhalten bei hoher Shader-Qualitaet.

**Offen aus der Quelle:**
- `effects\particle.fx`: globaler Partikel-Shader mit Teamfarben-Trick; nicht uebernommen (wuerde LOUDs Shader fuer
  alle Fraktionen ersetzen). Folge: Nomads-Effekte, die Teamfarbe erwarten, erscheinen ohne (ungeprueft).
- 17 Emitter fehlen schon in der Quelle.

## 9. Was Custom Factions liefern muss

Siehe `doc.claude\uebergabe\CustomFactions\README.md`. Ohne diesen Stand fehlen Nomads: Vorlagen-Umrechnung
(`construction.lua`, `hotbuild.lua`), KI-Bauvorlagen, Vorab-Bau, KI-Basis-Layouts, Tarmac-Rueckfall (sonst Absturz
bei Nomads-Gebaeuden), Sprueche, Nomads-Adjacency-Strahl, Filter im Erzeugen-Dialog.

**KI noch offen** (eigenes Teilprojekt, README Abschnitt 3): FactionSquads/FactionName, `factionnames`,
EnhancementTable fuer SCUs, Builder mit FactionIndex 1-4, Engineering-Stationen. Bis dahin kann eine Nomads-KI
abstuerzen oder wenig bauen.

## 10. Testlauf (Paul, ein Durchgang am Ende)

Voraussetzung: Custom Factions mit den Hooks aus der Uebergabe; `Nomads` aktiv. Danach `LOUD\bin\LOUD.log` auswerten.

1. **Mod-Manager:** Nomads mit neuem Icon; `nomads-4-loud` und `NOMADS-try_b4_ur_BI` erscheinen nicht mehr.
2. **Lobby:** Nomads waehlbar, Zufall zuletzt, Tooltip; KI-Spieler als Nomads (Name aus der Liste).
3. **Ladebildschirm:** Nomads-Film, wenn Nomads die zuletzt geladene Fraktion ist.
4. **Spielstart:** Kommandant XNL0001 entsteht; Vorab-Bau (mit eingeschaltetem Vorab-Bau: 4x XNB1103, XNB0101,
   4x XNB1101).
5. **Bauen:** Grundgebaeude, Fabriken, Ausbauten per Hotbuild; Strategie-Icons; Nomads-Skin der Oberflaeche.
6. **Faehigkeiten:** Leiste unten (Orbital-Schlag, Sonde, Kondensator) - ausloesen, Zielkreuze.
7. **Vorlagen:** UEF-Vorlage mit Nomads-Ingenieur; Nomads-Vorlage mit UEF-, Aeon-, Cybran-, Seraphim-Ingenieur;
   beides auch per Hotbuild-Vorlagentaste.
8. **Hydrocarbon:** ohne ImprovedHydrocarbonPowerPlants kein Ausbau an XNB1102, Log `... inaktiv`; mit ihm Ausbau zu
   Eckard und Guenter, Log `... aktiv`.
9. **Sprueche:** `/65` im Chat; KI-Nomade spricht.
10. **KI:** Nomads-KI gegen eine LOUD-KI - baut sie, greift sie an, stuerzt etwas ab?
11. **Log:** keine Fehler mit `nomads` im Pfad; `Hooked ...` fuer alle Nomads-Hooks; fehlende Texturen/Emitter notieren.

## 11. Testlauf 1 (Log eines Mitspielers, ausgewertet 2026-11-12)

Log einer anderen Installation (`C:\Program Files (x86)\...`), Karte Hrungdaks Dryland, Custom Factions und Nomads
aktiv, `CustomFactions.scd` ohne die Uebergabe-Hooks. Front-End in Ordnung (`Nomads: Fraktion angehaengt, Index 5`,
`... Hydrocarbon-Kraftwerke aktiv`). Zwei Fehler, beide aus dem Umzug von `/` nach `/mods/nomads/` (Phase 2):

1. **Keine Nomads-Einheit lief.** `lua\nomadsunits.lua` Z. 1 importierte relativ `import('defaultunits.lua')`.
   LOUDs `import` setzt relative Namen vor den Ordner des Moduls (`Repos\Git-LOUD\gamedata\lua\lua\system\import.lua`
   Z. 42-44); in nomads-4-loud ergab das `/lua/defaultunits.lua`, jetzt `/mods/nomads/lua/defaultunits.lua` (fehlt).
   Log: `Error importing '/mods/nomads/lua/nomadsunits.lua'`, ab XNL0001/XNO0001 beim Spielstart.
   **Behoben:** `import('/lua/defaultunits.lua')`. Weitere relative Importe im Mod: keine.
2. **Spieloberflaeche brach ab.** Die Hooks `ui\game\layouts\unitview_{left,mini,right}.lua` Z. 12 lasen
   `UIUtil.currentSkin`; das ist in LOUD eine lokale LazyVar (`Repos\Git-LOUD\gamedata\lua\lua\ui\uiutil.lua` Z. 82).
   Der Feldzugriff faellt ueber `__module_metatable` auf `_G` durch, und die strikten Globals melden einen Fehler -
   die Absicherung `UIUtil.currentSkin and ...` greift deshalb nicht. Log: `unitview_mini.lua(211): access to
   nonexistent global variable "currentSkin"` (LOUDs Datei hat 199 Zeilen, 211 = Hook-Zeile 12), danach Abbruch von
   `CreateGameInterface` und Folgefehler (LazyVar, `score_mini` `SetFunction`, `avatars` `Show`).
   **Behoben:** `hook\lua\ui\uiutil.lua` umhuellt `SetCurrentSkin` (LOUD Z. 190-197, gleiche Rueckfall-Regel auf
   `'uef'`) und liefert `GetCurrentSkinName()`; die drei Hooks nehmen den Namen, sonst `'nomads'`. Aufrufer von
   `SetCurrentSkin` in LOUD gehen alle ueber das Modul (`UIUtil.SetCurrentSkin`, intern `RotateSkin` Z. 284), im
   Spiel setzt `gamemain.lua` Z. 201 den Skin vor dem Aufbau der Einheitenansicht (Z. 258).

Beide Korrekturen im Spiel ungeprueft. Danach zu erwarten: die Fehler aus Abschnitt 9 (fehlende Uebergabe-Hooks),
zuerst bei Tarmacs von Nomads-Gebaeuden und bei der KI.

### Testlauf 2 (Log und Screenshot eines Mitspielers, ausgewertet 2026-11-12)

Gleiche Installation (`C:\Program Files (x86)\...`), Karte Blasted 20. Befunde:

1. **Stand nicht aktuell:** `nomadsunits.lua(1)` laedt weiter `/mods/nomads/lua/defaultunits.lua`, die Korrektur aus
   Testlauf 1 fehlte dort. Ausserdem `UIFILE Unable to find file /game/unit_view_icons/capacitor.dds` - dieser
   relative Pfad steht in keinem Commit des Repos; der Nomads-Ordner dort weicht vom Repo ab.
2. **LoudDataPath veraltet:** `Search path element "...\LOUD\usermods\BrewLAN-StrategicIcons*.scd" does not match any
   files` - die Datei sucht das BrewLAN-Icon-Paket in `usermods\` statt in `bin\` (aktuelles Original:
   `LOUD\bin\LoudDataPath.lua` Z. 5). Folge: alle Strategie-Icons des Pakets fehlen dort (u. a. gunship1/2_engineer,
   node3_counterintel). Nicht unser Code; Mitspieler muss das Original wiederherstellen (LOUD-Updater/Neuinstallation).
3. **Upgrade-Icons fehlen** (Screenshot: Capacitor-Upgrade des Kommandanten grau), ebenso Order-Icons
   (`UIFILE Unable to find file /game/orders/unfilled_btn_up.dds`, `autocast_green.dds`) und 3 Strategie-Icons aus
   `shadow\`. **Behoben** mit `NomadsRoot.scd` (Abschnitt 6).
4. **KI:** `builder.lua(398): attempt to loop over local 'buildingTmpl' (a nil value)` - keine `BuildingTemplates`
   fuer Fraktion 5; erwartet, solange die Uebergabe-Hooks fehlen (Abschnitt 9).

### Testlauf 3 (Log eines Mitspielers, 13.11. 11:19, ausgewertet 2026-11-13)

Bestaetigt: `nomadsroot.scd` wird an `/` eingebunden, Einheiten- und Skin-Fehler aus Testlauf 1/2 sind weg, keine
`UIFILE`-Warnungen mehr zu Upgrade- und Order-Icons. LoudDataPath beim Mitspieler weiter veraltet (Testlauf 2 Punkt 2).
Behoben am 2026-11-13:

1. **Tarmacs und Partikel:** `Can't find texture "/env/common/decals/Tarmacs/Tar12x_nomads_01_albedo.dds"` und
   `"/textures/particles/glow_06_red.dds"`. Blueprint-`Albedo = "Tarmacs/..."` und Namen fuer `CreateLightParticle`
   sind ebenfalls feste Wurzelpfade. `Build-NomadsRoot.ps1` packt jetzt `Nomads\env\common\decals\**` (14 Dateien) und
   die 7 Partikeltexturen, deren Namen im Nomads-Lua als Zeichenkette stehen und die LOUD fehlen (Abschnitt 6).
2. **Capacitor-Buffs:** `XNL0001_script.lua(536): Tried to add a buff that doesn't exist! Name: CapacitorEngineering`.
   Die vier Buffs wurden nur in `ApplyCapacitorBuffs` (Zustand `Filled`) definiert, `CapacitorDischargeThread`
   wendet sie auch ohne das an. Jetzt in `Nomads\hook\lua\sim\buffdefinitions.lua` mit den Werten aus dem Skript
   (nomads-4-loud hatte dort aeltere Werte: Bau x2,0, Sicht/Radar +15). Die erneute Definition zur Laufzeit ist
   erlaubt (`Repos\Git-LOUD\gamedata\lua\lua\system\BuffBlueprints.lua` Z. 41: Duplikate nur bei Erstregistrierung
   abgelehnt). Die erste, tote `RemoveCapacitorBuffs` (die zweite ueberschrieb sie im Tabellenkonstruktor) ist entfernt.
3. **T4-Upgrade:** `XNL0001_script.lua(1289)`: `ParseEntityCategory` bekam eine Liste. `BuildableCategoryAdds` ist
   seit Commit 2e08446 eine Liste; T2-/T3-/T4Engineering nehmen jetzt Text oder Liste. Dabei gefunden:
   `T4EngineeringRemove` entfernte `ACU_T3_Engineering_NMD` statt `ACU_T4_Engineering_NMD` - korrigiert.
4. **XNB0304:** `Error running OnCreate script ... unit has no bone "slider"` (`CreateSlider`). Das Mesh hat den
   Knochen nicht (wie in nomads-4-loud). `NomadsSharedFactory.OnCreate` (`Nomads\lua\nomadsunits.lua`) legt den Slider
   nur noch an, wenn `IsValidBone` ihn findet; ohne Slider bricht `MovingArmsThread` sofort ab.

Nicht untersucht: `AddLights: No light emitter bones specified` (Warnung), `woohoo is trying to cheat`.

### Testlauf 4 (Log eines Mitspielers, 13.11. 17:35, ausgewertet 2026-11-13)

Ohne Aussagekraft fuer e849e23: dieselben Fehler mit denselben Zeilennummern wie Testlauf 3 (`xnl0001_script.lua(536)`,
`(1289)`, `nomadsunits.lua(77)` - in e849e23 stehen dort andere Zeilen), Tarmacs und Partikel fehlen weiter, also
auch altes `NomadsRoot.scd`. Der Mitspieler lief noch mit Stand c930e46. LoudDataPath weiter veraltet (Z. 24).

## 12. Korrekturen 2026-12-13 (Liste Paul, 8 Punkte)

Details `CHANGELOG.md` (2026-12-13, Nomads). Stand:

1. Tank Destroyer XNL0107 Schussgeraeusch -> LOUD-Cue `UELWeapon`/`UEL0201_Cannon_Sgl`. Erledigt, ungetestet.
2. XNB4305 durch ACU baubar (`BUILTBYTIER42COMMANDER`). Erledigt, ungetestet.
3. ACU-Upgrade-Slots wie LOUD: Bau-Kette links, Kanone rechts, Tempo -> Command, Power Armor -> Ruecken.
   SCU bleibt (Paul). Erledigt, ungetestet.
4. Transporter-Icons - laut Paul in Ordnung, entfaellt.
5. Orbital-Schlag Ziel + Fregatte folgt - Queue-Fehler behoben (belegt), Folgen robuster (Ursache unbelegt).
6. Zwei Stufen Orbital-Schlag wie FAF-Nomads - eingebaut, ungetestet.
7. Taktik-U-Boot XNS0304 verlaesst die Fabrik nicht - Ursache nicht gefunden; Paul: nicht weiter verfolgen.
8. ACU-Spawn-Sound (Meteor-Einschlag) -> LOUD-Cues. Erledigt, ungetestet.

## 13. Dringend-Liste 2026-12-20

Details `CHANGELOG.md` (2026-12-20). Kurz: Ingenieur-Transporter-Upgrades (gemeinsame Logik in `NAirTransportUnit`),
ACU-Intel-Upgrades, Taktikraketen-`Trash`, Nomads-ASF XNA0303 auf LOUD-ASF-Werte, UI-Hook `construction.lua`.
Bi-Men-Kopie von XEA0002 entfernt. Die ACU-Intel-Upgrades nutzen seit 2026-12-21 wieder die Nomads-Sonde (Abschnitt 14).
Bi-Men-SAB4401 nutzt die Schild-Dateien des Nomads-Mods (`/mods/nomads/effects/Entities/Shield05/...`) - braucht
Nomads aktiv.

## 14. ACU Intel-Sonde wie FAF-Nomads (2026-12-21)

Vorgabe Paul (TODO Dringend 3): zurueck zum Original-Nomads-Code, ohne LOUDs Satelliten XEA0002.
Quelle: FAF-Nomads `units\XNL0001\XNL0001_script.lua` / `_unit.bp` (Klon `Repos\FAF`-Nomads).

- **Blueprint** `Nomads\units\XNL0001\XNL0001_unit.bp`: Upgrades heissen wieder `IntelProbe`/`IntelProbeRemove`/
  `IntelProbeAdv`/`IntelProbeAdvRemove` (vorher `Intel`/`IntelRemove`), kein Dauer-Energieverbrauch mehr.
  Slot bleibt `Command` (FAF: `RCH`, dort liegt bei uns die Kanone, Abschnitt 12) - teilt sich den Slot mit
  `MovementSpeedIncrease`. Kosten Adv weiter E 24000 / M 2800 / Zeit 1000 (FAF M 800 / 800).
  `SpecialAbilities` um `NomadsIntelProbe`/`NomadsIntelProbeAdvanced` ergaenzt (wie FAF).
- **Skript** `Nomads\units\XNL0001\XNL0001_script.lua`: `SetIntelProbe`, `RequestProbe`, `ProbeCooldownThread` aus
  FAF; Omni-Buffs `NomadsACUIntelProbe`/`-Adv` (BuffType `PROBEINTEL`, REPLACE); Leucht-Emitter an `IntelProbe1`
  (`Display.EnhancementBoneEmitter`); Sync-Flags `HasIntelProbeAbility`/`HasIntelProbeAdvancedAbility` fuer
  `Nomads\hook\lua\abilitydefinition.lua`. Entfernt: `EXSatSpawn`, Intel-Schalter (bit 3), `RemoveIntelPackage`.
- **LOUD-Abweichungen von FAF:** `SetSpecialAbilityAvailability` gab es in FAF-Nomads nicht -> neu ueber
  `brain:SetUnitSpecialAbility(..., {AvailableNowUnit = n})` (`Nomads\hook\lua\aibrain.lua`). `RequestProbe` gibt die
  Sonde zurueck (die Task-Skripte `Nomads\root\lua\sim\tasks\NomadsIntelProbe*.lua` werten sonst "Fail").
  `SetIntelProbe` holt die Fregatte bei Bedarf (`GetOrbitalUnit`). Buff-Feld `OmniRadius`:
  `LOUD\gamedata.entpackt\lua\lua\sim\Buff.lua` Z. 552.
- **Ablauf:** Faehigkeiten-Leiste -> Task -> `RequestProbe` -> `XNO0001:LaunchProbe` -> Projektil `NIntelProbe1` ->
  Einheit `XNY0001` (Radar/Sonar 70, Adv dazu Omni/Sicht 35) fuer `Lifetime` s; Abklingzeit `CoolDownTime` (60 s).
- **Ungetestet** (TODO): Knopf erscheint, Sonde fliegt, Abklingzeit, Entfernen.

## 15. Bauanimation, Upgrade-Icons, Bi-Men SSB3301 (2026-12-21)

- **Bau-Wuerfel** (`Nomads\lua\nomadsunits.lua` `AddNomadsBeingBuiltEffects`, fuer Fabriken, Speicher, Kraftwerke,
  Extraktoren, Luftlandeplatz): FAF-Effekt wieder aktiv. Emitter in `NomadsBuildCubeEmitters` (fest gehalten), Abbau in
  `StopBeingBuiltEffects`/`OnFailedToBeBuilt`/`OnKilled`/`OnDestroy`. Grund fuer das fruehere "geht nicht aus" ist
  **nicht belegt** - die Absicherung deckt beide denkbaren LOUD-Ursachen ab (schwache TrashBag, Bag vor dem
  Stop-Thread auf nil, `Unit.lua` Z. 3192-3210). Test steht aus (TODO).
- **Upgrade-Icons**: `UpdateEnhancementIcons` im Hook `Nomads\hook\lua\ui\game\unitview.lua` ersetzt; gilt fuer alle
  Einheiten mit `Enhancements` (auch anderer Fraktionen), da der Hook global wirkt.
- **SSB3301 Eye of pifpuff** (Bi-Men-Mod): Faehigkeit nutzt LOUDs `/lua/RemoteViewing.lua` (nicht die Kopie
  `NOMADS-try_b4_ur_BI\lua\RemoteViewing.lua`, die liegt unter `/mods/...` und wird nicht importiert).
  Neu: `TargetWatch`-Thread beendet die Sicht beim Tod des Ziels.
- **Log-Befunde Testlauf 3:** `AddLights: No light emitter bones` kam von XNB0304 (`LightBones` aus FAF ergaenzt);
  "woohoo is trying to cheat" ist eine Engine-Meldung, kein Mod-Code (TODO).

