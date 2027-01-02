# Custom Factions - Doku und Schnittstelle fuer Fraktions-Mods

| | |
|---|---|
| **Datei** | `LOUD\usermods\CustomFactions.scd` (Archiv, von `mount_mods` an `/` eingebunden) |
| **uid** | `custom-factions`, Version 9 (2026-12-12) |
| **Quelle** | `C:\Users\paulm\source\repos\SupComNet\tools\CustomFactions\inhalt\`, Bau `make_customfactions.ps1` (Windows PowerShell 5.1), danach Archiv nach `LOUD\usermods\` kopieren (Hash vergleichen, nicht waehrend einer Partie) |
| **Zweck** | Fraktionsneutrale Grundlage fuer Fraktionen ab Index 5 (Nomads, FactionTemplate_*) |
| **Quelle** | baut die SupComNet-Seite; Vorschlaege dafuer in `doc.claude\uebergabe\CustomFactions\` |
| **Stand der Pruefung** | 2026-12-12, LOUD `gamedata\*.scd` (lua.scd und units.scd vom 06.12.2026), alle 17 Archive |

Grundsatz (Paul, 22.10.2026): alles, was mehrere Fraktionen betrifft, gehoert nach Custom Factions (CF). Ein
Fraktions-Mod liefert nur **Daten** (Fraktionseintrag, Blueprints, eigene Dateien) und seine
**fraktionsspezifischen** Hooks (Skin, Tastenbelegung, Einheitenbeschreibungen ...).

Englische Anleitung fuer Fraktions-Mods: `uebergabe\CustomFactions-Guide.md`.

Verwandt: `mods\FactionTemplates.md` (Lobby-Vorlagen), `mods\Nomads.md` (erste spielbare Zusatzfraktion),
`uebergabe\CustomFactions\README.md` (Hook-Vorschlaege mit Belegen).

---

## Einschalten

Custom Factions und die Fraktions-Mods **im Hauptmenue** (Mod-Manager) einschalten, bevor man eine Lobby oeffnet oder
beitritt. **Kein Neustart noetig:** das Archiv wird beim Programmstart immer eingebunden, CF prueft selbst, ob es
ausgewaehlt ist (`CustomFactions.lua` `ComputeMods` Z. 56; Hauptmenue `main.lua` Z. 878 -> `SetSelectedMods` ->
`Refresh`). Neustart nur nach Austausch von `CustomFactions.scd`. Nachtraeglich in einer offenen Lobby: gleicher
Codepfad (`lobby.lua` Z. 2242 `OnModsChanged`), der CF-Lobby-Hook wird aber erst in die schon aufgebaute Lobby
nachgeladen - ob die Fraktions-Combos vollstaendig nachziehen, **ungeprueft**.

**Beschreibung im Mod-Manager:** hoechstens 3 Zeilen (Feld 46 px hoch, `modmanager.lua` Z. 1245-1250), sonst
ueberlappt "Sim Mod (Server-Side)". Seit 12.12. alle CF-/Vorlagen-Beschreibungen <= 210 Zeichen.
## 1. Was CustomFactions.scd enthaelt (Version 9)

| Datei im Archiv | Wirkung |
|---|---|
| `schook\lua\userInit.lua` | Bootstrap. Front-End: setzt `__active_mods` auf die Mods mit `frontend_hookdir` (Mod-Hooks erreichen Hauptmenue und Lobby sonst nie). Sitzung: laedt `factions.lua` in der Reihenfolge der Spiel-Mods (= Sim), wenn `SessionInit.lua` sie sonst nach Namen umsortieren wuerde |
| `mods\CustomFactions\lua\CustomFactions.lua` | Neuberechnung bei Mod-Wechsel (Lobby: Spiel-Mods des Hosts), Nachladen von `factions.lua`, `ainames.lua`, `tooltips.lua`, Fraktionsindex-Umrechnung (`MapFaction`, Prefs `LastFaction`), Zufalls-Pool je Spieler; `Reset()` der Mapping-Liste |
| `mods\CustomFactions\hook_frontend\lua\ui\lobby\lobby.lua` | Fraktionsliste der Lobby, "Zufall" bleibt letzter Eintrag, Pool-Auswahl (Rechtsklick) |
| `mods\CustomFactions\lua\FactionMap.lua` | Mapping-Liste (5.1), dazu `Additional()`, `TauntBlocks()` (Spruchnummern ab 65), `FillLayouts()` (KI-Layouts) |

Spiel-Hooks (`mods\CustomFactions\hook\lua\...`, wirken nur, wenn Custom Factions Spiel-Mod der Partie ist):

| Hook | Wirkung fuer Zusatzfraktionen | Feld im Fraktionseintrag | Stelle (4 B/D) |
|---|---|---|---|
| `ui\game\construction.lua` | Vorlagen-Umrechnung, Upgrade-Icons (Vollkopien `OnSelection`, `GetEnhancementPrefix`, `GetEnhancementTextures`) | `BuildingPrefixes`, `EnhancementIconDir`, `IconSuffix` | B1, B7 |
| `hotbuild\hotbuild.lua` | Hotbuild-Vorlagen (Vollkopie `buildActionTemplate`) | `HotbuildPrefixes` | B2 |
| `tarmacs.lua` | kein Abbruch bei unbekanntem ID-Zeichen (Rueckfall '') | - | B3 |
| `EffectUtilities.lua` | Adjacency-Strahl (Vollkopie `CreateAdjacencyBeams`) | `AdjacencyBeam` | B4 |
| `ui\game\taunt.lua`, `AI\sorianutilities.lua` | Sprueche `/65` ff., KI-Sprueche, kein Abbruch ohne Sprueche | `TauntsFile` | B5, D |
| `ui\dialogs\createunit.lua` | Filter im Erzeugen-Dialog | `Category`, `DisplayName` | B6 |
| `aibrain.lua` | Vorab-Bau | `PreBuildUnits` | D |
| `BuildingTemplates.lua` | KI-Bauvorlagen | `BuildingTemplatesFile` | D |
| `basetemplates.lua`, `AI\AIBuilders\Loud_MAIN_base_templates.lua`, `Loud_Expansion_Base_Templates.lua`, `Loud_DP_Templates.lua`, `Loud_Perimeter_Defense_Templates.lua` | KI-Basislayouts (Layout einer LOUD-Fraktion) | `LayoutFallback` (Vorgabe 1) | D |
| `editor\MiscBuildConditions.lua` | Baubedingung `IsFactionCat` fuer eigene Builder | `Category` | D |

Die vier LOUD-Fraktionen sind ueberall unveraendert (Hooks wirken nur auf `Additional()`; die Vollkopien sind fuer
Index 1-4 wortgleich mit LOUD). Vollkopien am 2026-12-12 gegen LOUD `lua.scd` vom 06.12.2026 abgeglichen (seit
Oktober nachgezogen: `allSameUnit` zuerst, `local fadeTime`); bei jedem LOUD-Update erneut abgleichen.

**Pruefung V9:** alle Lua-Dateien mit der Original-`LuaPlus_1081.dll` uebersetzt (`SupComNet\tools\LuaPlusRef`);
Mapping-Regeln 27/27; Hooks mit nachgebildeten LOUD-Locals verkettet wie die Engine (Sprueche UI/KI, Erzeugen-Dialog,
Bauvorlagen, Layouts) 20/20; SupComNet `CustomFactions`-Tests 15/15. **Im Spiel ungetestet.**

---

## 2. Schnittstelle: was ein Fraktions-Mod liefert

### 2.1 mod_info.lua

```lua
requires         = { 'custom-factions' }
requiresNames    = { ['custom-factions'] = 'Custom Factions' }
frontend_hookdir = '/hook_frontend'   -- Hauptmenue + Lobby (CF wendet an)
hookdir          = '/hook'            -- Sitzung (Spiel-UI, Ladebildschirm) + Sim (Engine wendet an)
ui_only          = false              -- Spiel-Mod: Host waehlt, alle brauchen ihn
```

Lobby-Vorlagen (FactionTemplate_*) haben nur `frontend_hookdir`.

### 2.2 Hook-Dateien

| Datei | Pflicht | Inhalt |
|---|---|---|
| `hook_frontend\lua\factions.lua` | ja | Eintrag anhaengen (Muster unten) |
| `hook\lua\factions.lua` | spielbar | derselbe Hook; der Sitzungs- und Sim-State sieht die Front-End-Hooks nicht. Die Sim braucht ihn: `lua\sim\ScenarioUtilities.lua` Z. 70 liest `InitialUnit` |
| `hook_frontend\lua\ui\lobby\aiNames.lua` | ja | `ainames.<Key> = { ... }` - sonst Abbruch bei KI-Slot (`lua\ui\lobby\lobby.lua` Z. 1451, `lua\SinglePlayerLaunch.lua` Z. 12) |
| `hook_frontend\lua\ui\help\tooltips.lua` | ja | `Tooltips['<TooltipID>']` (Lobby-Combo) |

Muster zum Anhaengen (Reihenfolge = Fraktionsindex; CF sorgt dafuer, dass Lobby, Sim und Spiel-UI dieselbe haben):

```lua
do
    local F = import('/mods/<mod>/lua/<Datei>.lua').Faction
    if not FactionIndexMap[F.Key] then
        table.insert(Factions, F)
        FactionIndexMap[F.Key] = table.getn(Factions)
        FactionDesToKey[F.CampaignFileDesignator] = F.Key
    end
