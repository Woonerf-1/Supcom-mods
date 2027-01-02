# FactionTemplate_Empty / _StarCraft / _W40K

| | |
|---|---|
| **Ordner** | `LOUD\usermods\FactionTemplate_Empty\`, `..._StarCraft\`, `..._W40K\` |
| **uid** | `D81033CD-3DE7-4B82-8829-75CDB8517683` (Empty), `E7112B35-0BDF-43D0-BA05-EB93CAD3F050` (StarCraft), `468E37CB-22BA-4199-BCDF-0EB47AC4CA8B` (W40K) |
| **Zweck** | Vorlagen fuer Fraktions-Mods auf Custom Factions; nur in der Lobby waehlbar (POC-Screenshot) |
| **Angelegt** | 2026-11-11 (Paul), Empty 2026-12-12 |
| **Status** | gebaut, im Spiel ungetestet |

## Inhalt

- **Empty:** eine Platzhalter-Fraktion "My Faction" (`myfaction`). Generischer Startpunkt: alle Felder des Vertrags
  (Lobby, Unit-Namen fuer die Mapping-Liste, spielbar, optional, Custom-Factions-Felder) mit `<Platzhaltern>` und
  Kommentaren in `lua\TemplateFactions.lua`; Anleitung in `FactionTemplate_Empty\README.md` (kopieren, umbenennen,
  fuellen, spielbar machen). Graue Platzhalter-Icons ("?").
- StarCraft: Zerg, Protoss, Terran. W40K: Imperium, Orks, Eldar, Necrons, Tyranids, Chaos.
- Nur Front-End: `hook_frontend\lua\factions.lua` haengt die Eintraege aus `lua\TemplateFactions.lua` an
  (Muster wie `Nomads\hook_frontend\lua\factions.lua`), dazu Lobby-Tooltips und KI-Namen
  (`lobby.lua` Z. 1451 bricht sonst bei KI-Slots ab).
- Kein `hook`, keine Einheiten: Partie mit einer dieser Fraktionen starten funktioniert **nicht** (gewollt).
- `requires = { 'custom-factions' }`. Jede Fraktion hat `FactionInUnitBp` und `Category` (Mapping-Liste), `Key` =
  `lower(FactionInUnitBp)`.
- `CampaignFileDesignator` je Fraktion eindeutig (LOUD E/A/R/S, Nomads N, StarCraft Z/P/T, W40K I/O/L/C/Y/H,
  Empty MYFACTION). LOUD liest `FactionDesToKey` nirgends.

Anleitung (englisch): `uebergabe\CustomFactions-Guide.md`.

## Total Annihilation (entfernt 2026-12-13)

`FactionTemplate_TotalAnnihilation` (ARM/CORE aus SCTA, Commander-Einhaengung, Schadensarten `TASpec`/`DGun`) war fuer
Dragun gebaut. Er hatte kein Interesse; Paul: Vorlage und SCTA-Klon weg. Vorlage und Briefing liegen in
`_Altlasten\FactionTemplate_TotalAnnihilation\` und `_Altlasten\uebergabe_TA\` (Einzelheiten dort und in `CHANGELOG.md`).

## Icons

Je Fraktion drei Groessen wie bei Nomads: `faction_icon-sm` 18 x 18 (Lobby-Auswahl),
`widgets\faction-icons-alpha_bmp` 24 x 24, `faction_icon-lg` 60 x 60. Seit 2026-11-11 Original-Logos fuer den
POC-Screenshot (nur intern): StarCraft aus Liquipedia (`Zicon/Picon/Ticon.png`, 21 x 19), Imperium/Necrons aus
github.com/Warhammer40kGroup/wh40k-icon (MIT, SVG), Orks/Eldar/Tyranids/Chaos von Paul (Fandom-WebP).
Markenzeichen von Blizzard bzw. Games Workshop - Mods so nicht weitergeben.

Empty: eigene Platzhalter (Kreis mit Buchstabe, mit System.Drawing erzeugt).

**Ungeprueft:** ob Lobby-Combo und Tooltip PNG statt DDS anzeigen (Mod-Manager zeigt PNG, siehe EnhancedPauseBehavior).
Faellt das aus, als DDS speichern und die Endung in `TemplateFactions.lua` anpassen.

## Pruefung

Mit der Original-`LuaPlus_1081.dll` (`SupComNet\tools\LuaPlusRef`): alle Dateien uebersetzt;
Empty geprueft (`Key` = `lower(FactionInUnitBp)`, GATE vorhanden).

## Vollstaendigkeit

Vollstaendiger Stellenkatalog, Feldvertrag und Kennbuchstaben: **`mods\CustomFactions.md`** (Abschnitte 2-5).