end
```

Den Eintrag "Zufall" haengt CF an, nie der Fraktions-Mod.

### 2.3 Fraktionseintrag - Felder, die LOUD liest

Stufe: **L** = noetig fuer die Lobby, **S** = noetig fuer eine spielbare Partie (sonst Abbruch oder Fehlfunktion),
**O** = optional (Rueckfall vorhanden). Pfade unter `LOUD\gamedata\lua.scd`, wenn nicht anders genannt.

| Feld | Typ | Stufe | gelesen in | ohne Feld |
|---|---|---|---|---|
| `Key` | string, klein | L | `lua\factions.lua` Z. 206, `lua\ui\lobby\lobby.lua` Z. 96, 1443, 1451; CF (`MapFaction`, Pool) | Abbruch |
| `DisplayName` | string/LOC | L | `lua\ui\lobby\lobby.lua` Z. 96 | leer |
| `SmallIcon` | Pfad 18x18 | L | `lua\ui\lobby\lobby.lua` Z. 96, `lua\ui\menus\unitdb.lua` Z. 51, 859 | kein Icon |
| `LargeIcon` | Pfad 60x60 | L | `lua\ui\lobby\lobby.lua` | kein Icon |
| `TooltipID` | string | L | `lua\ui\lobby\lobby.lua`, `lua\ui\menus\unitdb.lua` Z. 52 | kein Tooltip |
| `CampaignFileDesignator` | string | L | nur `lua\factions.lua` Z. 207 (schreibt `FactionDesToKey`) | Eintrag `FactionDesToKey[nil]` -> Abbruch beim Anhaengen |
| `Icon` | Pfad 24x24 | S | `lua\ui\uiutil.lua` Z. 1116 (`GetFactionIcon`: Punkte-, Diplomatie-, Erzeugen-, Ergebnis-Dialog), `lua\ui\game\chat.lua` Z. 453, `lua\ui\game\unitview.lua` Z. 121 | kein Icon; `UIFile(nil)` ungeprueft |
| `Category` | string = Einheiten-Kategorie | S | `lua\ui\game\construction.lua` Z. 2432, 2499 (Vorlagen) | Vorlagen der Fraktion nicht erkannt |
| `InitialUnit` | Unit-ID | S | `lua\sim\ScenarioUtilities.lua` Z. 70 | kein ACU |
| `VeteranIcon` | Pfad | S | `lua\ui\game\unitview.lua` Z. 337, 426 (ueber `FactionIndexMap[lower(General.FactionName)]`) | `UIFile(nil)`, ungeprueft |
| `IdleEngTextures` | `{T1,T2,T2F,T3,SCU}` (+ `T1F`,`T3F` bei BrewLAN) | S | `lua\ui\game\avatars.lua` Z. 336-353, 733-741 | fehlende Schluessel uebersprungen; Tabelle selbst Pflicht |
| `IdleFactoryTextures` | `{LAND,AIR,NAVAL,GATE}` je 3 Pfade | S | `lua\ui\game\avatars.lua` Z. 375-407, 825 | Abbruch (Index auf nil) |
| `DefaultSkin` | Schluessel in `lua\skins\skins.lua` | O | `lua\ui\game\gamemain.lua` Z. 199, `lua\ui\game\factionselect.lua` Z. 51 | `SetCurrentSkin` faellt auf `uef` zurueck (`lua\ui\uiutil.lua` Z. 193-195) |
| `loadingMovie`, `loadingColor`, `loadingTexture` | Pfad, Farbe, Pfad | O | `lua\ui\game\gamemain.lua` Z. 448-451, 538-540 (Prefs `LoadingFaction`) | UEF-Ladebild |
| `SoundPrefix` | string | O | `lua\ui\game\orders.lua` Z. 894 - Wert wird berechnet, aber nicht benutzt | nichts |
| `TransmissionLogColor` | ARGB | O | `lua\ui\game\transmissionlog.lua` Z. 266 (nur Kampagne) | nil-Farbe |

**Regeln, die sich aus den Lesestellen ergeben:**

1. `Key` = `string.lower(General.FactionName)` der eigenen Einheiten. `lua\ui\game\unitview.lua` Z. 337/426 sucht die
   Fraktion ueber den Blueprint-Namen, nicht ueber den Armee-Index (Nomads: `FactionName = 'Nomads'`, `Key = 'nomads'`).
2. `Category` = die Fraktions-Kategorie in `Categories` der Blueprints (`'NOMADS'`).
3. `Key` und `CampaignFileDesignator` eindeutig ueber alle aktiven Fraktions-Mods (Abschnitt 5).

### 2.4 Felder, die CF auswerten soll (Vertrag, Hooks noch nicht gebaut)

Aus `uebergabe\CustomFactions\README.md` Abschnitt 1, ergaenzt um die Funde von 2026-12-12 (**neu**):

| Feld | Typ | fuer CF-Hook auf | Zweck |
|---|---|---|---|
| `FactionInUnitBp` | string | construction, hotbuild, EffectUtilities, **aibrain** | Wert von `General.FactionName`. **Neu:** CF setzt damit `brain.FactionName` fuer Index > 4 (`lua\aibrain.lua` Z. 246, 841, 884 kennt nur 4 Namen); davon haengen `FactionSquads[...]` und `CustomUnits[...][...]` ab |
| `BuildingPrefixes` | {string} | construction `ConvertID`, hotbuild `ConvertID` | Vorlagen-Umrechnung |
| `BuildingTemplatesFile` | Pfad | `BuildingTemplates.lua` | `BuildingTemplates[i]`, `RebuildStructuresTemplate[i]` |
| `PreBuildUnits` | `{MassExtractors, Regular}` | aibrain | Vorab-Bau |
| `LayoutFallback` | 1-4 | basetemplates, `Loud_*_Templates` | KI-Basislayout |
| `TauntsFile` | Pfad | taunt, sorianutilities | Sprueche ab /65 |
| `AdjacencyBeam` | Pfad | EffectUtilities | Adjacency-Strahl |
| `DisplayName`, `Category` | | createunit | Filter im Erzeugen-Dialog |
| **`IdLetters`** | {string}, je 1 Zeichen | FactionMap | Kennbuchstaben der Unit-IDs, nur Rueckfall (Abschnitt 5) |
| **`HotbuildPrefixes`** | {string} | hotbuild `ConvertID` | Vorgabe `BuildingPrefixes` |
| **`EnhancementIconDir`** | string, z. B. `'nomads-enhancements/'`, `''` = direkt unter `/game/` | construction `GetEnhancementPrefix`/`GetEnhancementTextures` | Upgrade-Icons (gebaut als Vorschlag) |
| **`IconSuffix`** | string | dito | BlackOps-Icon-Suche (`U/A/C/S` bei LOUD) |
| **`TarmacOverrides`** | `{TerrainName = Suffix}` | tarmacs + defaultunits | Index aus `FactionInUnitBp` statt aus dem 2. Zeichen der ID (neu) |
| **`BuildEffect`** | `'Cube'`/`'AeonBase'`/`'SeraphimBase'`/nil | defaultunits `StartBeingBuiltEffects` | Aufbau-Optik (neu) |
| **`ShieldImpactFx`** | Effekt-Name | `sim\Unit.lua` Z. 5913 | sonst Seraphim-Treffer (neu, optional) |
| **`AIFactionColor`** | `{r,g,b}` | `sim\ScenarioUtilities.lua` Z. 1160 | Option "KI-Fraktionsfarbe" (neu, optional) |
| **`UnitCapVoice`** | Sound | `aibrain.lua` Z. 1576 | Ansage Einheitenlimit (neu, optional) |
| **`MissionFrame`** | `{texture, cue}` | `ui\game\missiontext.lua` Z. 335 | Funk-Rahmen (neu, optional) |
| `BaseTemplatesFile`, `UpgradeTemplatesFile`, `PlatoonTemplateKey` | | - | mitgefuehrt fuer die KI (Abschnitt 4 D) |

### 2.5 Was der Fraktions-Mod selbst hakt (fraktionsspezifisch)

Diese LOUD-Dateien sind Datentabellen je Fraktion; ein Hook haengt die eigene Fraktion an (Nomads macht es so,
`Nomads\hook\lua\...`):

| LOUD-Datei | Inhalt |
|---|---|
| `lua\skins\skins.lua` | Skin zu `DefaultSkin` (sonst UEF-Skin) |
| `lua\ui\game\buildmodedata.lua` | Bau-Tastenbelegung je Fabrik/Ingenieur |
| `lua\hotbuild\buildingtab.lua`, `lua\hotbuild\upgradetab.lua` | Hotbuild-Listen und Upgrade-Ketten |
| `lua\ui\help\unitdescription.lua`, `lua\ui\help\tooltips.lua` | Texte |
| `lua\TerrainTypes.lua` | Gelaende-Effekte je Fraktion |
| `lua\ui\game\layouts\unitview_*.lua`, `lua\ui\game\unitview.lua` | nur wenn die Fraktion eigene Anzeigen hat |
| `lua\system\Blueprints.lua` | nur fuer eigene Blueprint-Nachbearbeitung |
| `lua\sim\buffdefinitions.lua`, `lua\armordefinition.lua` ... | eigene Spielmechanik |
| `lua\CustomUnits\*.lua` im eigenen Mod | KI-Ersatzeinheiten je Plattform, Schluessel = `FactionInUnitBp` (`lua\loudutilities.lua` Z. 2754-2790) |

---

## 3. Blueprint-Konventionen fuer Fraktions-Mods

- `General.FactionName` = `FactionInUnitBp`, Kategorie `Category` in `Categories`.
- **Unit-IDs:** LOUD leitet an drei Stellen die Fraktion aus dem **2. Zeichen der ID** ab (`e/a/r/s`, Abschnitt 4 B).
  Mit der Mapping-Liste (Abschnitt 5) zaehlt fuer Zusatzfraktionen `General.FactionName`; das Zeichen ist frei
  (TA `armcom`, `corcom` gehen). Ausnahme bis zu einem eigenen Eingriff: Tarmacs (B3) lesen das Zeichen weiter in
  `StructureUnit` - unbekanntes Zeichen gibt mit dem Tarmac-Hook nur keinen Gelaende-Zusatz, `e/a/r/s` den der
  jeweiligen LOUD-Fraktion.

---

## 4. Stellenkatalog (vollstaendig fuer LOUD 06.12.2026)

Suchverfahren: alle `*.lua` aus den 17 Archiven in `LOUD\gamedata\` entpackt (Einheiten- und Projektilskripte
ausgenommen: fraktionseigene Daten). Muster: `factions.lua`, `Factions[`, `FactionIndexMap`, `FactionIndex`,
`GetFactionIndex`, `.faction`, `FactionName`, `FactionSquads`, `AIPlansList`, `string.sub(id, 2, 2)`,
`categories.UEF/AEON/CYBRAN/SERAPHIM`, `'UEF'/'Aeon'/'Cybran'/'Seraphim'` (beide Schreibweisen), Tabellen
`uef=/aeon=/cybran=/seraphim=`. Jeder Treffer gelesen und eingeordnet. Folge-Spalte: **Abbruch** = Lua-Fehler,
**fehlt** = Funktion bleibt aus, **Optik/Ton** = falsche oder keine Darstellung.

### A. Lesestellen des Fraktionseintrags

Siehe 2.3 - alle sind ueber `Factions[i]` generisch; Zusatzfraktionen sind abgedeckt, sobald der Eintrag die Felder hat.
Ausnahmen mit festem Index:

| Stelle | Befund | Folge |
|---|---|---|
| `lua\ui\dialogs\score.lua` Z. 256 | Ergebnis-Dialog nimmt immer `Factions[1].DefaultSkin` | Optik (gewollt neutral) |
| `lua\ui\game\avatars.lua` Z. 32 | Startwert ohne `+ 1` (0-basiert), Z. 957 korrigiert | LOUD-Fehler, betrifft alle Fraktionen |

### B. Feste 4-Fraktionen-Stellen ausserhalb der KI (gehoeren nach CF)

| # | Stelle | Wie fest | Folge Index > 4 | Uebergabe? |
|---|---|---|---|---|
| B1 | `lua\ui\game\construction.lua` `ConvertID` Z. 3183-3195 | Praefix-Tabelle 4 Kategorien | Vorlagen nicht umrechenbar | ja |
| B2 | `lua\hotbuild\hotbuild.lua` `ConvertID` Z. 473-492 | dito | **Abbruch** (`for ... in nil`) | ja |
| B3 | `lua\defaultunits.lua` Z. 585-587 + `lua\tarmacs.lua` | `{e=1,a=2,r=3,s=4}` aus ID-Zeichen 2 | **Abbruch** bei unbekanntem Zeichen | ja |
| B4 | `lua\EffectUtilities.lua` `CreateAdjacencyBeams` Z. 1574-1587 | `FactionName` Aeon/UEF, sonst Cybran | Optik (Cybran-Strahl) | ja |
| B5 | `lua\ui\game\taunt.lua` | Nummern 1-64 | fehlt (Sprueche) | ja |
| B6 | `lua\ui\dialogs\createunit.lua` Z. 117-150 | 4 Filter | fehlt (Filter) | ja |
| B7 | `lua\ui\game\construction.lua` `GetEnhancementPrefix` Z. 505-548, 571-622 | ID-Zeichen 2 + BlackOps-Suche | Optik (Upgrade-Icon ohne Ordner) | nein |
| B8 | `lua\ui\menus\unitdb.lua` Z. 1384-1389 | Filter 2-5 fest auf Namen | Filter > 5 filtert nichts | nein |
| B9 | `lua\system\Blueprints.lua` `ExtractBuildMeshBlueprint` Z. 227-250 | 4 Namen | fehlt (Aufbau-Mesh) | nein |
| B10 | `lua\system\Blueprints.lua` Z. 266-360 | Shader Tarn-/Phasen-Mesh nach Kategorie | Optik | nein |
| B11 | `lua\defaultunits.lua` Z. 914-935, 940-950 | Aufbau-Effekt nach `FactionName` | Optik (kein Effekt, Cybran-Verhalten) | nein |
| B12 | `lua\sim\Unit.lua` Z. 5913-5921 | Schild-Treffer nach Kategorie | Optik (Seraphim-Effekt) | nein |
| B13 | `lua\system\Blueprints.lua` Z. 1147-1202 + `lua\sim\Unit.lua` Z. 119, 419 | Audio-Schluessel `...UEF/Aeon/Cybran/Seraphim` | Ton fehlt (Feind gesichtet, Faehrpunkt, Mex angegriffen) | nein |
| B14 | `lua\sim\Unit.lua` Z. 2808 ff., 6179 ff., 6285 ff. | `FactionIndex == 1..4` | Ton fehlt (Experimental gesichtet/zerstoert, Faehre) | nein |
| B15 | `lua\aibrain.lua` Z. 1574-1588 | `FactionIndex == 1..3` | Ton fehlt (Einheitenlimit; auch Seraphim!) | nein |
| B16 | `lua\sim\ScenarioUtilities.lua` Z. 1158-1168 | KI-Farbe Index 1-4 | Spielerfarbe bleibt (Option KI-Fraktionsfarbe) | nein |
| B17 | `lua\ui\game\missiontext.lua` Z. 335-339 | Funk-Rahmen nach Name | Rueckfall `NONE` ungeprueft | nein |
| B18 | `lua\GAZ_UI\modules\scumanager.lua` Z. 56, 168, 242, 269, 380, 525 | SCU-Manager 4 Fraktionen | fehlt (SCU-Vorlagen) | nein |
| B19 | `lua\GAZ_UI\modules\template_alternatives.lua` Z. 122-167 | Ersatz-IDs je Kategorie | fehlt | nein |
| B20 | `lua\EffectUtilities.lua` Z. 1611-1633 | Opfer-Effekt nur Aeon | nichts (fraktionsspezifisch) | - |

### C. Mitgelieferte LOUD-Mods (in `gamedata\*.scd`, nur wenn im Mod-Manager aktiv)

| Mod (Archiv) | Stelle | Folge Index > 4 |
|---|---|---|
| SupremeScoreBoard (`loud_misc.scd`) | `mods\SupremeScoreBoard\hook\lua\ui\game\score.lua` Z. 1666-1677 `GetArmyIcon` | **Index 5 zeigt immer das Nomads-Icon; ab Index 6 Abbruch** (`UIUtil.GetArmyIcon` gibt es nicht) |
| HotStats (`loud_misc.scd`) | `mods\HotStats\score.lua` Z. 293 | generisch (`GetFactionIcon`) |
| UI-Party (`loud_misc.scd`) | `mods\UI-Party\hook\lua\ui\game\gamemain.lua` Z. 158 | generisch |
| BrewLAN spawnmenu (`loud_misc.scd`) | `mods\BrewLAN_UI\spawnmenu\hook\lua\ui\dialogs\createunit.lua` Z. 200, 1211 | generisch (`faction.Category`) |
| BrewLAN_LOUD (`brewlan.scd`) | `hook\lua\factions.lua` | ergaenzt nur `Factions[1..4]` (`T1F`, `T3F`, `FIELD`, `LAND`, `GANTRY`) - Zusatzfraktion ohne diese Icons |
| BrewLAN_LOUD | `lua\walls.lua` Z. 48, 56 | UEF-Sonderfall, sonst neutral |
| BrewResearch (`brewlan.scd`) | `hook\lua\aibrain.lua` Z. 17-19, 70-73 | **Abbruch** fuer Index > 4 (`'s'..nil..'r9'`), wenn Forschung startet |
| BrewResearch | `hook\lua\AI\aibuildstructures.lua` Z. 21 | KI, `BuildingTemplates[i]` |
| ParagonGame (`loud_misc.scd`) | `hook\lua\aibrain.lua` Z. 57-64 ff. | keine Paragon-Starteinheiten (Folge im Detail ungeprueft) |
| BlackopsACUs (`blackops.scd`) | `hook\lua\factions.lua` | ersetzt `InitialUnit` fuer 1-4; Zusatzfraktion behaelt ihren |
| 4DC (`4D-CompatibilityPack.scd`) | `hook\lua\system\Blueprints.lua` Z. 62-74 | Kategorie-Verzweigung, sonst nichts |

### D. KI-Stellen

Gemeinsame Wurzel: `brain.FactionName` ist fuer Index > 4 nil (`lua\aibrain.lua` Z. 246, 841, 884). Setzt CF ihn
aus `FactionInUnitBp` (2.4), greifen die namensbasierten Punkte ohne weitere Hooks:

| Mechanik | Stelle | Schluessel | Erweiterbar durch Fraktions-Mod? |
|---|---|---|---|
| Fabrik-Plattons | `lua\sim\FactoryBuilderManager.lua` Z. 294, 691-806; `lua\AI\PlatoonTemplates\Loud_AI_Factory_Platoons.lua` (319 Treffer) | `FactionSquads[FactionName]` | ja: Hook setzt `PlatoonTemplates[name].FactionSquads.<Name>` (die Zusammenfuehrung in `lua\system\GlobalPlatoonTemplate.lua` Z. 30-51 ist fehlerhaft - liest die ganze Vorlage statt `.FactionSquads`) |
| Formations-Plattons | `lua\sim\PlatoonFormManager.lua` Z. 16, 87-91; `Loud_AI_Formation_Platoons.lua` | `factionnames[FactionIndex]` (eigene 4er-Liste!) | nein - CF-Hook noetig |
| Ersatzeinheiten | `lua\loudutilities.lua` Z. 2754-2790; `lua\platoon.lua` Z. 8009-8068; `lua\sim\Builder.lua` Z. 385-419 | `CustomUnits[plat][FactionName]` | ja: `lua\CustomUnits\*.lua` im Mod |
| Bauvorlagen | `lua\BuildingTemplates.lua` (263 Treffer); `lua\sim\Builder.lua` Z. 390; `lua\sim\EngineerManager.lua`; `lua\editor\UnitCountBuildConditions.lua` Z. 879 | `BuildingTemplates[FactionIndex]` | ueber CF (`BuildingTemplatesFile`) |
| Basis-Layouts | `lua\basetemplates.lua`, `lua\AI\AIBuilders\Loud_MAIN_base_templates.lua`, `Loud_Expansion_Base_Templates.lua`, `Loud_DP_Templates.lua`, `Loud_Perimeter_Defense_Templates.lua`; `lua\platoon.lua` | `[FactionIndex]` | ueber CF (`LayoutFallback`) |
| Upgrade-Ketten | `lua\upgradetemplates.lua` (66 Treffer); `lua\AI\aibehaviors.lua` `SelfUpgradeThread`; `lua\defaultunits.lua` Z. 705-892 | `[FactionIndex]` | CF-Hook noetig (`UpgradeTemplatesFile`) |
| SCU-/ACU-Upgrades | `lua\AI\aibehaviors.lua` Z. 8211-8221 `EnhancementTable`; `lua\sim\EngineerManager.lua` Z. 589; `lua\sim\Unit.lua` Z. 3175 | `[FactionIndex]` | CF-Hook noetig (**Abbruch**: `EnhanceList` nil) |
| KI-Plan | `lua\aibrain.lua` Z. 945-947 | `AIPlansList[FactionIndex][1]` | CF-Hook noetig |
| Vorab-Bau | `lua\aibrain.lua` Z. 1065-1101 | Index 1-4 | ueber CF (`PreBuildUnits`) |
| Builder-Bedingungen | `FactionIndex = n` in `lua\AI\AIBuilders\Loud_AI_ACU_Builders.lua` (16), `Loud_AI_Engineer_Defense_Builders.lua` (7 + `if` Z. 6499, 6552), `Loud_AI_Engineer_Intel_Builders.lua` (2), `Loud_AI_Engineer_Mass_Builders.lua` (2, `MIBC FactionIndex`), `Loud_AI_Factory_Air_Builders.lua` (1), `Loud_AI_Factory_Land_Builders.lua` (12), `Loud_AI_Factory_Naval_Builders.lua` (39), `Loud_AI_Formations_Air.lua` (5), `Loud_AI_Formations_Land.lua` (4), `Loud_AI_Formations_Naval.lua` (12); ausgewertet in `lua\sim\Builder.lua` Z. 193 ff., `lua\sim\EngineerManager.lua`, `lua\editor\MiscBuildConditions.lua` Z. 17-27 | Index | Builder fallen fuer Index > 4 weg (kein Abbruch); Ersatz ueber eigene Builder oder `LayoutFallback`-artige Zuordnung |
| Sonderverhalten | `lua\AI\aibehaviors.lua` Z. 1455 (`== 3`), 6169, 6834 (Seraphim-U-Boote), 7306, 7376, 7652, 7820 (Fatboy, Spionage-Flieger-Listen), 10211, 10218 (UEF-Experimental); `lua\AI\Transportutilities.lua` Z. 296 (24 ID-Treffer); `lua\loudutilities.lua` Z. 763-800 (`SpawnWaveThread`, AIx-Wellen) | Index | fehlt; `SpawnWaveThread` ohne Einheitenliste ungeprueft |
| Sprueche KI | `lua\AI\sorianutilities.lua` Z. 27, 86-97; `lua\AI\sorianlang.lua` (13 ID-Treffer) | `AITaunts[FactionIndex]` | ueber CF (`TauntsFile`); **Abbruch** Z. 89 ohne Hook |
| Kategorie-Bedingung | `lua\editor\MiscBuildConditions.lua` | - | CF-Vorschlag `IsFactionCat` |
| BrewLAN-KI | Abschnitt C | | |

### E. Kampagne (ausser Betracht)

`lua\ScenarioFramework.lua` Z. 463, 649-657, 992, 1009-1017; `lua\SimObjectives.lua` Z. 1566;
`lua\ui\game\missiontext.lua` Z. 245-289 (`FMVData`); `lua\SinglePlayerLaunch.lua` Z. 53 ff. - nur Kampagnen-Missionen.

### F. Engine

`SupremeCommander64` / Original-exe (Beleg `Repos\scfa-re`):
- Fraktion ist `std::int32_t mFaction` (`src\moho\sim\SSTIArmyVariableData.h` Z. 76), gesetzt aus
  `ArmySetup.Faction - 1` (`src\moho\sim\CArmyImpl.cpp` Z. 1202), `GetFactionIndex()` gibt `+ 1` zurueck
  (`src\moho\ai\CAiBrainLuaGetters.cpp` Z. 416). Keine Obergrenze, keine Pruefung gegen 4.
- Die Engine liest `factions.lua` nicht; Unit-IDs sind fuer sie freie Zeichenketten.

---

## 5. Kennbuchstaben und Obergrenzen

Es gibt drei verschiedene "Kennungen"; nur eine ist knapp.

| Kennung | Wo | Grenze |
|---|---|---|
| `CampaignFileDesignator` | nur `lua\factions.lua` Z. 207 -> `FactionDesToKey`; **kein Leser** in allen 17 Archiven | keine: beliebige Zeichenkette, auch mehrere Zeichen (`'ARM'`, `'W40K_ELDAR'`). Nur eindeutig halten, sonst ueberschreibt der spaetere Eintrag den frueheren (Eldar `'E'` ueberschrieb UEF bis 2026-12-12) |
| `Key` | Lobby, CF, Prefs, `FactionIndexMap` | keine: beliebige Zeichenkette, eindeutig, klein, = `lower(FactionName)` |
| Fraktionsindex | Engine `int32`, Lobby `getn(Factions) + 1` = Zufall | keine technische; praktisch: Lobby-Combo (CF), SupremeScoreBoard (C), Sprueche-Nummern (B5) |
| 2. Zeichen der Unit-ID | B3 Tarmacs, B7 Upgrade-Icons, BrewResearch | **ja**, solange LOUD-Code das Zeichen liest: `a-z`/`0-9` = 36, davon `e,a,r,s` belegt, `n` Nomads. Mit der Mapping-Liste (5.1) entfaellt die Grenze fuer alle umgestellten Stellen |

**Belegte Designatoren (2026-12-12):** LOUD `E A R S`, Nomads `N`, StarCraft `Z P T`, W40K `I O L C Y H`
(Stand 2026-12-13, TA-Vorlage entfernt). Frei waeren als Einzelbuchstabe noch 13; das ist keine Grenze, weil laengere Werte gehen.
Empfehlung: neue Fraktions-Mods nehmen den `Key` in Grossbuchstaben als Designator (FactionMap setzt das als
Vorgabe, wenn das Feld fehlt).

### 5.1 Mapping-Liste (Erweiterung der Kennbuchstaben)

Datei: im Archiv
`mods\CustomFactions\lua\FactionMap.lua`, Import `/mods/customfactions/lua/factionmap.lua`.

**Ziel:** Standardfraktionen verhalten sich bitgleich wie in LOUD, Zusatzfraktionen haengen sich ohne eigene
Kennbuchstaben-Logik ein, und die 36-Zeichen-Grenze faellt weg.

**Aufbau:** je Fraktion eine Zeile in Reihenfolge von `factions.lua` (= Index):

| Spalte | Standardfraktionen (`STANDARD`) | Zusatzfraktion (Feld im Eintrag) |
|---|---|---|
| `Key`, `Index`, `Category` | aus `factions.lua` | aus dem Eintrag |
| `FactionInUnitBp` | `UEF`, `Aeon`, `Cybran`, `Seraphim` | Pflicht |
| `Designator` | `E A R S` | `CampaignFileDesignator`, sonst `upper(Key)` |
| `IdLetters` | `e`, `a`, `r`, `s` | optional, nur Rueckfall |
| `BuildingPrefixes` | LOUD construction.lua Z. 3191-3196 (5 je Fraktion) | Feld |
| `HotbuildPrefixes` | LOUD hotbuild.lua Z. 479-484 (3 je Fraktion) | Feld, sonst `BuildingPrefixes` |
| `EnhancementIconDir` | `uef-enhancements/` ... | Feld (`''` = direkt `/game/`) |
| `IconSuffix` | `U`, `A`, `C`, `S` | Feld, sonst keine BlackOps-Suche |

**Einhaengen** - nur ueber `factions.lua` (Hook), damit Front-End, Spiel-UI und Sim dieselbe Liste haben:
- Fraktions-Mod: Felder im eigenen Eintrag (Nomads: `IdLetters = {'n'}`, `EnhancementIconDir = ''`, `BuildingPrefixes`).
- Einheiten-Mod fuer eine **vorhandene** Fraktion mit neuem Kennbuchstaben:
  `local f = Factions[FactionIndexMap.uef]; f.IdLetters = f.IdLetters or {}; table.insert(f.IdLetters, 'q')`.
  Listen werden mit `STANDARD` vereinigt, Einzelwerte ersetzen ihn.
- Doppelte Belegung (Name, Kategorie, Designator, Kennbuchstabe): `WARN` im Log, die Fraktion mit dem kleineren
  Index gewinnt.

**Aufloesung einer Unit-ID** (`ForUnitId`):
1. `General.FactionName` nennt eine Zusatzfraktion -> diese (Kennbuchstabe egal).
2. Nennt er eine Standardfraktion -> das 2. Zeichen entscheidet wie in LOUD, aber nur unter den Standardfraktionen
   (LOUD-Einheit mit Zeichen `n` bleibt ohne Fraktion, wie in LOUD).
3. Kein bekannter Name -> das 2. Zeichen ueber alle `IdLetters`.
Vergleich ohne Umwandlung von Gross/Klein, wie LOUD (`'E'` ist nicht `'e'`).

**API:** `All()`, `ByIndex`, `ByKey`, `ByUnitName`, `ByCategory`, `ByLetter`, `ByDesignator`, `ForUnitId`,
`IndexForUnitId` (Ersatz fuer `{e=1,a=2,r=3,s=4}`), `LetterForIndex` (fuer Code, der IDs baut, z. B. BrewResearch),
`Reset()` (Front-End nach Wechsel der Spiel-Mods), `Report()` (Log).

**Nutzer (V9):** alle Spiel-Hooks aus Abschnitt 1. Weitere Kandidaten: B9/B11 Aufbau, B13/B14 Audio, D
`brain.FactionName` (`ByIndex(i).FactionInUnitBp`), `PlatoonFormManager.factionnames`, BrewResearch (`LetterForIndex`).

---

## 6. Offen

- V9 im Spiel pruefen (Nomads + KI-Nomads): Upgrade-Icons UEF/Aeon/Cybran/Seraphim/BlackOps unveraendert, Nomads-Icons,
  Bauvorlagen per Bauleiste und Hotbuild, Sprueche `/65` ff., Nomads-Adjacency-Strahl, Erzeugen-Dialog-Filter,
  KI-Nomads baut (Vorab-Bau, Layouts), Log ohne `Custom Factions:`-Warnungen.
- Quelle aufraeumen: CF liegt noch im ruhenden SupComNet-Repo (`tools\CustomFactions`), Uebergabe-Kopien in
  `doc.claude\uebergabe\CustomFactions\` doppeln teils den Archivinhalt (Paul 12.12.: "bei Gelegenheit putzen").
- Tarmacs ueber die Mapping-Liste: braucht einen Eingriff in `StructureUnit` (`lua\defaultunits.lua` Z. 585, lokale
  Tabelle in der Methode) - Vollkopie der Methode oder Feld `TarmacOverrides` erst bei Bedarf.
- Weitere Stellen ohne Hook: B8-B19 und `brain.FactionName` (D: `FactionSquads`, `CustomUnits`, Formationen,
  SCU-Upgrades, KI-Plan) - Entscheidung Paul.
- Kopie der Archivfassung mit korrigiertem Kommentar (`EffectUtilities.lua` Z. 5) nach `LOUD\usermods` nach der laufenden
  Partie (Quelle gebaut 12.12., SHA256 `FA89A547...F9B2`). Kommentare im Archiv seit 12.12. durchgehend englisch.
- SupremeScoreBoard (C): Nomads-Icon fest an Index 5 und Abbruch ab Index 6 - LOUD-Mod, nur melden
  (`feedback-nur-eigene-features`) oder per CF-Hook auf `GetFactionIcon` umleiten.
- LOUD-Fehler, betreffen auch die Grundfraktionen (nur melden): `lua\system\Blueprints.lua` Z. 1147 Liste
  `{'UEF','Aeon','Cybran','Aeon'}` - Seraphim fehlen die Audio-Hinweise; `lua\aibrain.lua` Z. 1576-1588 keine
  Seraphim-Ansage beim Einheitenlimit; `lua\ui\game\avatars.lua` Z. 32 Index ohne `+ 1`;
  `lua\system\GlobalPlatoonTemplate.lua` Z. 35 Zusammenfuehrung liest die Vorlage statt `.FactionSquads`.
- **Ungeprueft:** `UIUtil.UIFile(nil)` (fehlendes `Icon`/`VeteranIcon`) - Abbruch oder leeres Bild;
  `missiontext.lua` Rueckfall `NONE`; ParagonGame-Folge; `SpawnWaveThread` ohne Liste;
  ob `LaunchUpgradeThread` auch fuer menschliche Armeen laeuft (`lua\defaultunits.lua` Z. 1124).
