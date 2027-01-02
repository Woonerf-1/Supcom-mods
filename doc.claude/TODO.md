# TODO

Arbeitsliste. Wird zu Sessionbeginn gelesen und zu Sessionende gepflegt.

**Regel (`CLAUDE.md` Abschnitt 6):** Jede Vermutung in der Doku steht hier als Aufgabe.
Eine Vermutung ohne Eintrag hier ist ein Fehler.

Gliederung (aufgeraeumt 2026-10-14): offene Punkte nach Thema, Erledigtes im Abschnitt
**Erledigt** am Ende - nichts wurde geloescht, nur verschoben. Der Wortlaut der Eintraege
ist unveraendert; wo ein Punkt beim Aufraeumen als erledigt erkannt wurde, steht ein
Vermerk "Aufgeraeumt 2026-10-14" dabei.

---

# Dringend

## 1. UI / Layout
- [ ] nomaden quantum gateway in die gleiche kategorie wie die gateways der anderen fraktionen
- [x] UI-Layout korrigieren: Die Unit-UI sitzt zu tief, dadurch überlappen sich Elemente. **2026-12-20:** Fehler in `construction.lua` behoben (Nomads-Hook `Nomads\hook\lua\ui\game\construction.lua`); prüfen, ob das Layout damit wieder stimmt.
```text
warning: Error running '/lua/ui/game/gamemain.lua:OnSelectionChanged': ...nce\loud\bin\..\gamedata\lua.scd\lua\maui\bitmap.lua(51): Game object has been destroyed
         stack traceback:
         	[C]: in function `SetNewTexture'
         	...nce\loud\bin\..\gamedata\lua.scd\lua\maui\bitmap.lua(51): in function `OnDirty'
         	...lliance\loud\bin\..\gamedata\lua.scd\lua\lazyvar.lua(120): in function `SetValue'
         	...lliance\loud\bin\..\gamedata\lua.scd\lua\lazyvar.lua(131): in function `Set'
         	...nce\loud\bin\..\gamedata\lua.scd\lua\maui\bitmap.lua(63): in function `SetTexture'
         	...e\loud\bin\..\gamedata\lua.scd\lua\maui\checkbox.lua(43): in function `SetCheck'
         	...bin\..\gamedata\lua.scd\lua\ui\game\construction.lua(477): in function `CreateTabs'
         	...bin\..\gamedata\lua.scd\lua\ui\game\construction.lua(299): in function `OnCheck'
         	...e\loud\bin\..\gamedata\lua.scd\lua\maui\checkbox.lua(45): in function `SetCheck'
         	...bin\..\gamedata\lua.scd\lua\ui\game\construction.lua(3268): in function <...bin\..\gamedata\lua.scd\lua\ui\game\construction.lua:3006>
         	[C]: in function `pcall'
         	...bin\..\gamedata\lua.scd\lua\ui\game\construction.lua(3554): in function `OnSelection'
         	...oud\bin\..\gamedata\lua.scd\lua\ui\game\gamemain.lua(714): in function <...oud\bin\..\gamedata\lua.scd\lua\ui\game\gamemain.lua:664>
         	...oud\bin\..\gamedata\lua.scd\lua\ui\game\gamemain.lua(2204): in function <...oud\bin\..\gamedata\lua.scd\lua\ui\game\gamemain.lua:2201>
         stack traceback:
         	[C]: in function `error'
         	...bin\..\gamedata\lua.scd\lua\ui\game\construction.lua(3561): in function `OnSelection'
         	...oud\bin\..\gamedata\lua.scd\lua\ui\game\gamemain.lua(714): in function <...oud\bin\..\gamedata\lua.scd\lua\ui\game\gamemain.lua:664>
         	...oud\bin\..\gamedata\lua.scd\lua\ui\game\gamemain.lua(2204): in function <...oud\bin\..\gamedata\lua.scd\lua\ui\game\gamemain.lua:2201>
```
- [ ] Abstände und Positionierung der UI-Elemente prüfen und so anpassen, dass Buttons, Icons und Tooltip-/Infobereiche nicht ineinanderlaufen.
- [ ] Im Spiel mit verschiedenen Auflösungen bzw. UI-Skalierungen testen.

## 2. Unit firing
- [ ] den nomaden battleships gerne tactical missile (auch torpedo defence) defence geben, in ähnlichem ausmaß wie die cybran, das gleiche (für NUR torpedo denfece) gilt für die t3 tactical subs, wobei diese nicht ganz so effektiv wie die anderen fraktionen sein sollten, an welche bones du das packst ist mir dabei egal
- [ ] t1 artillry boats sollten auch auf lüft shießen können, ebenfalls ein ähnliches ausmaß wie die anderen fraktionen

- [ ] (2026-12-20, XNL0303 Nova, ungetestet) Long-Range-Waffe nova reparieren: Sie soll auch dann feuern, wenn das Short-Range-Ziel bzw. die Short-Range-Waffe nicht in Reichweite ist.
- [ ] Prüfen, warum die Long-Range-Waffe (nova) aktuell nicht feuert, solange die Short-Range-Waffe kein Ziel in Reichweite hat. **(war nicht der grund)** Raketen (Reichweite 45) waren `SlavedToBody` mit 20° Schwenkbereich; der Rumpf dreht nur zum Ziel der Hauptkanone (28). (war nicht der grund) **2026-12-21, 2. Versuch:** Wurfweite zu kurz (v 15, Neigung 15° -> ca. 23 statt 45) - `MuzzleVelocity` 25, `TurretPitchRange` 25. **(war nicht der grund, gern mit sowas wie einem fatboy oder littleman vergleichen, also einer unit die eine long und short range waffe besitzt)**
- [ ] fix this error (2026-12-20: `self.Trash` in LOUD-Projektilen erst nach ForkThread vorhanden - `nomadsprojectiles.lua` legt ihn an) **2026-12-21:** der Fehler unten ist ein anderer - `DamageArea` mit `DamageRadius` nil (EnergyBomb/nbombproj4; LOUD setzt den Radius beim Schildtreffer auf nil). Jetzt nil-sicher, ungetestet.
```
warning: Error running OnImpact script in Entity /mods/nomads/projectiles/nbombproj4/nbombproj4_proj.bp at 000020001E27E800: attempt to use as number a nil value
         stack traceback:
         	[C]: in function `DamageArea'
         	...oud\bin\..\usermods\nomads\lua\nomadsprojectiles.lua(2174): in function <...oud\bin\..\usermods\nomads\lua\nomadsprojectiles.lua:2170>
```
und
```
warning: Error running OnImpact script in Entity /mods/nomads/projectiles/nbombproj4/nbombproj4_proj.bp at 000020001E27E800: attempt to use as number a nil value
         stack traceback:
         	[C]: in function `DamageArea'
         	...oud\bin\..\usermods\nomads\lua\nomadsprojectiles.lua(2174): in function <...oud\bin\..\usermods\nomads\lua\nomadsprojectiles.lua:2170>
```
## 3. Nomads – Units und Upgrades
- [ ] fix overcharege ability, schießt bzw funtkioniert nicht

- [ ] Commander-Upgrades prüfen: `Intel Probe` und `Intel Probe ADV`.
- [ ] Prüfen, ob sich die Upgrade-Probleme beheben lassen und auf original NOMADS code zurucksetzten lässt (ohne louds nea0002 satalite sondern mit den nomads intel probs und den augen effekten: "\LOUD\usermods\Nomads\textures\ui\common\game\orders\intelprobe_btn_over.dds" unter anderem gerne wieder in die originelle faf nomaden struktur zurück und sicherstellen, dass loud kompatibilität besteht)
```
warning: Error running OnUpdateCursor script in CScriptObject at 00007FE4FF7FF800: ...loud\bin\..\usermods\nomads\lua\user\tasks\tasks.lua(282): attempt to call field `filter' (a nil value)
         stack traceback:
         	...loud\bin\..\usermods\nomads\lua\user\tasks\tasks.lua(282): in function <...loud\bin\..\usermods\nomads\lua\user\tasks\tasks.lua:279>
         	(tail call): ?
         	...in\..\gamedata\lua.scd\lua\ui\controls\worldview.lua(1664): in function `GetAbilityUnits'
         	...in\..\gamedata\lua.scd\lua\ui\controls\worldview.lua(1689): in function `UpdateVariables'
         	...in\..\gamedata\lua.scd\lua\ui\controls\worldview.lua(1677): in function `InitializeVariables'
         	...in\..\gamedata\lua.scd\lua\ui\controls\worldview.lua(1367): in function `SetupAbility'
         	...in\..\gamedata\lua.scd\lua\ui\controls\worldview.lua(1217): in function <...in\..\gamedata\lua.scd\lua\ui\controls\worldview.lua:1207>
```
und andere enchace schwirigkeiten
```
warning: Error running OnUpdateCursor script in CScriptObject at 00007FE4FF7FF800: ...loud\bin\..\usermods\nomads\lua\user\tasks\tasks.lua(282): attempt to call field `filter' (a nil value)
         stack traceback:
         	...loud\bin\..\usermods\nomads\lua\user\tasks\tasks.lua(282): in function <...loud\bin\..\usermods\nomads\lua\user\tasks\tasks.lua:279>
         	(tail call): ?
         	...in\..\gamedata\lua.scd\lua\ui\controls\worldview.lua(1664): in function `GetAbilityUnits'
         	...in\..\gamedata\lua.scd\lua\ui\controls\worldview.lua(1689): in function `UpdateVariables'
         	...in\..\gamedata\lua.scd\lua\ui\controls\worldview.lua(1677): in function `InitializeVariables'
         	...in\..\gamedata\lua.scd\lua\ui\controls\worldview.lua(1367): in function `SetupAbility'
         	...in\..\gamedata\lua.scd\lua\ui\controls\worldview.lua(1217): in function <...in\..\gamedata\lua.scd\lua\ui\controls\worldview.lua:1207>
```


## 7. Redistribute Bi-Men Mod
- [ ] `CNB` → `HCPP`
- [ ] `SAB 4401` → Square Shields
- [ ] `SEA 0106` → Navy / Air? (Zuordnung noch prüfen)
- [ ] `SEA 0401` → Air, falls die Unit beibehalten wird
- [ ] `SSB 3301` → Dynamic Gameplay
- [ ] `WAB 0201` → Basegame Revamp

## 10. Allgemeiner Test
- **Regel:** Wenn [x] von menschen abgeharkt bitte in korrekte ##mods kategorie verschieben (penetration fighter entfernt bspw in die ### AirForceRebalance (`mods\AirForceRebalance.md`) sektion). Zuletzt erledigt 2026-12-21.
- [ ] Nach den Änderungen die betroffenen Nomads- und Bi-Men-Units im Spiel testen.
- [ ] Insbesondere Shield-Erzeugung, Unit-Scripts, Upgrades, Pause-Verhalten und Waffenreichweiten prüfen.

### Log-Kontext

Im bereitgestellten LOUD-Startlog werden unter anderem die Mods `nomads`, `nomads-try_b4_ur_bi`, `squareshields`, `airforcerebalance`, `basegamerevamp`, `dynamicgameplay` und `navyrebalance` als gemountet aufgeführt. Das Startlog selbst enthält in dem bereitgestellten Ausschnitt keine weiteren konkreten Fehler zu den oben genannten Units.


## Am Ende

- [ ] **Team-Diff** (Wunsch Paul, 2026-10-14): **Tabelle je Mod, je Einheit, je Feld mit drei
      Spalten: Original (LOUD-Quelle), Colin (`UEF_trans_men`), Current (unser Mod).**
      Maschinell aus dem Feldvergleich erzeugen (Werkzeug wie bei
      `mods\AirForceRebalance.md` Abschnitt 4), nicht von Hand; reine Pfadumschreibungen
      (`/mods/<paket>/` -> `/mods/<unser mod>/`) ausblenden; Regeln (T4-Transport) und
      Script-Aenderungen als eigene Zeilen. **Ausgabe: PDF, menschenlesbar, fuer das Team -
      erst am Ende** (Paul, 2026-10-14): Einheiten mit Namen, Felder in Klartext
      ("Masse" statt `Economy.BuildCostMass`), keine Rohpfade.
      **Erste Fassung erzeugt 2026-10-14:** `team\LOUD-Mods_Aenderungen.pdf`, Werkzeug
      `tools\teamdiff\` (README dort). Am Ende neu erzeugen; Texte "Ausserhalb der Werte"
      in `tools\teamdiff\teamdiff.html` bei jeder Mod-Aenderung mitpflegen.


## Hinweis RESEARCHLOCKED

Kategorie aus BrewLANs Forschungssystem (`gamedata.entpackt\brewlan\mods\BrewLAN_Units\BrewResearch\`).
Sperrt nur, wenn **BrewResearch aktiv** ist (`hook\lua\sim\ScenarioUtilities.lua` Z. 76);
sonst wirkungslos. Getragen von Einheiten in AirForceRebalance (6), DynamicGameplay (1),
T4MassExtractors (4) u. a. Colins `BasegameRevamp`/`UEF_trans_men` enthalten nur die
Freischalt-Haelfte (`hook\lua\defaultunits.lua` Z. 28). Folge: wer BrewResearch aktiviert,
muss diese Einheiten erst erforschen.

---

## Mods

### BasegameBugfixes (`mods\BasegameBugfixes.md`)

- [ ] **B-07 XRC1101 (geparkt, Paul 14.11.):** Vorher-Lauf auf Six Leaf Clover2, Log pruefen; dann Fix + PR. Ungeprueft.

### FactionTemplates (`mods\FactionTemplates.md`)

- [ ] **Lobby-Test:** erscheinen die 10 Vorlagen-Fraktionen (Empty 1, StarCraft 3, W40K 6) mit
      Icon und Tooltip? Zeigt die Lobby PNG statt DDS? Ungeprueft.
- [x] ~~Custom Factions: Spiel-Hooks fehlen~~ - erledigt 12.12. mit Version 9 (alle Uebergabe-Hooks).
- [ ] **Custom Factions, weitere Stellen ohne Hook:** B8-B19 und `brain.FactionName` (`mods\CustomFactions.md` 4, 6).
- [x] ~~TA weiter (CORE, Kampf)~~ - entfallen 13.12.: TA-Vorlage und SCTA entfernt (Dragun kein Interesse).
- [ ] **Custom Factions V9 im Spiel pruefen** (ausgeliefert 12.12., alle Uebergabe-Hooks): Partie mit Nomads und
      KI-Nomads. Checkliste `mods\CustomFactions.md` 6.
- [ ] **CF-Quelle aufraeumen** (Paul 12.12. "bei Gelegenheit"): Quelle liegt im ruhenden SupComNet-Repo,
      Uebergabe-Ordner doppelt Teile davon.
- [ ] **Custom Factions, ungeprueft** (`mods\CustomFactions.md` Abschnitt 6): `UIUtil.UIFile(nil)` bei fehlendem
      `Icon`/`VeteranIcon`; Rueckfall `NONE` in `missiontext.lua`; ParagonGame und `SpawnWaveThread` fuer Index > 4;
      laeuft `LaunchUpgradeThread` auch fuer menschliche Armeen.
- [ ] **SupremeScoreBoard** zeigt fuer Index 5 immer das Nomads-Icon und bricht ab Index 6 ab
      (`mods\CustomFactions.md` 4 C) - melden oder per CF umleiten, Entscheidung Paul.

### NavyRebalance (`mods\NavyRebalance.md`)

- [ ] **Barnacle-Emitter pruefen (2026-12-13):** **Code-Teil erledigt 2026-12-21:** die alten Emitter-Namen werden
      nicht mehr benutzt. `NavyRebalance\units\UES0206\UES0206_Script.lua` Z. 5-12 nimmt sechs `naval_mine_*`-Emitter aus
      `NavyRebalance\effects\emitters\` - Inhalt gleich den LOUD-eigenen BlackOps-Minen
      (`LOUD\gamedata\BlackOps\mods\BlackOpsUnleashed\effects\Emitters\`, Verwendung
      `...\lua\BlackOpsEffectTemplates.lua` Z. 240), gleiche Basisspiel-Texturen `/textures/particles/...`.
      `underwater_idle_bubbles_01_emit.bp` (Z. 96) nutzt auch LOUD selbst (`lua\EffectTemplates.lua` Z. 265,
      `lua\TerrainTypes.lua` Z. 168), `underwater_vent_bubbles_02` LOUDs `WyvernBattlePack\...\WEL0304_Script.lua` Z. 91.
      **Offen nur noch im Spiel:** Mine zuenden, Effekt und Skalierung 2.0 ansehen, Log auf Emitter-Warnungen.
- [x] **Barnacle-Absturz pruefen (2026-12-13):** **Erledigt 2026-12-13 (Paul): Minen explodieren** (Stand 736750c). Mine legen, Gegner drueberfahren lassen. Erwartet: eine Explosion,
      Mine weg, im Log keine `ues0206::CreateProjectile`-Flut, kein `Can't find texture .../ues0206_albedo.dds`.
      Seit 2. Fix: Waffe nach `MineStructureUnit`-Muster. Ungeprueft: ob die Mine auf Sub-Ebene Ueberwasser-Schiffe
      erfasst (`FireTargetLayerCapsTable`, `MaxRadius` 3). Falls weiter keine Explosion: neues `LOUD.log` schicken.
- [ ] **Mehrspieler-Test Barnacle (2026-12-13):** alle Spieler auf demselben Stand (im Log je Spieler
      `Loaded 20 resources from mod at /mods/navyrebalance`). Pruefen: kein Desync, keine `ScaleEmitter`-
      oder `CreateProjectile`-Fehler. Ungeprueft.
- [ ] **Balance-Test (2026-12-13):** Turtle-Kanonen 600 und Torpedo 1,5 km (trifft der Torpedo am Rand?),
      Yathsou-Flak 50 DPS im Tooltip und Tempo 70 m/s, Cooper Torpedo 540 / 1 km, Wasserbombe 350. Ungeprueft.
- [x] **Turtle Sonar 72 (1,44 km) < Torpedo-Reichweite 1,5 km** - erledigt 2026-12-13 (Paul): Sonar 100 (2 km).
- [x] **Cooper "(FF)"**: geklaert 2026-12-13 (Paul) - gemeint war die AoE-Waffe (Wasserbombe) mit 350, Torpedo bleibt 540.
- [ ] **4DC-Original meldet** (optional): gleicher Fehler in `4D-CompatabilityPack\mods\4DC\units\UES0206\UES0206_unit.bp`.


(Zweiter, aelterer NavyRebalance-Abschnitt hier angehaengt, 2026-12-21)

- [ ] **TESTLAUF** - Pruefliste in `mods\NavyRebalance.md` Abschnitt 8. Neu angelegt
      2026-10-14, im Spiel ungeprueft.
- [x] **Cooper (XES0102): Colin hat `STRUCTURE` aus den Zielprioritaeten der Wasserbombe
      gestrichen, unser Merge nicht.** Entschieden 2026-10-14 (Paul): **bleibt wie LOUD** -
      das Torpedoboot greift weiter Gebaeude an. Kein Eingriff noetig.
- [x] **T1-U-Boot-Torpedos uneinheitlich** (Abschnitt 5.2): Sylph/Sliver halbiert,
      Tigershark -18 %, Sou-istle unveraendert. So lassen? (Entscheidung Paul) **Entschieden 2026-12-21 (Paul): so lassen.**

- [x] **Laeuft BrewLANs Hook `hook\lua\sim\AdjacencyBuffs.lua` unter LOUD ueberhaupt?**
      Er referenziert `AdjBuffFuncs` und `DefaultBuffAffect`; beide sind in
      `gamedata.entpackt\lua\lua\sim\AdjacencyBuffs.lua` **`local`** (Z. 1, 3, 4). ~~Ein
      Hook laeuft in derselben Umgebung, sieht aber die Locals des Originalchunks nicht.~~ **2026-12-21:**
      Hooks sehen die Locals (Punkt "Widerspruch Hook-Locals" unter Nomads) - der Hook duerfte also laufen.
      **Nur mit einem Testlauf bei aktivem `BrewLAN_Units` zu klaeren.** Erwartete
      Logzeile: `Hooked /lua/sim/AdjacencyBuffs.lua with ...`, danach entweder Ruhe oder
      ein `attempt to index nil`.
      **Aus dem Code beantwortet 2026-12-21:** ja. Der Hook
      (`LOUD\gamedata\BrewLAN_LOUD\mods\BrewLAN_Units\BrewResearch\hook\lua\sim\AdjacencyBuffs.lua`) braucht
      `AdjBuffFuncs`, `DefaultBuffAffect`, `DefaultBuffRemove` (Locals Z. 1, 3, 4 des Originals, fuer Hooks sichtbar),
      die fuenf `AdjBuffFuncs.*BuffCheck` (alle in `lua\sim\AdjacencyBuffFunctions.lua`) und die globale Tabelle
      `T1PowerGeneratorAdjacencyBuffs` (vorhanden). Wirkt nur mit aktivem BrewResearch. Logzeile beim naechsten Test
      mit BrewLAN nebenbei ansehen.

### T4UnitAdditions (`mods\T4UnitAdditions.md`)

- [ ] **TESTLAUF `T4UnitAdditions`** - Pruefliste in `mods\T4UnitAdditions.md` Abschnitt 12. Erstmals mit
      geaendertem Code; nichts davon ist im Spiel gesehen.
- [ ] **T4 behindern sich beim Verladen** (Paul, 2026-10-14). Vermutung: ein einziger
      Andockpunkt der Acclamator, mehrere grosse Einheiten draengen gleichzeitig hin.
      Nicht untersucht; nur angehen, wenn es im Spiel stoert.
- [x] **KI und T4-Transport:** versucht LOUDs KI nun, T4 zu verladen? **Nein, aus dem Code 2026-12-24:** `GetTransports` kennt nur `TransportClass` 1-3, und die Acclamator ist nicht fuer die KI angemeldet. `mods\T4UnitAdditions.md` Abschnitt 14.
- [ ] **Testlauf KI-T4-Transport** (gebaut 2026-12-24, `mods\T4UnitAdditions.md` 14.1): UEF-KI mit T4UnitAdditions.
      Baut sie Acclamators (`mkt0409`)? Log nach `T4Transport` durchsuchen: `... T4 abgesetzt bei` bzw.
      `keine <n> freien Acclamators` / `abgebrochen: ...`. Nehmen die Acclamators T4 auf und setzen sie am Ziel ab?
      Gehen sie danach zurueck in den Pool? Werden Acclamators faelschlich fuer normale Transporte reserviert?
- [ ] **`BasegameBugfixes` im Spiel pruefen** (Fix selbst bestaetigt, jetzt im neuen Mod):
      Mod-Manager zeigt "Basegame Bugfixes" mit Reparatur-Icon; Log
      `Hooked /lua/terranunits.lua with /mods/basegamebugfixes/...`; Fatboys bei vollem
      Lager sichtbar. `mods\BasegameBugfixes.md` Abschnitt 6.
- [ ] **`UEL0402`: Einnehmen und Patrouillenhilfe** (`RULEUCC_Capture`, `PATROLHELPER`)
      mit der neuen Baurate noch nicht geprueft.
- [x] **`SSL0403`: kann `restrictedData[group]` in LOUD `nil` sein?** Der Nil-Schutz in
      `CheckBuildRestrictionsAllow` (Z. 132-141) setzt das voraus. **Aus dem Code 2026-12-24:** ja, bei
      einer im Profil gespeicherten Sperre aus einem abgeschalteten Mod. Dann bricht aber schon
      `simInit.lua` Z. 236 ab; der Schutz ist harmlos und bleibt. `mods\T4UnitAdditions.md` 5.2.
- [x] **`VEB2302` in t4add, weil `SquareShields` LOUD Unit Additions ausschliesst?**
      Einschaetzung, nicht belegt. **Stand 2026-12-24:** Die Folge ist belegt (beide Mods schliessen
      LOUD Unit Additions aus, ohne Kopie fehlte der Flayer II). Die Absicht ist aus dem Code nicht
      zu klaeren. Die Kopie bleibt. `mods\T4UnitAdditions.md` 9.2.

### AirForceRebalance (`mods\AirForceRebalance.md`)

#### Aus der Dringend-Liste (aus Dringend-Liste verschoben 2026-12-21)

- [x] Penetration Fighters entfernen. (2026-12-20: SAA/SRA/SSA/SEA0313 nach `_Altlasten`, KI-Eintrag und Texte raus)
- [x] Änderungen am ASF entfernen. (2026-12-20: UAA/URA/XSA/UEA0303 nach `_Altlasten` - LOUD-Originalwerte)
- [x] Nomads-ASF ebenfalls auf dasselbe Level wie die übrigen ASF setzen. (2026-12-20: XNA0303 auf LOUD-ASF-Werte; ungetestet)

- [ ] **TESTLAUF** - Pruefliste in `mods\AirForceRebalance.md` Abschnitt 11. Neu angelegt
      2026-10-14, nichts im Spiel gesehen. Wichtigste Punkte: Merge wirkt (Kosten im
      Baumenue), Longbow ohne Lua-Fehler, Ausbauten von Longbow/Vindicator bauen (Bayblade seit 2026-10-16 entfernt)
      fertig.
- [x] **`BuildRate = 15` fuer Ausbauten** (Longbow, Bayblade, Vindicator) - bestaetigt
      (Paul, 2026-10-14).
- [x] **Ialosaare `TightTurnMultiplier = 10000`** (Colin, vorher 1.02) - geklaert
      2026-10-14 (Paul): wirkt auf die Drehung des Modells, nicht auf den Bewegungsvektor;
      die Einheit fliegt weiter die Kurve. Bleibt.
- [x] **Orlok ohne Bausymbol** - Irrtum: lag in `UEF_trans_men\textures\...`, jetzt im Mod
      (2026-10-14).
- [x] **T2-Flak feuert aus dem Transport?** **Entschieden 2026-10-14 (Paul): nein, keine
      T2-Flak feuert aus dem Transport.** Bisheriger Text: Colin hatte nur dem UEF-Sky-Boxer
      (`UEL0205`) `Transport.CanFireFromTransport = true` gegeben - ein reiner UEF-Vorteil.
      Ascendant (`UAL0205`), Banger (`URL0205`), Iashavoh (`XSL0205`) haben es nicht. LOUD
      vergibt die Faehigkeit sonst symmetrisch (T1-Bots aller Fraktionen, einige ACUs).
      **Zurueckgenommen 2026-10-14 (Paul)**, Merge-Datei liegt in
      `_Altlasten\AirForceRebalance\units\UEL0205\`. Moeglichkeiten: so lassen, oder alle vier
      T2-Flaks (je eine Merge-Zeile).

### DynamicGameplay (`mods\DynamicGameplay.md`)

- [ ] **Panopticon (SEB3404): zeigt das Omni-Feld allein getauchte U-Boote?** Engine-Verhalten, ungeprueft.
      Ab `Xband_Dish` werden sie per Suchlauf mit `WaterVision` sichtbar (`units\SEB3404\SEB3404_Script.md`).
      Im Spiel: U-Boot im Omni-Radius vor und nach `Xband_Dish`.

### SquareShields (`mods\SquareShields.md`)

- [x] **Zeigt Thanatos eine Todesanimation?** **Veraltet, 2027-01-01:** Der Pfad ist laengst korrigiert, `XSBSSG01_unit.bp` Z. 61 zeigt auf `/mods/squareshields/units/XSBSSG01/XSBSSG01_ADeath1.sca`, die Datei liegt im Mod (CHANGELOG). Nur noch im Testlauf ansehen. Urspruenglicher Eintrag: `SquareShields\units\XSBSSG01\XSBSSG01_unit.bp`
      Z. 61 verweist auf `/units/XSBSSG01/XSBSSG01_ADeath1.sca`. Diesen Pfad gibt es im
      VFS nicht (`/units/` speist sich nur aus `units.scd` und `civ_units.scd`). **Ob die
      Engine trotzdem aufloest, ist unbelegt** - die Aufloesung von `.sca`-Pfaden steht
      nicht im Lua-Code, und das Log meldet fehlende Ressourcen nicht. Der Pfad steht so
      auch im Original von `LOUD Unit Additions` und in `XSBSSG02`.
      Wenn die Animation fehlt: auf `/mods/squareshields/units/XSBSSG01/...` aendern.

### ImprovedHydrocarbonPowerPlants (`mods\ImprovedHydrocarbonPowerPlants.md`)

- [ ] **Erscheint `config.lua` im Mod-Manager?** Neu und ungeprueft. Erwartet: zwei
      Auswahlfelder. Erscheint stattdessen `has an empty or malformed config file` im
      Log, ist die Datei fehlerhaft.
- [ ] **Werden die Mod-Bilder angezeigt?** Beide Mods verweisen mit `icon` auf ein `.dds`
      aus `textures.scd` statt auf eine eigene Datei. Aus `modmanager.lua` Z. 1131/1365
      abgeleitet, **nicht im Spiel gesehen**.
- [x] **Baut die KI die Hydrocarbon-Aufstiege?** Aus dem Code 2026-12-24: ja, `SelfUpgradeThread` fuer
      `HYDROCARBON` folgt `UpgradesTo` (`defaultunits.lua` Z. 769-797). `mods\ImprovedHydrocarbonPowerPlants.md` 12.
- [x] **Was aendert `LOUD Integrated Storage` an `BEB1302` / `BAB1302` / `BRB1302` /
      `BSB1302`?** Aus dem Code 2026-12-24: ein weiterer Aufstieg der T3 zur "& Storage"-Fassung (`b?b1304`),
      dazu `BuildRate`, `StorageEnergy 1000`, Pause/Stopp. Laedt nach uns und mischt sich ein. **Paul 2026-12-24: so lassen.**
      `mods\ImprovedHydrocarbonPowerPlants.md` 12.

### Ableitung aus `UEF_trans_men`, allgemein (`18_ABLEITUNG.md`)

- [ ] **Rest von `UEF_trans_men`: 4 Einheiten mit Aenderung, in keinem anderen Mod** -
      Uebersicht mit Werten und Fragen: `18_ABLEITUNG.md` Abschnitt 6.1
      (Stand 2026-10-14, Dateihash gegen alle `usermods\` und gegen `gamedata.entpackt`;
      die 6 Raketeneinheiten stecken jetzt in TacticalMissileUpgrades):
      SAB0104 Pearl (Ingenieurstation Aeon) - in `gamedata.entpackt` nicht vorhanden,
      Herkunft ungeprueft.
      SSL0324 Yenesel (BrewLAN, mobile Sensoreinheit Seraphim) - stark umgebaut: Radar
      196 -> 400, Omni 52 -> 100, Unterhalt Energie 400 -> 2500, Script geaendert.
      Schwebte schon bei BrewLAN (`MotionType` Hover), Colin aendert nur das Icon auf
      amphibisch. Gegenstuecke in BrewLAN_LOUD, von Colin **nicht** angepasst: SAL0324
      Metatron (Aeon), SRL0324 Adramelech (Cybran); fuer UEF keins gefunden.
      Ein Extrakt nur der Yenesel waere einseitig - Entscheidung Paul.
      BAL0310 Wraith (BlackOps) - Werte geaendert, Wasserbombe entfernt.
      WRL0404 Megaroach (LOUD Unit Additions) - billiger, schneller, Schaden gesenkt.
      **Unveraendert gegenueber LOUD, nichts zu tun:** XSL0402 Gewittersturm (Basisspiel),
      WSB0104 Dehgarwof (LOUD Unit Additions).
      **Schon anderswo, dateigleich mit Colin:**
      - 9 Massenextraktoren/-speicher (SAB1312, SRB1312, SSB1312, SEB1312, UAB1302,
        URB1302, UEB1302, XSB1302, UEB3106) in `T4MassExtractors\units\`.
        Dessen `mod_info.lua` sagt noch "Vorlage - noch ohne Inhalt" - veraltet.
      - 5 Einheiten (SRL0319 Dr. Greg House, BSB4205 Au-iya, SRB4313 Nightshade,
        URB4203 Twilight, SRB2221 Whisper) in `advanced_rebalence\units\` (Colin, eingefroren).
      Erledigt ohne Mod: Sky Boxer (UEL0205, Colins Aenderung verworfen), Torrent
      (XAS0306, unveraendert gegenueber LOUD).

### NOMADS-try_b4_ur_BI / Bi-Men (keine eigene Mod-Doku; Notizen in `mods\Nomads.md` 13, 15)

#### Aus der Dringend-Liste (aus Dringend-Liste verschoben 2026-12-21)

- [x] Shield-Funktion reparieren. (2026-12-20, siehe SAB 4401; ungetestet)
- [x] stop xns3301 from viewing when targetet unit dies (eye of piffpuff) **2026-12-21, ungetestet:** SSB3301 beendet die Sicht, sobald das Ziel stirbt (`NOMADS-try_b4_ur_BI\units\SSB3301\SSB3301_script.lua`).

#### SAB 4401 – Shield-Problem

Das Schild `SAB4401` verhält sich nicht wie vorgesehen: Es generiert keine Schilde für umliegende Units.

- [x] Ursache prüfen. Vermutung: Es wird noch auf `Nomads-4-loud` zugegriffen. **Bestätigt (2026-12-20):** Schild-Meshes und -Emitter `/effects/Entities/Shield05/...` gab es nur über das archivierte nomads-4-loud; fehlende Emitter ließen `Unit.OnShieldEnabled` abbrechen.
- [x] Shield-Implementierung bzw. Kompatibilität mit der aktuellen LOUD-Version korrigieren. Pfade auf `/mods/nomads/effects/Entities/...`, Skript nil-sicher. Ungetestet.

Relevanter Fehler:

```text
...\gamedata\lua.scd\lua\sim\unit.lua(5154): in function `OnShieldEnabled'
...\gamedata\lua.scd\lua\shield.lua(545): in function <...\gamedata\lua.scd\lua\shield.lua:513>
```

#### SEA0401

Das Unit-Script wird nicht korrekt geladen. Das Spiel fällt deshalb auf die Basisklasse `Unit` zurück.

- [x] Script-Fehler in `sea0401_script.lua` beheben.
- [x] Anschließend prüfen, ob die Unit wieder korrekt funktioniert.

Fehlermeldung:

```text
Problems loading module '/mods/nomads-try_b4_ur_bi/units/sea0401/sea0401_script.lua'.
Falling back to 'Unit' in '/lua/sim/unit.lua'.
```

### Ohne klare Mod-Zuordnung (aus Dringend-Liste verschoben 2026-12-21)

Von Hand abgehakt; welcher Mod die Aenderung traegt, steht nicht in der Doku - bitte zuordnen.

#### 6. Pause-Button / Upgrade-Verhalten

- [x] Sicherstellen, dass alle Units, die eine Pause-Funktion benötigen, einen Pause-Button haben. (storages speziell)
- [x] Das gilt ausdrücklich auch für Mass Storages, die Upgrades durchführen können.

#### 9. Upgrade-Bereinigung

- [x] T2 → T3 Energy Storage: Upgrade ergänzen bzw. prüfen.
- [x] T3 Shield Upgrade entfernen.
- [x] Kein T3 → T3 Stealth-Upgrade und keine entsprechenden Build-Upgrade-Sachen.

### AdjacencyRebalance (`mods\AdjacencyRebalance.md`)

- [ ] **TESTLAUF** - Pruefliste in `mods\AdjacencyRebalance.md` Abschnitt 6. Neu angelegt
      2026-10-21, im Spiel ungeprueft.

### AirForceRebalance - Orlok (SRA4212), Befund 2026-10-21

- [x] **Zweite Kanone der Orlok feuert vermutlich nie.** Blueprint hat zwei Waffen
      (`MainLaser`, `Laser`), das Script nur eine Klasse (`MainLaser`). Fuer `Laser` liefert
      LOUD die nackte Basisklasse (`lua.scd`, `lua/sim/Unit.lua` Z. 4249, `GetWeaponClass`);
      `lua/sim/Weapon.lua` hat weder Salvenzustaende noch `CreateProjectileAtMuzzle` - die
      stehen erst in `defaultweapons.lua` (Z. 68 ff., Strahl Z. 1840 ff.). Gleiches Muster wie
      bei Colins Uyanah (`mods\AirForceRebalance.md` 6.3). Folge: tatsaechliche Luft-DPS ca. 92
      statt 185 (LOUD-Formel). Im Spiel pruefen (feuert nur ein Strahl?), dann Entscheidung
      Paul: zweite Kanone mit Klasse versehen oder Waffe entfernen.
      **Aus dem Code 2026-12-25 bestaetigt:** `GetWeaponClass` (`LOUD\gamedata.entpackt\lua\lua\sim\Unit.lua` Z. 4257-4259) gibt fuer
      `Laser` die Basisklasse `LOUD\gamedata.entpackt\lua\lua\sim\weapon.lua` zurueck. Dort ist `Fire` leer (Z. 365-367), `OnFire`
      wendet nur Buffs an (Z. 369-378), und es gibt keinen Strahl- oder Geschossaufbau und keine
      Feuerzustaende. Die linke Kanone (`Wep_Left`) zielt hoechstens, schiesst aber nie. Offen ist
      nur noch die Entscheidung von Paul.
      **Paul 2026-12-25: feuern lassen.** `SRA4212_script.lua` hat jetzt eine Klasse `Laser` wie `MainLaser`.
- [ ] **Testlauf Orlok:** feuern beide Strahlen (links und rechts)? Faellt die Tarnung beim Schuss?
- [ ] **Orlok-Tarnkappe:** nur am Boden einschaltbar (`SRA4212_script.lua`, `OnScriptBitClear`
      nur bei `self.Landed`), bleibt nach dem Abheben an bis zum ersten Schuss; KI-Orloks
      starten getarnt. Kostet 80 Energie/s. Ist so gewollt? (Paul)
### TacticalMissileUpgrades (`mods\TacticalMissileUpgrades.md`)

- [ ] **TESTLAUF** - Pruefliste in `mods\TacticalMissileUpgrades.md` Abschnitt 7. Neu
      angelegt 2026-10-14, im Spiel ungeprueft.
- [x] **Nutzt LOUDs KI Ausbauketten bei Verteidigungsgebaeuden?** Aus dem Code 2026-12-24: ja. Der
      Sammelzweig in `defaultunits.lua` Z. 887-893 startet fuer jedes KI-Gebaeude mit `UpgradesTo` einen
      `SelfUpgradeThread` (nach 300 s, alle 36 s, nur bei Ueberschuss: Masse 1.01, Energie 1.03).
      `mods\TacticalMissileUpgrades.md` 6.

### PlayTest (`mods\PlayTest.md`)

_Nichts offen._

### Nomads (`mods\Nomads.md`)

#### Aus der Dringend-Liste (aus Dringend-Liste verschoben 2026-12-21)

- [x] nomaden bauanimationen aktivieren (wurden deaktiwiert da sie nicht ausgingen, diesen feher auch beheben) **2026-12-21, ungetestet:** Bau-Wuerfel wieder an, Emitter werden selbst gehalten und zerstoert (`mods\Nomads.md` 15).
- [x] display upgrades wie bei scu's bei der auswahl auch für andere units wie den xnl0303 oder den yoinker air transport **2026-12-21, ungetestet:** Upgrade-Icons ueber der Einheitenansicht fuer jede Einheit mit Upgrades (`mods\Nomads.md` 15). Yoinker = XNA0104.

#### XEA0002

- [x] `XEA0002` entfernen, falls die Nomads-Basisstruktur wiederhergestellt wird. (2026-12-20: Bi-Men-Kopie überschrieb LOUDs UEF-Satelliten; entfernt, Nomads-ACU nutzt LOUDs XEA0002)
- [x] Commander-Upgrades prüfen: `Intel Probe` und `Intel Probe ADV`. (2026-12-21, ungetestet, siehe nächster Punkt)
- [x] (2026-12-21, ungetestet; `mods\Nomads.md` 14 – FAF-Code mit Sonde über die Fregatte, kein XEA0002) Prüfen, ob sich die Upgrade-Probleme beheben lassen und auf original NOMADS code zurucksetzten lässt (ohne louds nea0002 satalite sondern mit den nomads intel probs und den augen effekten: "\LOUD\usermods\Nomads\textures\ui\common\game\orders\intelprobe_btn_over.dds" unter anderem)

#### Engineering Transporter

- [x] (2026-12-20, ungetestet) Upgrades der Engineering Transporter reparieren; aktuell funktionieren sie nicht wie vorgesehen. Unit soll mehr health haben nachdem sie geupgradet wird sowas
```
warning: Error running lua script: ...liance\loud\bin\..\gamedata\lua.scd\lua\sim\unit.lua(4650): attempt to call method `OnCmdrUpgradeStart' (a nil value)
         stack traceback:
         	...liance\loud\bin\..\gamedata\lua.scd\lua\sim\unit.lua(4650): in function <...liance\loud\bin\..\gamedata\lua.scd\lua\sim\unit.lua:4648>
```

#### 4. Beamer

- [x] Beamer darf nur unsichtbar werden, wenn es mindestens 3 Sekunden stillsteht. (2026-12-20, XNL0402, ungetestet)
- [x] Cooldown: 3 Sekunden. (Alle übrigen bisherigen Regeln bleiben unverändert.)

- [ ] **TESTLAUF** (Paul, am Ende aller Phasen) - Pruefliste in `mods\Nomads.md`.
- [x] **Testlauf 3** (ausgewertet 2026-11-13, `mods\Nomads.md` 11; Testlauf 2 lief mit veraltetem Nomads-Stand, `mods\Nomads.md` Abschnitt 11): vorher beim
      Mitspieler Nomads-Ordner auf `origin/main` bringen und `LOUD\bin\LoudDataPath.lua` durch das LOUD-Original
      ersetzen (sucht dort das BrewLAN-Icon-Paket in `usermods\`). Pruefen: Nomads-Einheiten entstehen (XNL0001,
      XNO0001), Spieloberflaeche baut sich auf, Capacitor-Balken im Skin der eigenen Fraktion; aus `NomadsRoot.scd`:
      Upgrade-Icons, Baumenue-Icons, Order-Icons der Faehigkeiten-Leiste, Strategie-Icons land1_aa_arty/
      land2_stunner/land3_armored.
- [ ] **Testlauf Korrekturen 2026-12-13** (`mods\Nomads.md` 12): Orbital-Schlag Stufe 1/2 trifft den Klickpunkt,
      mehrere Ziele nacheinander, Fregatte folgt dem ACU (Ursache des Nicht-Folgens **unbelegt**), 1 Ladung pro Schlag;
      XNB4305 baubar; Sounds XNL0107 / ACU-Landung.
- [ ] **Testlauf Dringend-Liste 2026-12-20** (`CHANGELOG.md`): SAB4401 projiziert Schilde; Ingenieur-Transporter
      XNA0104/XNA0107 Upgrades (mehr Leben, Bau-Freigaben, Entfernen); ACU Intel/Intel Probe ADV (ersetzt 2026-12-21,
      Entfernen); Taktikraketen unter Wasser ohne Fehler; Nomads-ASF; Nova XNL0303 Raketen ohne Kanonenziel;
      Beamer XNL0402 Tarnung (3 s Stillstand, 3 s Abklingzeit); Nomads-Ingenieur auswaehlen ohne `construction.lua`-Fehler.
- [ ] **Testlauf 2026-12-21:** Nomads-Gebaeude: Bau-Wuerfel erscheint und verschwindet nach Fertigstellung/Abbruch; Upgrade-Icons ueber der Einheitenansicht bei XNL0303/XNA0104; Eye of pifpuff SSB3301 Sicht endet mit dem Ziel; Nomads-Bomber ohne `DamageArea`-Fehler. ACU Intel Probe / Adv - Knopf in der Faehigkeiten-Leiste, Fregatte wirft Sonde, Sicht am
      Ziel, Abklingzeit, Entfernen (`mods\Nomads.md` 14); Nova XNL0303 Raketen auf 45 Reichweite.
- [ ] **Testlauf ACU-Slots** (`mods\Nomads.md` 12): Nomads-ACU kann Bau-Kette (links) und Kanone (rechts)
      gleichzeitig haben; Tempo im Command-Slot, Power Armor auf dem Ruecken.
- [ ] **Testlauf 4** (Korrekturen aus Testlauf 3, `mods\Nomads.md` 11): Nomads-Bodenplatten und Leuchteffekte
      sichtbar, Capacitor entladen ohne Buff-Fehler, T4-Ingenieur-Upgrade und dessen Entfernen, XNB0304 baut ohne
      Fehler. LoudDataPath beim Mitspieler weiterhin veraltet.
- [ ] **Ungeprueft:** Tasks aus `NomadsRoot.scd` werden geladen (Orbital-Schlag, Sonde, Nuke, Taktikrakete;
      `mods\Nomads.md` 6) - in Testlauf 3 nicht ausgeloest, Testlauf 4.
- [x] **Nicht untersucht** (Testlauf 3): `AddLights: No light emitter bones specified`, `woohoo is trying to cheat`.
      **2026-12-21:** AddLights kam vom Quantentor XNB0304 - `LightBones` fehlte gegenueber FAF, ergaenzt (Knochen
      Light1-6 im Mesh vorhanden). "trying to cheat" meldet die Engine ueber `Sync.Cheaters`
      (`LOUD\gamedata.entpackt\lua\lua\UserSync.lua` Z. 189-213), wenn ein Spieler ohne aktivierte Cheats einen
      Cheat-/Debug-Befehl absetzt; unsere Mods enthalten keinen solchen Aufruf (Suche nach `ConExecute`,
      `ExecLuaInSim`, `CheatsEnabled` in `usermods` leer). Welcher Befehl es war, steht nicht im Log - woohoo fragen.
- [ ] **Custom Factions:** fraktionsneutrale Hooks aus `uebergabe\CustomFactions\` in `CustomFactions.scd`
      uebernehmen (SupComNet-Seite). Ohne sie fehlen Nomads Vorlagen-Umrechnung, Vorab-Bau, KI-Vorlagen usw.
- [ ] **KI mit fester Fraktionszahl** (FactionSquads/FactionName, `factionnames`, EnhancementTable, Builder
      mit FactionIndex 1-4) - eigenes KI-Teilprojekt, Liste `uebergabe\CustomFactions\README.md` Abschnitt 3.
- [ ] **22 Ressourcenverweise ins Leere**, schon in nomads-4-loud (Projektil-/Meteor-Meshes und -Texturen,
      XNB9002, XNC0003, XNL0301) - Liste `mods\Nomads.md`.
      **2026-12-21:** XNB9002 (Mesh -> XNB9001) und XNL0301 (`Afold_2` -> `Afold2`) behoben. Offen: XNC0003 hat keine
      Texturen (auch FAF nicht); Projektil-/Meteor-Pfade zeigen auf Basisspiel-Ordner (`/projectiles/...`, `/env/...`) -
      gegen `$FA\gamedata.entpackt` pruefen (hier nicht vorhanden).
- [ ] **Vermischung Fraktions-Mods / Inhalts-Mods besprechen** (Paul): Nomads kennt jetzt die IDs
      beb1202/beb1302 aus ImprovedHydrocarbonPowerPlants (`mods\Nomads.md` 7). Generisch, Bruecken-Mods oder so lassen?
- [ ] **XNO2302 Deadline Bau-Effekt** mit LOUD-Shader `NomadBuild` (nur niedrige/mittlere Qualitaet in
      `effects/mesh.fx`) - im Testlauf auch bei hoher Shader-Qualitaet ansehen (`mods\Nomads.md` 8).
- [x] `shadowdir` fuegt neue Pfade hinzu? **Nein** (Testlauf 2, 2026-11-12) - ersetzt durch `NomadsRoot.scd`
      (`mods\Nomads.md` 6).
- [ ] **`particle.fx` der Quelle** nicht uebernommen (globaler Shader, Teamfarben-Trick) - pruefen, ob Nomads-Effekte
      ohne ihn falsch aussehen (`mods\Nomads.md` 8).
- [x] **Widerspruch Hook-Locals:** der BrewLAN-Punkt unter NavyRebalance sagt, ein Hook sehe die Locals des
      Originals nicht; die Custom-Factions-Lobby (`factionBmps`) und die neuen CF-Hooks (taunt, sorianutilities,
      hotbuild, construction) setzen das Gegenteil voraus. Im Testlauf klaeren und eine Fassung streichen.
      **Geklaert 2026-12-21 (aus dem Code, ohne Testlauf):** Hooks sehen die Locals des Originals - LOUDs mitgelieferter Mod UI-Party (`LOUD\gamedata\LOUD_Misc\mods\UI-Party\hook\lua\ui\game\borders.lua` Z. 16-20) benutzt `LayoutHelpers`, das nur `LOUD\gamedata.entpackt\lua\lua\ui\game\borders.lua` Z. 2 als `local` anlegt.
      Die Fassung "sieht die Locals nicht" (NavyRebalance/BrewLAN, `18_ABLEITUNG.md` 6.2) ist gestrichen.

### EnhancedPauseBehavior (`mods\EnhancedPauseBehavior.md`)

- [ ] **TESTLAUF** (Paul, 2 Spieler) - Anleitung in `mods\EnhancedPauseBehavior.md` Abschnitt 7.
- [ ] **Ungeprueft (exe):** `SessionSendChatMessage` wird waehrend der Pause zugestellt (FAF-Doku: getrennt von
      der Simulation).
- [ ] **Ungeprueft (exe):** ein Spieler kann die Pause eines anderen fortsetzen (abgeleitet aus FAF `pause.lua`).
- [ ] **Ungeprueft (exe):** ob der Absender seine eigene Session-Nachricht zurueckbekommt (Mod verkraftet beides).
- [ ] **Ungeprueft (SupComNet):** ob im Mehrspieler `gamemain.OnResume` feuert (Rueckfall ueber `SessionIsPaused()`).

### Mod-Icons (Paul 2026-10-22: "im Vorbeigehen")

- [ ] `advanced_rebalence` und `commanders` zeigen mit `icon` auf das archivierte
      `/mods/nomads-4-loud/icons/nomads.bmp` (ins Leere) - wird anders geloest (Paul).
      Uebrige Bild-Icons (CorrosiveOcean, CustomAI, PlayTest) sind eigene; `_Altlasten` ist egal (Paul:
      kein oeffentliches Repo).

### Bestand - aktiv zu beachten

- [x] `nomads-4-loud` (shadow, LoudDataPath-Patch) am 2026-10-22 durch `Nomads` ersetzt und nach
      `_Altlasten` verschoben; `NOMADS-try_b4_ur_BI` (Colin) ebenso (Paul).
- [x] **Hydrocarbon-Kraftwerke der Nomads** (CNB1202 Eckard, CNB1302 Guenter) aus Colins
      `NOMADS-try_b4_ur_BI` in `Nomads` uebernommen, nur mit ImprovedHydrocarbonPowerPlants aktiv
      (`mods\Nomads.md` 4.3). Im Testlauf beide Faelle pruefen (LOUD.log-Zeile `verbesserte Hydrocarbon-Kraftwerke`).

### CustomAI (`mods\CustomAI*.md`)

#### Aus der KI-Erweiterung (`mods\CustomAI.md`)

**Testlauf 1 (2026-08-06):** Sim-Absturz durch `_G.FOO`-Zugriff - behoben, Regel in
`04_LUA_SIM.md` Abschnitt 2 dokumentiert.
**Testlauf 2 (2026-08-07):** Sim startet. Registrierung, Hook-Weg und Template-Import
belegt. Uebergabemechanismus gefunden.

- [x] **Enthaelt `ScenarioInfo.ArmySetup[<Armee>].AIPersonality` innerhalb von
      `FirstBaseFunction` noch den Lobby-Key?** `GetBestBasePlan` laeuft vor dem
      Ueberschreiben in `SetupMainBase` Zeile 47 - aus der Aufrufreihenfolge abgeleitet,
      nicht getestet. **Davon haengt ab, ob eine eigene KI ueberhaupt gezielt greifen
      kann.**
      **Aus dem Code bestaetigt 2026-12-21:** ja. Einziger Schreiber im Sim ist `LOUD\gamedata.entpackt\lua\lua\AI\aiarchetype-managerloader.lua` Z. 47, nach `GetBestBasePlan` (Z. 41), das die FirstBaseFunction aufruft (Z. 98). (Quelle: LOUD-GitHub-Stand, nicht `$SRC` - bei Abweichung im Spiel `$SRC` pruefen.)
- [ ] **Naechster Testlauf:** Sonde heisst jetzt `AI: LOUD Sonde (Test)`. Erwartet:
      LOUDs Plan laeuft, `CUSTOMAI: FirstBaseFunction ...` erscheint im Log.
      Damit klaert sich, welcher Wert in `AIPersonality` steht.
- [ ] **Eigener Einstiegspunkt fuer eine echte KI.** Wenn LOUD zuruecktritt, muss der
      Mod selbst einen Plan forken - Hook auf `OnCreateAI`. Sonst laufen LOUD-Threads
      auf uninitialisierten Daten weiter:
      `loudutilities.lua(5291): attempt to loop over field 'HiPri' (a nil value)`.
- [ ] **Ziel festlegen:** Was soll die eigene KI anders machen?

#### Aus dem Templatevergleich (2026-08-08)

- [x] **Ist `gamedata.entpackt\lua\lua\AI\aiaddbuildertable.lua` aktuell?** Falls der
      Punkt oben sich im Spiel nicht bestaetigt, ist der entpackte Stand die erste
      Verdaechtige. Pruefverfahren: `01_ARCHITEKTUR.md` Abschnitt 2.
      **2026-12-21:** entfaellt vorerst - der Punkt oben ist aus dem Code bestaetigt.
- [ ] **`Builders[<name>].PriorityFunction` global umhuellen** - Muster fuer
      zeitgesteuerte KIs, aus dem Code abgeleitet (`sim\Builder.lua` Z. 209-224,
      `sim\BuilderManager.lua`), **im Spiel ungeprueft**. Offene Punkte: greift der
      Wrapper vor `Builder:Create`? Ist `aiBrain.CustomAIKey` in der
      `PriorityFunction` schon gesetzt? Bleiben fremde KIs wirklich unberuehrt?
      Beschreibung: `mods\CustomAI_Stellschrauben.md` Ebene 5.

#### Aus den NoRush-KIs (2026-08-08)

**Testlauf 5 (2026-08-08) hat die Mechanik vollstaendig bestaetigt** - vier eigene KIs
gleichzeitig, jede gewinnt ihre eigene Basiswahl, `NoRushOption` kommt an, keine Warnung.
Auswertung in `mods\CustomAI.md`, Testlauf 5.

- [ ] **Gegenprobe mit No-Rush = Off:** erwartete Zeile
      `NoRushOption = Off -> 0 Sekunden`, danach normales LOUD-Verhalten von Beginn an.
- [ ] **Wirkt die Sperre im Spiel?** In Lauf 5 nicht beobachtbar - die Partie endete vor
      der ersten Phasengrenze (7:00 bei NoRush 20). **Naechster Lauf: NoRush-Einstellung
      auf 5 stellen**, dann liegen alle drei Grenzen bei 1:45 / 2:45 / 3:45.
      Zusaetzlich die Debug-Schalter `DisplayFactoryBuilds` und `EngineerDialog`
      einschalten - ohne sie steht im Log nicht, was gebaut wurde.
- [ ] **Wirkt der Prioritaetsdeckel?** **Ungeprueft.** Zu pruefen im naechsten Lauf:
      baut die KI in Phase 1 wirklich nur eine Fabrik? Setzt sie nach Phase 3
      Wirtschaft vor Fabrik? Hilfsmittel: Debug-Schalter `PriorityDialog` - er
      protokolliert jede Prioritaetsaenderung, dort muesste `745` auftauchen.
- [ ] **Nebenwirkung des Deckels beobachten.** Mit nur einer Fabrik in Phase 1 sinkt
      die Ingenieurproduktion. **Vermutung:** der Wirtschaftsaufbau wird dadurch
      langsamer, nicht schneller - der Engpass koennte von "zu wenig Masse" auf "zu
      wenig Bauer" wechseln. Falls ja, Deckel lockern (z. B. 790, dann stehen Fabriken
      nur noch unter den Massextraktoren) oder die Sperre auf Phase 2 vorziehen.
- [ ] **Greift `AboveUnitCap75` noch?** `Land Factory Balance` hat im Original diese
      `PriorityFunction`. Unsere Umhuellung ruft sie weiter auf und deckelt nur das
      Ergebnis - im Log daran erkennbar, dass bei hoher Auslastung 10 statt 745 steht.
- [x] **Tooltips ergaenzen** - 22 Warnungen `No tooltip in table for key: aitype_customai_*`
      in Lauf 5. `enhancedlobby.lua` Z. 289 liest
      `usermods\CustomAI\lua\AI\CustomAITooltips\*.lua` mit einer `Tooltips`-Tabelle.
      Die Texte stehen schon als `Description` in `AIDefinitions.lua`.
      **2026-12-21:** erledigt - `CustomAI\lua\AI\CustomAITooltips\CustomAI.lua` (Commit 42397b5) deckt die einzige registrierte KI `customai_aeon_air` ab. Die 22 Warnungen stammen aus Lauf 5 mit damals mehr Eintraegen.
- [ ] **Bleiben fremde KIs unberuehrt?** In Lauf 5 lief keine Original-`AI: LOUD` mit.
- [ ] **Massestau in Phase 1.** `MassToFactoryValues` steuert, ab wann neue Fabriken und
      Basen entstehen. Ohne Truppenproduktion wird die Schwelle **vermutlich** sehr frueh
      gerissen. Falls die KI Fabriken baut, die nichts produzieren: `MassToFactoryValues`
      im `Apply()` anheben. **Ungeprueft.**
- [ ] **Zeiten nachjustieren** nach dem ersten echten 20-Minuten-Spiel.

#### Aus der Baureihenfolge (2026-08-08)

- [ ] **Hat die KI jetzt wirklich nur eine Fabrik?** Im naechsten Lauf beobachten.
      Erwartung auf Karte ueber 1024: eine Luftfabrik vom ACU, sonst nichts bis
      Phase 3. **Ungeprueft.**
- [ ] **Greift der Hook auf `/lua/defaultunits.lua`?** Erwartete Logzeile beim ersten
      Aufruf: `CUSTOMAI Fabrikaufstieg: customai_norush erst ab 4 Extraktoren ab Stufe 2`.
      Fehlt sie, wurde `LaunchUpgradeThread` nie mit gesetztem `CustomAIKey` gerufen -
      oder der Hook greift nicht. **Ungeprueft, neues Hookziel.**
- [ ] **Steigt die Fabrik danach wirklich auf?** Der Hook tut bei nicht erfuellter
      Bedingung nichts und verlaesst sich darauf, dass `FactoryBuilderManager.lua`
      Z. 630-636 erneut aufruft, sobald die Bauschlange leer ist. Bleibt die Fabrik
      dauerhaft auf T1, ist diese Annahme falsch und es braucht doch einen Wartethread.
- [ ] **`Assist Mass` bleibt bei 740 - richtig so?** Der Builder unterstuetzt Bau und
      Aufstieg von Extraktoren ab Stufe 2 (Umkreis 120, 4 Instanzen). Die niedrige
      Prioritaet ist Absicht: er greift, wenn ein Ingenieur nichts Besseres zu tun hat.
      **Grenze:** die Bedingung `LessThanEconMassStorageRatio { 60 }` schaltet ihn ab,
      sobald das Masselager ueber 60 Prozent steht - in Phase 1 also womoeglich meistens.
- [ ] **Greift der Kopiermechanismus?** Erwartete Logzeilen:
      `Kopie "Assist Mass - NoRush" aus "Assist Mass"`,
      `Bedingung LessThanEconMassStorageRatio entfernt`,
      `BuilderGroup "CustomAI_customai_norush_EngineerBuilder" mit 2 Kopien an das
      Template gehaengt`. **Ungeprueft.**
- [x] **Meckert `GlobalBaseTemplate.lua` beim Registrieren?** Es prueft, dass jeder Name
      in `template.Builders` in `BuilderGroups` existiert (Z. 33-37). Kaeme unsere Gruppe
      zu spaet, gaebe es dort eine Warnung. Die Reihenfolge in `Apply()` ist so gewaehlt,
      dass die Gruppe vor dem Anhaengen registriert wird - **ungeprueft**.
      **Aus dem Code 2026-12-21:** nein. `BuilderGroup{}` traegt sofort ein (`LOUD\gamedata.entpackt\lua\lua\system\GlobalBuilderGroup.lua` Z. 40), `NoRush.lua` Z. 1089 ruft es vor dem Anhaengen, `AIFactory.lua` registriert das Template erst danach (`BaseBuilderTemplate(template)`), die Pruefung steht in `system\GlobalBaseTemplate.lua` Z. 33-37.
- [x] **Ist `BuildersType` der Kopien richtig?** Beide sind `EngineerBuilder`. Bei
      Kopien von FactoryBuildern muss `Gruppentyp = 'FactoryBuilder'` gesetzt werden,
      sonst landet die Aufgabe beim falschen Manager.
      **Maschinell geprueft 2026-12-21:** alle 11 Kopien in `AIDefinitions.lua` haben denselben Gruppentyp wie die BuilderGroup ihres LOUD-Originals (9 x EngineerBuilder, `Engineer T1 - Initial` und `Sub Commander` FactoryBuilder).
- [ ] **Energieluecke zwischen T2-Deckel und T3-Ingenieuren.** `T3 Power Template` hat
      `BuilderType = {'T3','SubCommander'}`. Sind 4 T2-Kraftwerke erreicht, bevor der
      erste T3-Ingenieur steht, kann die KI **gar kein** Kraftwerk mehr bauen.
      Im Lauf auf Energieeinbrueche achten; notfalls T2-Grenze anheben.

#### Aus Testlauf 6, Beobachtungen im Spiel (2026-08-08)

Alle folgenden Aenderungen sind **ungeprueft** und stammen aus einem einzigen Lauf.

- [ ] **Hilft die Kopie `Assist Mass - NoRush`?** Beobachtung war: vierter T2-Extraktor
      stieg nicht auf T3, stattdessen zweiter Speicher. Jetzt ohne Lagerbedingung,
      Prioritaet 844 gegen 843 beim Speicher.

#### Aus Testlauf 8 (2026-08-08)

- [ ] **Kommen die Speicher jetzt?** Erste Sache, die im naechsten Lauf zu sehen sein
      muss - vier Speicher rund um jeden T2-Extraktor.
- [ ] **Welche Freigaben waren noch betroffen?** Jeder gesperrte Builder ohne eigene
      `PriorityFunction` kam bisher nie zurueck. Im naechsten Lauf pruefen, ob nach
      7:00 Flugabwehr und nach 11:00 Bodenabwehr tatsaechlich entstehen.
- [ ] **Steht die KI nach den Speichern wieder still?** Zwischen den vier T2-Extraktoren
      und 7:00 gibt es wenig zu tun: Extraktorplaetze belegt, Kraftwerke von LOUD selbst
      gedrosselt (`LessThanEnergyTrendOverTime { 45 }` in `T1 Power Template`), Fabriken
      und Verteidigung von uns gesperrt. **Moeglicherweise ist der Plan schlicht zu
      eng** - dann waeren Aussenposten (`Engineer Construction - Land Base`) der
      naechste sinnvolle Kanal.

#### Aus der Eroeffnung (2026-08-08, Testlauf 7)

- [ ] **Steigen die T1-Extraktoren jetzt auf T2?** Das war die Kernbeobachtung: es
      passierte nicht. Zwei Ursachen vermutet, beide behoben - Speicher gesperrt
      (Massetrend) und Kraftwerke mitwachsend (Energietrend). **Ungeprueft, ob eine
      davon oder beide der Grund waren.**
- [ ] **Reichen 6 T1-Kraftwerke fuer 4 T1-Extraktoren?** Zahl vom Nutzer vorgegeben.
      Falls die Extraktoren weiterhin nicht aufsteigen, ist Energie nicht der Engpass -
      dann liegt es am Massetrend oder an fehlender Unterstuetzung.
- [ ] **Greift `T2KraftwerkeImWechsel` wie gedacht?** Die Regel "hoechstens T3-Extraktoren
      plus 1" erzeugt die Abfolge nur, wenn die T3-Aufstiege ueberhaupt anlaufen.
      Stockt der erste T3-Extraktor, bleibt es bei einem einzigen T2-Kraftwerk -
      **moeglicher Energieengpass**.
- [ ] **Kommen die Speicher nach der Freigabe schnell genug?** Kopie mit Prioritaet 843
      und vier Instanzen. Falls zu langsam: Instanzen weiter hoch.
- [ ] **Zaehlt `MindestensT2Extraktoren` das Richtige?** Die Bedingung zaehlt
      `MASSEXTRACTION - TECH1`, also T2 **und** T3. Steigt ein Extraktor weiter auf T3,
      bleibt er mitgezaehlt - gewollt.
- [ ] **Fehlt der KI ohne T1-Aufklaerer etwas?** `Land Scout` und `Air Scout T1` sind
      dauerhaft gesperrt. Laut Nutzer unkritisch - Aufklaerung lohnt bei No-Rush
      ohnehin erst nach Ablauf der Frist.
- [ ] **Kommt die KI ohne T1-Einheiten ueberhaupt durch?** 13 Bauer dauerhaft aus.
      Falls zum Ablauf der No-Rush-Frist nichts dasteht, war die Sperre zu breit.
- [ ] **Greift `TransporterFreigabe`?** T3-Luftfabrik **und** Quantentor. Beides ist
      spaet - moeglicherweise kommen Transporter damit nie.

#### Erweitertes Verhalten "Airforce General" (2026-08-08)

**Teil 1 gebaut:** `FactoryCount` LAND 0 / AIR 8 / SEA 0, Land- und Marinefabrikbauer
dauerhaft gesperrt, Gunships und ASF auf Boden 650, Aufklaerer auf Deckel 300.
Alle Einheitenbauer in `Loud_AI_Factory_Air_Builders.lua` liegen im Original bei 600 -
ein flaches Feld ohne jede Rangfolge.

- [x] **Kleine Karten: die KI haette gar keine Fabrik.** Auf Karten bis 1024 baut der ACU
      ueber `CDR Initial Small Map` eine **Land**fabrik - und die ist jetzt dauerhaft
      gesperrt, ebenso der Rebuild-Bauer. Die KI stuende ohne Fabrik da.
      Abhilfe waere, `CDR Initial Small Map` und `CDR Initial Threat Nearby` zu sperren,
      damit `CDR Initial Large Map` uebrig bleibt - dessen Bedingung
      `MapGreaterThan 1024` wuerde dann aber ebenfalls scheitern. Sauber waere eine
      eigene Kopie des ACU-Startbauers mit `T1AirFactory`. **Gebaut 2027-01-01 (ungetestet):** Kopien
      `CDR Initial Small Map - Air` und `CDR Initial Threat Nearby - Air` in `AIDefinitions.lua` (Aeon-Airforce),
      `BuilderDatenWerte` setzt `Construction.BuildStructures = {'T1AirFactory'}`, Originale gesperrt.
      Die Lage war weniger schlimm als oben beschrieben: Die ACU-Startbauer waren nie gesperrt, der ACU baute also
      eine Landfabrik (nur Ingenieure), und die Luftfabrik kam ueber `Air Factory Rebuild`.
- [ ] **Testlauf kleine Karte (<= 1024) mit Aeon-Airforce:** baut der ACU als erstes eine Luftfabrik? Log:
      `CDR Initial Small Map - Air`. Auch auf grosser Karte mit nahem Feind (`Threat Nearby`).

##### Teil 2: Schwaerme, Czars und Zielwahl - gebaut 2026-12-21, ungetestet

Die Bausteine sind gefunden, alle in
`C:\Program Files (x86)\Steam\steamapps\common\Supreme Commander Forged Alliance\LOUD\gamedata.entpackt\lua\lua\AI\AIBuilders\Loud_AI_Formations_Air.lua`:

| Wunsch | Stellschraube | Fundstelle |
|---|---|---|
| 100+ Gunships vor dem Angriff | `PoolGreaterAtLocation { 'LocationType', 27, AIRGUNSHIP }` und `PriorityFunction ... < 28 -> 10` in `Hunt Gunships Large` | Z. 1422-1450 |
| kein Angriff mit kleinen Gruppen | `Hunt Gunships Defensive/Local/Economic` sperren | Z. 1265, 1317, 1370 |
| Verband groesser als das Template | `MergeLimit` (aktuell 64) | Z. 1458 |
| Ziel der Gunships: AA, Schilde, Kraftwerke | `PrioritizedCategories` in `BuilderData` | Z. 1460 |
| Angriff ab 10 Czars | `Czar Group`, `PriorityFunction ... AIRT4 < 3 -> 10` | Z. 2058-2075 |
| Ziel der Czar: Kommandant | `PrioritizedCategories` in `Czar Group` | Z. 2088 |

**Gebaut 2026-12-21 (ungetestet):** 100 Gunships vor dem Angriff und keine kleinen Angriffsgruppen.
`NoRush.lua` `BuilderKopieren` kennt jetzt `PlatoonMin` (Mindestzahl; Hoechstzahl = doppelt, weil LOUD sie mit
`CheatValue` multipliziert, `sim\PlatoonFormManager.lua` Z. 99-108). Kopie `Hunt Gunships 100 - NoRush` in
`AIDefinitions.lua` (100-200 Gunships, Original gesperrt, ohne `AirStrengthRatioLessThan`, Pool-Schwelle 99);
`Hunt Gunships Local/Economic/Super` dauerhaft aus.

- [ ] **Testlauf Gunship-Schwarm:** Logzeilen `PlatoonTemplate "GunshipAttack Large - customai_aeon_air - min 100"`
      und `Hunt Gunships Large` gesperrt; greift die KI erst mit 100 an? Fliegen sie zusammen los?
- [x] **`Hunt Gunships Defensive` sperren?** (Paul) Nimmt bei Luftverhaeltnis < 2 auch einzelne Gunships zur
      Verteidigung und leert damit den Pool. Bisher bewusst offen gelassen. **Entschieden 2026-12-21 (Paul): bleibt offen** - Basisverteidigung geht vor.
- [ ] **Testlauf Czar-Verband** (gebaut 2026-12-21): Kopie `Czar Group 10 - NoRush` (10-20 Czars, Ziel zuerst
      `COMMAND`, ohne `AirStrengthRatioLessThan`), `Czar Terror Attack/Assault` dauerhaft aus, Verteidigung offen.
      Pruefen: Logzeile `PlatoonTemplate "T4ExperimentalAirCzar - customai_aeon_air - min 10"`; startet der Verband
      erst mit 10? Fliegt er zum Kommandanten? (Ziel wird nur an bekannten Feindpositionen `aiBrain.IL.HiPri` gesucht,
      `aibehaviors.lua` Z. 9242 - ohne Aufklaerung findet er ihn ggf. nicht.)
- [ ] **Luftlage-Bedingung:** die Kopie greift nur bei `AirStrengthRatioGreaterThan { 3 }` an. Bei schwaecherer
      Luftlage bleiben 100+ Gunships zu Hause - gewollt?

**Was am Kopiermechanismus fehlt:**

- [x] `BuilderData` teilweise ueberschreiben (`PrioritizedCategories`, `MergeLimit`,
      `MissionTime`) - bisher wird `BuilderData` nur tief kopiert, nicht veraendert.
      **Veraltet, 2027-01-01:** `BuilderDatenWerte` konnte das schon (`NoRush.lua` `BuilderKopieren`); seit
      2026-12-21 auch mit Kategorien (`'Kategorie:...'`). Benutzt bei Gunship- und Czar-Kopie.
- [x] Die Schwellen stehen in **PriorityFunctions**, nicht in Bedingungen. **Umgangen 2026-12-21:** Die
      PriorityFunction der Originale gibt nur unterhalb der LOUD-Schwelle 10 zurueck und ist darueber wirkungslos.
      Die 100er- bzw. 10er-Grenze setzt `PlatoonMin` in der Platoon-Vorlage; ein Register war nicht noetig. Fuer eine
      Kopie braucht es eine neue Funktion. Die kann nicht in `AIDefinitions.lua`
      stehen (die Datei liest auch die UI), also braucht es ein Namensregister wie
      bei den `Bedingungen` - etwa `PoolSchwelle('AIRGUNSHIP', 100)`.
- [x] `Gruppentyp = 'PlatoonFormBuilder'` bei den Kopien setzen, sonst landen sie beim
      falschen Manager. **Erledigt 2026-12-21** bei beiden Kopien (`AIDefinitions.lua`).
**Antwort 2026-12-21:** Gunships brauchen **Kategorieobjekte** - `AirForceAI_Gunship_LOUD`
(`aibehaviors.lua` Z. 5224, gestartet von `AttackForceAI_Gunship`) reicht die Liste an
`AIFindTargetInRangeInCategoryWithThreatFromPosition` weiter, dort `EntityCategoryFilterDown(category, ...)`
(`aiattackutilities.lua` Z. 1066). Geloest ueber `'Kategorie:<Ausdruck>'` in `BuilderDatenWerte`, das
`NoRush.lua` `WertAufloesen` mit `ParseEntityCategory` umwandelt. Gunship-Ziele der 100er-Kopie gesetzt:
Flak (`ANTIAIR -AIR`), Schilde, Kraftwerke, Extraktoren, Ingenieure, Bodeneinheiten, Gebaeude.
**Korrektur:** `AirForceAI_Gunship_LOUD` fuehrt doch zusammen (Z. 5362-5364, `MergeWithNearbyPlatoons` bis
`MergeLimit`). Bei 64 und Verbaenden ab 100 greift das nicht - unschaedlich.
- [ ] **Testlauf Gunship-Ziele:** greifen die 100 zuerst Flak an, dann Schilde/Kraftwerke?

**Teilantwort 2026-12-21:** Fuer Czars (Plan `CzarAttack` -> `CzarBehaviorSorian` -> `FindExperimentalTarget`,
`aibehaviors.lua` Z. 9242) muessen es Zeichenketten sein, dort steht `ParseEntityCategory(priority)`. Fuer
Gunships (`AttackForceAI_Gunship`) weiter ungeprueft.

**Offene Sachfrage:** `PrioritizedCategories` wird bei `Hunt Gunships Large` mit
`categories.X`-Objekten befuellt, bei `Czar Group` dagegen mit **Zeichenketten**
(`'ANTIAIR STRUCTURE'`). Ob beide Formen ueberall funktionieren, ist **ungeprueft** -
`aibehaviors.lua` Z. 2965 reicht die Liste unveraendert weiter. Wenn Zeichenketten
ueberall gehen, koennte `AIDefinitions.lua` datenrein bleiben; sonst muessen auch die
Zielkategorien ins Register in `NoRush.lua`.

- [x] **Ob ein Platoon ueberhaupt 100 Einheiten fassen kann**, haengt am
      `PlatoonTemplate` (`GunshipAttack Large`) und am `MergeLimit`. Die
      Platoon-Vorlagen in `lua\AI\PlatoonTemplates\` sind **noch nicht gelesen**.
      **Aus dem Code 2026-12-21:** nein. `GunshipAttack Large` (`LOUD\gamedata.entpackt\lua\lua\AI\PlatoonTemplates\Loud_AI_Formation_Platoons.lua` Z. 85) nimmt 28-45 Gunships plus 0-6 Experimental-Flak; `GunshipAttack Super` 42-60. `AttackForceAI_Gunship` (`platoon.lua` Z. 5696) fuehrt nicht zusammen, das `MergeLimit = 64` des Builders wirkt dort nicht. *(Falsch, korrigiert unten bei "Antwort 2026-12-21": das gestartete `AirForceAI_Gunship_LOUD` fuehrt bis `MergeLimit` zusammen.)* Fuer 100 braucht es eine eigene `PlatoonTemplate` (z. B. Squad 100-100) oder mehrere Platoons - neue Aufgabe fuer Teil 2.

#### Aus dem ACU-Ausbau (2026-08-08)

- [ ] **Wird der ACU-Ausbau ueberhaupt erkannt?** Die Bedingung `KeinACUAusbau` prueft
      `u.Upgrading or IsUnitState(u, 'Enhancing')`. Fuer SCUs setzt
      `SCUSelfEnhanceThread` das Feld `Upgrading` ausdruecklich; **fuer den ACU ist es
      nicht belegt** - `CDREnhance` (`aibehaviors.lua` Z. 813) wurde nur bis Z. 855
      gelesen. Faellt beides durch, greift die Sperre nie und es passiert schlicht
      nichts (harmlose Richtung). Im Spiel beobachten, ob die KI beim ACU-Ausbau
      wirklich stillsteht.
- [ ] **Kostet die Erkennung zu viel Rechenzeit?** `aiBrain:GetListOfUnits(COMMAND)`
      laeuft hoechstens einmal je Tick und Brain (Zwischenspeicher in `NoRush.lua`).
      Bei mehreren KIs auf einer Karte auf Ruckler achten.
- [ ] **Verklemmt sich die KI, wenn der Ausbau haengt?** Bricht der Ausbau nicht sauber
      ab, blieben 24 BuilderGroups dauerhaft auf 10. `SCUSelfEnhanceThread` hat dafuer
      eine Zaehlerschleife; ob `CDREnhance` das auch hat, ist **ungeprueft**.
      Notausstieg waere eine zusaetzliche Zeitgrenze in `ACUBautAus`.
- [ ] **Sollen die ACU-Ausbaubedingungen gelockert werden?** `GreaterThanGameTime { 420 }`
      verhindert jeden Ausbau vor 7:00, dazu kommt
      `GreaterThanEconTrendEfficiencyOverTime { 2, 75, 1.015, 1.025 }`. Wenn die vier
      T2-Kraftwerke frueher stehen, wartet der ACU trotzdem. Mit dem Kopiermechanismus
      waere eine eigene Fassung je Fraktion moeglich - **noch nicht entschieden**,
      weil es vier bis fuenf Kopien braucht.
- [ ] **Steht T3-Flak jetzt wirklich zuerst?** Boden 760 gegen 750/751 im Rest der
      Verteidigung. Falls die KI trotzdem T2-Flak setzt, liegt es an den
      `BuilderConditions` (T3 braucht T3-Ingenieure), nicht an der Prioritaet.
- [ ] **Ist der Fabrikriegel "4 T3-Extraktoren" zu streng?** Er gilt ZUSAETZLICH zur
      Phasengrenze. Bei No-Rush 5 (Phase 3 bei 2:45) hat die KI dann kaum T3-Extraktoren
      - die Fabriken kaemen also praktisch nie. **Vermutung, ungeprueft.** Falls ja:
      Wert senken oder die Bedingung nur fuer laengere No-Rush-Zeiten setzen.
- [ ] **Quantentor auf 855 - zu aggressiv?** Das Tor ist teuer und steht jetzt ueber den
      nahen Massextraktoren (850). Wenn die Wirtschaft darunter einbricht, diesen Eintrag
      streichen; 850 war ohnehin schon in der Spitzengruppe.
- [ ] **SCU-Grenze 20 ausreichend?** Ergibt bei Einheitenlimit 5000 dreissig SCUs.
      Beobachten, ob die KI die Grenze ueberhaupt erreicht oder vorher an der
      Wirtschaft haengt.
- [ ] **Massespeicher auf 843 - Nebenwirkung?** Speicher stehen jetzt ueber
      `Mass Fab T2` (800) und den entfernten Extraktoren (760/755). **Vermutung:** die KI
      besetzt entfernte Massepunkte spaeter. Falls das stoert, auf 805 senken.
- [ ] **OPTIONAL: Hook auf `/lua/defaultunits.lua`** fuer die Aufstiegsschwellen der
      Extraktoren (`LaunchUpgradeThread`, Z. 793-820). Damit liesse sich der Weg
      T1 -> T2 -> T3 beschleunigen oder verzoegern. **Noch nicht entschieden** - waere
      ein neues Hookziel und beruehrt jede Einheit, nicht nur unsere KI. Die Weiche
      ueber `aiBrain.CustomAIKey` waere aber genauso moeglich wie bei den Buildern.
- [ ] **Reicht der Aufklaerungsvorlauf?** Aufklaerung laeuft erst ab Phase 4, also bei
      75 Prozent der No-Rush-Frist. Bedrohungskarte, Gegnerwahl
      (`loudutilities.lua` ab Z. 6270) und `CreateAttackPlan` starten dann bei null.
      Ob das restliche Viertel genuegt, ist **ungeprueft**. Im Log auf `AttackPlan`
      achten (Debug-Schalter `AttackPlanDialog`). Falls zu spaet: eine eigene Phase
      fuer die Aufklaerung einziehen, etwa bei 0.60.

#### Aus der Small/Smaller-Frage (2026-08-08)

- [ ] **Bauen Small und Smaller unterm Strich weniger Einheiten als Standard?**
      **Vermutung war: ja - das ist nicht belegt und eher zweifelhaft.** Die
      Fabrik- und Ingenieurgrenzen gelten je Basis (`FactoryCapCheck`,
      `BelowEngineerCapCheck` lesen
      `aiBrain.BuilderManagers[locationType].BaseSettings`), nicht je Armee. Bei
      gleichen `MassToFactoryValues` und weniger Fabriken an MAIN faellt
      `MassToFactoryRatioBaseCheck` frueher positiv aus - die KI expandiert also
      **frueher**, statt zu sparen. Gegenlaeufig: `ExistingBasesHaveGreaterThanFactory`
      und `AboveUnitCap65`. Messbar im Testlauf 5: Zahl der Basen und
      `GetArmyUnitCostTotal` gegen einen Standard-Lauf auf derselben Karte.
- [ ] **Wohin fliesst der Ueberschuss bei Smaller?** Kein Paragon-Bauer, keine
      T4-Wirtschaftsverteidigung. Beobachten, ob die KI stattdessen mehr expandiert
      oder ob Masse ungenutzt im Lager steht.

#### Noch nicht gelesen (`mods\CustomAI_Stellschrauben.md`)

- [x] **Die Manager im Inneren** - wie `aiBrain.BuilderManagers` Builder auswaehlen und
      ausfuehren. Meistgenutzte Struktur der KI (79 Vorkommen), Arbeitsweise unbekannt.
      **Veraltet, 2027-01-01:** steht laengst in `mods\CustomAI_Stellschrauben.md` "Die drei Manager".
- [x] **Zielauswahl der Angriffsplanung** - `AttackPlan.Goal` wird in
      `loudutilities.lua` ab Z. 1368 verwendet, aber woher kommt das Ziel?
      **2027-01-01:** `AIPickEnemyLogic` alle 8 Minuten, gewichtete Bedrohung (naeher = mehr), Schwerpunkt der
      Einheiten in der besten Zelle -> `CreateAttackPlan` -> `AttackPlan.Goal`. Der Git-Stand weicht von der aelteren
      Beschreibung ab. `mods\CustomAI_Stellschrauben.md` "Angriffsplanung", Nachtrag.
- [ ] `C:\Program Files (x86)\Steam\steamapps\common\Supreme Commander Forged Alliance\LOUD\gamedata.entpackt\lua\lua\AI\SkirmishStrategyList.lua`
- [ ] `C:\Program Files (x86)\Steam\steamapps\common\Supreme Commander Forged Alliance\LOUD\gamedata.entpackt\lua\lua\AI\aibehaviors.lua`
- [x] **Wirkung von `BuilderType` und `InstanceCount`** - bislang nur aus dem Namen
      erschlossen. **Veraltet, 2027-01-01:** beide stehen mit Code in `mods\CustomAI_Stellschrauben.md`
      (`InstanceCount`: Fabriken ignorieren ihn; `BuilderType`: getrennte Listen). Ergaenzt: `'All'`, stilles
      Verwerfen unbekannter Typen, Prioritaet > 100.
- [ ] **Debug-Schalter ausprobieren** - `ReportRatios` und `AttackPlanDialog` sind die
      beiden aussagekraeftigsten. Einmal einschalten und sehen, was im Log landet.

---

## Modsystem und Engine

Punkte, die aus dem Quellcode nicht eindeutig hervorgehen und beim ersten praktischen
Einsatz geklärt werden müssen. Ergebnis jeweils in der genannten Datei nachtragen.

- [ ] **Greifen Hooks auf `/lua/sim/Unit.lua` ueberhaupt?** Beim ersten Testanlauf wurde
      eine Umhuellung von `Unit.PlayAnimationThread` laut Log geladen und lief fehlerfrei,
      **wurde aber nie aufgerufen** - obwohl im selben Lauf zwei Gebaeude mit
      `AnimationDeath` gesprengt wurden.
      **Vermutung, UNBELEGT:** `Class()` kopiert die Methoden der Elternklasse beim
      Anlegen der Unterklasse, statt sie ueber eine Metatabelle nachzuschlagen. Dann
      traegt `StructureUnit` aus `/lua/defaultunits.lua` weiterhin die Originalfassung.
      **Reichweite:** falls das stimmt, sind Hooks auf `/lua/sim/Unit.lua` fuer die
      meisten Einheiten wirkungslos - das betrifft auch fremde Mods, die genau das tun.
      Pruefverfahren: `Class()` in `gamedata.entpackt\lua\lua\system\Class.lua` (oder wo
      immer sie definiert ist) lesen; Gegenprobe mit einem Hook auf
      `/lua/defaultunits.lua`, der `StructureUnit.OnKilled` umhuellt - dass Hooks dort
      greifen, ist belegt (`Hooked /lua/defaultunits.lua with /mods/customai/...`).
      Stillgelegte Testdatei: `usermods\PlayTest\hook\lua\sim\Unit.lua` (seit 2026-10-14
      unter `doc.claude\_Altlasten\PlayTest\hook\lua\sim\Unit.lua`).
      **Pruefkandidat gefunden (2026-08-16):** `usermods\AcidPools\hook\lua\sim\Unit.lua`
      ersetzt die Klasse komplett (`Unit = Class(UnitOld) { ... }`) statt nur eine Methode
      zu ueberschreiben. Nehmen Landeinheiten im Wasser Schaden, greift der
      Klassenersatz - dann liegt der Unterschied genau in Ersatz gegen Methodenaustausch.
      Der Mod stammt von Balthazar und hat vermutlich funktioniert.
      **TEILANTWORT 2026-08-16:** `AcidPools` funktioniert im Spiel. Damit ist belegt,
      dass ein **Klassenersatz** (`Unit = Class(UnitOld) { ... }`) auf `/lua/sim/Unit.lua`
      sehr wohl greift - auch fuer Einheiten, die ueber `defaultunits.lua` erben.
      Offen bleibt, warum der **Methodenaustausch** (`Unit.PlayAnimationThread = ...`) im
      PlayTest-Versuch nie aufgerufen wurde. Praktische Regel bis zur Klaerung:
      **auf `Unit.lua` die Klasse ersetzen, nicht einzelne Methoden ueberschreiben.**
      **Aus dem Code 2027-01-01 - die Vermutung stimmt, erklaert den Fehlschlag aber nicht.**
      `Class()` kopiert wirklich: `LOUD\gamedata.entpackt\lua\lua\system\class.lua` Kopfkommentar ("key = value entries for all class
      members, including inherited ones") und `InsertIndexFields` (Z. 115-160) schreiben jedes geerbte Feld in
      die neue Klasse. Eine spaetere Aenderung an `Unit` erreicht fertige Unterklassen also nicht.
      **Aber:** Ein Hook wird an `Unit.lua` angehaengt und laeuft, bevor ein anderes Modul die Datei per
      `import` bekommt. `LOUD\gamedata.entpackt\lua\lua\defaultunits.lua` holt `Unit` erst danach (Z. 23 `UnitOnKilled = Unit.OnKilled`)
      und baut seine Klassen daraus. Ein Methodentausch im Hook muss deshalb ueberall ankommen.
      Der Aufruf selbst ist dynamisch: `Unit.OnKilled` Z. 1779-1780 `self:ForkThread(self.PlayAnimationThread, ...)`,
      aber nur wenn `self.PlayDeathAnimation` gesetzt ist. Das geschieht nur bei `bp.Display.AnimationDeath[1]`
      (`LOUD\gamedata.entpackt\lua\lua\sim\Unit.lua` Z. 387). Wahrscheinlichere Erklaerung fuer 2026-08-15: Die beiden Gebaeude hatten kein
      solches Feld `[1]`, oder die Umhuellung hing an der falschen Stelle. **Ungeprueft**, die Testdatei ist leer.
      Die Regel oben bleibt als Vorsicht, ist aber nicht mehr begruendet, solange der Tausch im Hook von
      `Unit.lua` selbst passiert. Gegenprobe: Methodentausch im Hook mit `LOG` und eine Einheit mit
      `AnimationDeath[1]` toeten.
- [ ] **Wer gewinnt bei mehrfach belegten IDs?** Beispiel `UEL0001` - `units`,
      `commanders` und `test21000` beanspruchen dieselbe ID.
      **Code gelesen 2026-08-06** (`02_MODSYSTEM.md` Abschnitt 5): `before`/`after`
      steuern die Reihenfolge, die uid-Sortierung ist nur Rueckfall und erzwingt nichts.
      Beide Mods setzen weder `before` noch `after`, also greift die uid-Sortierung -
      **im Spiel aber nicht nachgeprueft**.
- [ ] **Wirkt `before`/`after` tatsaechlich wie gelesen?** Nur aus dem Code abgeleitet.
      Test: zwei kleine Mods, die dasselbe Blueprint-Feld unterschiedlich setzen, mit und
      ohne `after` starten und das Ergebnis im Spiel vergleichen.
- [ ] **Ist die Nicht-Transitivitaet von `before`/`after` praktisch relevant?**
      `ModComp` ist ein Paarvergleich, keine topologische Sortierung. Bei drei Mods in
      einer Kette ist die Reihenfolge nicht garantiert - ungetestet.
- [x] **`/schook` vs. mod-eigenes `hook\`.** Praktischer Unterschied und Reihenfolge
      der Ausführung. → `02_MODSYSTEM.md` §3.3. **2027-01-01: praktisch bedeutungslos.** Im LOUD-Git-Stand liegt
      unter `/schook` nichts (Dateisuche ueber den ganzen Baum). `lua\SimSync.lua` Z. 104-105 sagt, die
      schook-Fassung sei aufgeloest worden. Die Reihenfolge von `/schook` und Mod-Hooks legt die Engine fest; im
      Lua-Code steht dazu nichts (`lua\mods.lua` Z. 160-165 beschreibt nur Mod-Hooks). Regel bleibt: `hook\`.
- [x] **`CustomUnits\LOUD_Buildings.lua`** - Mechanismus nie gelesen. **Gelesen 2026-12-24:**
      `loudutilities.lua` Z. 2795-2830 sammelt pro KI-Armee die `UnitList`-Eintraege ihrer Fraktion nach
      `ScenarioInfo.CustomUnits[<Platz>][<Fraktion>]`. Beim Bauen waehlt `GetTemplateReplacement`
      (`lua\AI\altaiutilities.lua` Z. 226-243): Zufallszahl 1-100, jeder Eintrag mit Chance >= Zahl ist moeglich,
      einer davon zufaellig. Das gilt nur fuer Neubau, Aufstiege laufen ueber `UpgradesTo`. **Teilbefund
      2026-10-14:** `LOUD\gamedata.entpackt\lua\lua\loudutilities.lua` Z. 2670-2709 liest
      `lua\CustomUnits\*.lua` aus jedem **aktiven** Mod nach `ScenarioInfo.CustomUnits`;
      verwendet in `sim\Builder.lua` Z. 391-419 und `sim\FactoryBuilderManager.lua` Z. 657.
- [ ] **Merge-Verhalten bei `Weapon`-Listen** praktisch gegenprüfen (Theorie steht in
      `03_BLUEPRINTS.md` §4, aus `table.merged` abgeleitet).

---

## Log - Befundregister (`15_LOG.md` Abschnitt 5)

Warnungen und Fehler aus dem `LOUD.log`, Schritt für Schritt im Code zurückverfolgt.

- [ ] **R-01** `failed DecideWhatToBuild - "T3TeleportJammer"` (15.041×) → 🟡 **teilweise:**
      `beb4209` existiert in
      `C:\Program Files (x86)\Steam\steamapps\common\Supreme Commander Forged Alliance\LOUD\gamedata.entpackt\blackops\mods\BlackOpsUnleashed\units\BEB4209\`,
      der Mod ist aber in der Regel **nicht aktiv** → Blueprint nicht geladen.
      Noch zu bestätigen: Mod-Liste im Referenzlauf; knüpft `BuildingTemplates.lua` den
      Eintrag an eine Bedingung?
- [x] **R-02** `Template "T2Bomber" for "Aeon" is empty` → in `PlatoonTemplates\` und
      `GlobalPlatoonTemplate.lua` suchen. **2027-01-01:** LOUD laesst die Aeon-Liste bewusst leer,
      die Warnung ist harmlos (`15_LOG.md` R-02).
- [ ] **R-03** `Error in file /lua/RuleInit.lua : Unknown exception` → `RuleInit.lua` lesen
- [x] **R-04** Lobby `Attempt to set attribute 'BadMap' on nil` → Traceback-Zeilen in
      `ui\lobby\lobby.lua` nachschlagen. **2027-01-01, LOUD-Fehler, nicht unserer:** Die Host-Seite setzt
      `gameInfo.PlayerOptions[FindSlotForID(data.SenderID)].BadMap` (`LOUD\gamedata.entpackt\lua\lua\ui\lobby\lobby.lua` Z. 4869-4872 im
      Git-Stand) ohne zu pruefen, ob der Absender einen Spielerplatz hat. Meldet ein **Beobachter**, dass ihm die
      Karte fehlt, ist der Eintrag `nil`. Die lokale Seite behandelt Beobachter getrennt (Z. 2548-2559).
      Das `concatenate field '?'` passt zu Z. 2357 (`gameInfo.PlayerOptions[1].LEM[1]`). Nur Lobby, harmlos.
      Zeilen aus dem Git-Stand, der Traceback stammt aus einer aelteren Fassung.
- [ ] **R-05** `<Spieler> is trying to cheat!` - **sehr wahrscheinlich LOUD selbst:** drei
      `ConExecute('path_...')` in `gamemain.lua` Z. 161-163, Anzahl und Zeitpunkt passen
      (Nachtrag 2026-10-14 in `15_LOG.md`). Nicht PlayTest. Gegenprobe: eine Partie ohne
      PlayTest. Harmlos.
- [ ] **R-06** `GetResource: Invalid name ""` → `GetResource` im Referenzcode suchen.
      **2027-01-01:** In Lua gibt es keine solche Funktion, die Meldung kommt aus der Engine. Bei naechster
      Gelegenheit im Log die Zeilen davor ansehen (`15_LOG.md` R-06).

---

## Einheitenliste (`17_UNITLISTE.md`, `units\`)

**Erledigt.** Alle 1311 Einheiten sind erfasst, benannt und verifiziert.
Restliche Kleinigkeiten:

- [x] **Zweck der `M`-Kennungen** `UAM0004` `UEM0006` `URM0004` `XSM0001` - kein
      `UnitName`, keine bekannte Domaenenkennung. **2027-01-01:** mittlere Mauerstuecke ("Medium Wall Section"), `units\README.md`.
- [ ] **Herkunft der `B`- und `S`-Ergaenzungen im Basispaket** (`BAA0309` u. a.,
      `SEB1401` u. a.). Namen sind bekannt (Illuminate, Apotheosis ...), die Herkunft nicht.
- [ ] **Einteilung "Inhaltspakete vs. Aenderungsmods"** in `units\ueberschreibungen.md`
      ist eine Deutung der Zahlen, keine Aussage der Modautoren.
- [ ] **`XNO...` und `XNY...`** in `nomads-4-loud` - Domaenenkennung ungeklaert.
- [x] **Ohne Namenseintrag:** `SAB1312` `SRB1312` `ZZZ2220` `ZZZ2402` `ZZZ5301`. **2027-01-01:** SAB/SRB1312 mit
      Beschreibung in T4MassExtractors; ZZZ sind unsichtbare BrewLAN-Hilfseinheiten ohne Namen. `units\README.md`.
- [x] Vier Einheiten ohne Namen klaeren: `UAM0004` `UEM0006` `URM0004` `XSM0001`
      (die `M`-Kennungen im Basisspiel) - Mauerstuecke, siehe oben.
- [x] `SAB1312` und `SRB1312` in `UEF_trans_men` ohne Namenseintrag - siehe oben.
- [x] `ZZZ2220` `ZZZ2402` `ZZZ5301` in BrewLAN_LOUD ohne Namen - Hilfseinheiten, siehe oben.
`17_UNITLISTE.md` wird bei Gelegenheit um Namen und belegte Fraktionen ergänzt.
Stand siehe dort in der Kopftabelle.

**Bewährtes Verfahren, in dieser Reihenfolge probieren:**

1. **Lokalisierungsdatei des Mods suchen** — eine Datei, alle Namen. Bei
   `nomads-4-loud` waren es 128 Einträge in
   `…\usermods\nomads-4-loud\loc\US\nomads_strings_core.lua`.
   Auch die Pakete haben welche, z. B.
   `C:\Program Files (x86)\Steam\steamapps\common\Supreme Commander Forged Alliance\LOUD\gamedata.entpackt\loc_US\loc\US\strings_db.lua` (226 KB).
2. **Sonst Blueprint einzeln** — kopieren, dann
   `grep -oE "(UnitName|FactionName)\s*=\s*['\"][^'\"]*['\"]"`.
   Etwa ein Vorgang pro Einheit, also nur für kleine Mods sinnvoll.

- [ ] `usermods\UEF_trans_men` — 97 Blueprints, keine eigene Lokalisierung
      → `units\usermods.md`
- [ ] `TotalMayhem` — 62 Einheiten, Fraktionen aus vier Stichproben belegt, Namen offen
      → `units\pakete.md`
- [ ] `blackops`, `brewlan`, `WyvernBattlePack`, `4DC`, `loud_units`, `civ_units`
      — zuerst nach `loc`-Ordnern in den Paketen sehen → `units\pakete.md`
- [ ] Bei Bedarf `units\pakete.md` aufteilen (`blackops.md`, `brewlan.md` …), wenn sie
      zu groß wird — Index in `units\README.md` mitpflegen

### Basisspiel/Mod-Trennung pruefen (`units\mods.md`)

Die Kategorisierung folgt seit 2026-08-05 dem **Ablageort**, nicht der ID.
Offene Fragen betreffen nur noch die Herkunft einzelner Einträge:

- [ ] Herkunft der `B`-Ergänzungen im Paket `units` klären:
      `BAA0001` `BAA0309` `BRA0309` `BSA0309` — kein Namenseintrag, Zweck unklar
- [ ] Herkunft der `S`-Gebäude klären: `SEB1401` `SRB1401` `SSB1401` — `1401` entspricht
      im Basisspiel dem Aeon-Paragon, also vermutlich Gegenstücke für die anderen
      Fraktionen. `S` ist auch BrewLAN-Präfix, die Dateien liegen aber in `units\units\`.
- [ ] Warum tragen `UAB8765`/`XSB8765` (in `LOUD Unit Additions`) Basisspiel-Präfixe?

---

## Git (`13_GIT.md`)

**Entschieden:** Das Repo umfasst die Mods unter unserer Kontrolle — vollständig inkl.
Assets — **und die Dokumentation** (`usermods\doc.claude\`). Kein Ausschluss von
Modinhalten, kein LFS. Details in `13_GIT.md` §5.

- [x] `test.txt` entfernen (erledigt vom Nutzer, Commit 115b86a "deleted redme.md and test.txt") — erzeugt bei **jedem Spielstart zwei Warnungen** im `LOUD.log`
      (`Search path element ... is not a valid .zip file`), siehe `15_LOG.md` §4.2
- [x] ~~`README.md` im Repo füllen~~ - vom Nutzer entfernt (Commit 115b86a), damit auch die zwei Warnungen weg. Bleibt so. — derzeit nur `"#Supcom-mods"`, sollte auf `doc.claude\`
      verweisen. Erzeugt ebenfalls zwei Warnungen pro Start; als Repo-README aber
      an dieser Stelle sinnvoll — funktional folgenlos.

---

## Neuschnitt (`12_NEUSCHNITT.md`)

- [ ] **Warten auf den inhaltlichen Zuschnitt.** Der Nutzer legt fest, was entstehen soll.
      Danach `12_NEUSCHNITT.md` §3 ausfüllen und mit dem ersten neuen Mod nach dem
      Verfahren aus §5 beginnen.
- [ ] Nichts auf Verdacht nachbauen — der Bestand ist Vergleichsstand, keine Vorlage.

---

## Nach jedem LOUD-Update - Checkliste

`LOUD\gamedata\`, `LOUD\bin\`, `LOUD\doc\`, `LOUD\maps\`, `LOUD\sounds\` werden vom
LOUD-Team gepflegt und beim Update ersetzt. `usermods\` bleibt erhalten.

- [ ] **`gamedata.entpackt\` neu erzeugen** - sonst arbeiten wir gegen veralteten
      Referenzcode. Pruefverfahren: `01_ARCHITEKTUR.md` Abschnitt 2.
- [ ] **`tools\Get-Units.ps1` neu laufen lassen** - erzeugt `units\_generiert\` neu.
- [ ] **Claude den Abgleich machen lassen:** alte gegen neue `units.csv` diffen,
      geaenderte und neue Einheiten benennen, betroffene Paketdateien nachziehen.
- [ ] **`tools\Compare-Units.ps1` bauen** - vergleicht zwei `units.csv` und gibt
      Hinzugefuegtes, Entferntes und Geaendertes aus. Damit wird der Abgleich nach einem
      Update eine Minute statt einer Sitzung. Voraussetzung: die alte CSV vor dem
      Neulauf sichern.
- [ ] **`nomads-4-loud\CopyLoudDataPath.bat` ausfuehren**, falls Nomads gespielt werden
      soll. Ohne das fehlen die Nomads-Einheiten kommentarlos - `11_DATAPATH.md`
      Abschnitt 4.
- [ ] **Referenzkopien in `doc.claude\referenz\` erneuern.**
- [ ] **Eigene Hooks gegen die neuen Originale pruefen** - hat sich eine gehookte
      Funktion geaendert? Bei `shadow`-Dateien zwingend.
- [ ] Datum des Updates in `CHANGELOG.md` vermerken.

---

## Ideen (unsortiert)

<!-- Hier Einfälle sammeln, bevor sie in „Als Nächstes" wandern. -->

---

## Erledigt

Beim Aufraeumen am 2026-10-14 aus den Themenabschnitten hierher verschoben, nach Herkunft
gruppiert. Darunter die fruehere Erledigt-Liste unveraendert.

### Aus der KI-Erweiterung (`mods\CustomAI.md`)

- [x] **Wie wirkt der Lobby-Key auf das Verhalten?** Geklaert 2026-08-06: **gar nicht.**
      `FirstBaseFunction` in `Loud_Main_Standard.lua` (Z. 159-220) entscheidet allein
      nach Kartengroesse, Wasseranteil, Einheitenlimit und Startposition und gibt in
      allen acht Rueckgabepfaden festverdrahtet `'loud'` zurueck.
- [x] **Kann ein Mod eigene AIBaseTemplates laden?** Geklaert 2026-08-06: nicht
      automatisch (`simInit.lua` hat keinen Mod-Zweig), aber ueber expliziten Import mit
      vollem `/mods/...`-Pfad aus einem Hook. Weg A (`shadow` + `DiskFindFiles`) ist
      **nicht belegt**; Nomads nutzt ihn nicht, sondern importiert explizit.
- [x] **Greift ein Hook auf `simInit.lua`?** Abgeleitet, nicht getestet. Falls nicht:
      Hook auf eine spaeter ladende Datei, etwa `/lua/aibrain.lua`.
      **Aufgeraeumt 2026-10-14:** erledigt durch Testlauf 2 - der Hook auf `simInit.lua` greift (Eintrag unten).
- [x] **Registrierung testen:** `key` in `lua\AI\CustomAIs_v2\` eintragen und pruefen,
      ob die KI in der Lobby erscheint. Erwartete Logzeile:
      `*AI DEBUG Processing AI Mod <pfad>`.
      **Aufgeraeumt 2026-10-14:** erledigt - Registrierung ueber den Mod-Zweig funktioniert (Eintrag unten).
- [x] **Registrierung ueber den Mod-Zweig** funktioniert - `Processing AI Mod
      "/mods/customai"`, Key in der Lobby waehlbar.
- [x] **Hook auf `simInit.lua` greift** - und laeuft vor dem Hook auf `aibrain.lua`.
- [x] **Eigenes BaseBuilderTemplate laesst sich per Import registrieren.**
- [x] **Wie uebergibt LOUD an eine eigene KI?** Ueber den **Nickname**, nicht den Key.
      `aibrain.lua` `OnCreateAI` (~Z. 950): sobald ein aktiver Mod einen
      `CustomAIs_v2`-Ordner hat, startet LOUD `ExecutePlan` nur noch fuer KIs, deren
      Nickname `AI: LOUD` enthaelt. Sonst tritt LOUD zurueck.

### Aus dem Templatevergleich (2026-08-08)

- [x] **Testlauf 5:** erledigt 2026-08-08. Vier KIs, jede gewinnt ihre eigene Basiswahl -
      `Source` ist umschaltbar, die bewusste Fehlpaarung traegt.
- [x] **Zwei und mehr KIs / `BaseBuilderTemplates = nil`:** **kein Fehler aufgetreten.**
      Vier KIs liefen nacheinander durch `GetBestBasePlan`, alle erfolgreich, kein
      `access to nonexistent global variable`. Entweder weicht die installierte Fassung
      von `aiaddbuildertable.lua` ab, oder es gibt doch einen Reload.
      **Offen bleibt der Fall Aussenposten** - in Lauf 5 entstand keiner
      (kein `Creating new base`).

### Aus den NoRush-KIs (2026-08-08)

- [x] **Testlauf 6 / Registrierung und Sperren** - erledigt in Lauf 5:
      `95 Sperren gesetzt`, kein `Builder "..." nicht gefunden`, kein
      `BuilderGroup "..." nicht gefunden`.
- [x] **Kommt `NoRushOption` wirklich im Sim an?** **Ja.**
      `CUSTOMAI NoRush: Lobbyoption NoRushOption = 20 -> 1200 Sekunden`.
- [x] **Ist `aiBrain.CustomAIKey` beim ersten Aufruf der `PriorityFunction` gesetzt?**
      **Ja** - `NoRushDauer()` wird nur innerhalb des Sperrzweigs aufgerufen, die Zeile
      koennte sonst nicht erscheinen.
- [x] **ENTSCHEIDUNG: Fabrikbau in Phase 1 sperren?** **Ja, erledigt 2026-08-08.**
      Acht Fabrikbauer (4x MAIN, 3x Expansion, 1x Naval) sind bis Phase 3 gesperrt und
      danach dauerhaft auf Prioritaet 745 gedeckelt. Neuer Mechanismus `Prioritaet` in
      `NoRush.lua`. Ausgenommen: `ACU Tasks - Start Game` (erste Fabrik), die beiden
      Rebuild-Bauer, `Quantum Gate`.

### Aus der Baureihenfolge (2026-08-08)

- [x] **`aiBrain:GetCurrentUnits(categories.X)` in einer `PriorityFunction`** -
      Testlauf 6 lief ohne Absturz. **Noch nicht belegt ist, ob die Funktion wirklich
      aufgerufen wurde** - die Fabrikbauer waren wegen der Phasengrenze (7:00) ohnehin
      gesperrt und die Bedingung wird erst danach geprueft.
- [x] **ENTSCHEIDUNG: `Land Factory Rebuild` und `Air Factory Rebuild` mitsperren?**
      **Ja, erledigt 2026-08-08.** Zusammen mit `Land Factory Rebuild - Expansion` und
      `Naval Factory Rebuild`, in einer eigenen Phase **ohne** Prioritaetsdeckel - der
      Notfallwert 990 soll nach der Freigabe gelten.
- [x] **`BuilderConditions` und `InstanceCount` je KI aendern?** **Gebaut 2026-08-08** -
      Mechanismus `definition.Kopien` in `NoRush.lua`. Erste Anwendungen:
      `Assist Mass - NoRush` (ohne Lagerbedingung) und
      `Mass Storage 600 - NoRush` (4 statt 2 Instanzen).

### Aus Testlauf 8 (2026-08-08)

- [x] **Speicher kamen nach dem vierten T2-Extraktor nicht.** Ursache gefunden und
      behoben: der `false`-Zweig in der Umhuellung liess gesperrte Builder auf 10
      stehen, wenn sie keine eigene `PriorityFunction` hatten. Details im CHANGELOG,
      Nachtrag 18.

### Aus der Eroeffnung (2026-08-08, Testlauf 7)

- [x] **Sind 12 T1-Kraftwerke der richtige Deckel?** Ersetzt durch eine mitwachsende
      Grenze: Grundstock 6 plus 4 je Extraktor ab Stufe 2
      (`T1KraftwerkeNachBedarf`, 2026-08-08).

### Aus der Lobby-Vorbelegung (2026-08-08) - VERWORFEN

**Aufgegeben und zurueckgebaut.** Fraktion und Farbe werden von Hand gesetzt.

Befund aus Testlauf 7: der Hook auf `/lua/ui/lobby/lobby.lua` wurde **nie geladen** -
keine `CUSTOMAI Lobby:`-Zeile, kein `Hooked /lua/ui/lobby/lobby.lua`. Alle Hooks, die
greifen, greifen erst beim Laden der Partie:

```
 49  DISK: AddSearchPath: ...\usermods\customai, mounted as '/mods/customai/'
558  Hooked /lua/system/Blueprints.lua      (Sitzungsstart)
665  Hooked /lua/simInit.lua      mit /mods/customai/hook/lua/simInit.lua
721  Hooked /lua/aibrain.lua      mit /mods/customai/hook/lua/aibrain.lua
818  Hooked /lua/defaultunits.lua mit /mods/customai/hook/lua/defaultunits.lua
```

Der Mod ist ab Z. 49 gemountet, aber **Hooks werden erst beim Sitzungsstart angewandt** -
die Lobby laeuft davor. Auch die UI-Hooks anderer Mods erscheinen erst ab Z. 609, und
das sind In-Game-UI-Dateien.

**Einschaetzung des Nutzers:** geht vermutlich nur ueber einen Shadow-Mod, wie es die
Nomads-Fraktion macht. Nicht weiterverfolgt, weil unwichtig.

Die Hookdatei liegt zum Nachschlagen unter
`doc.claude\_Altlasten\CustomAI\lobby.lua.ausrangiert` (bis 2026-10-14 unter `_ausrangiert\`). Die Analyse darin bleibt gueltig:
`HostTryAddPlayer` ignoriert `requestedFaction`, `gameInfo` ist dateilokal, `SetPlayerOption`
waere der richtige Weg gewesen.

### Aus der Ableitung von `UEF_trans_men` (2026-08-15)

- [x] **Alle 25 Blueprints gegen ihre LOUD-Originale gediffed.** 15 von 25 sind
      unveraenderte Kopien. Ergebnis in `18_ABLEITUNG.md` Abschnitt 2.
- [x] **`mount_mods`, `hook`, `shadow`, `Merge` am Code nachgeprueft** - `18_ABLEITUNG.md`
      Abschnitt 3. Korrektur einer frueheren Fehlannahme: ein `lua\sim\...` im Mod ist
      legitim, entscheidend ist der Inhalt der Datei, nicht der Ort.
- [x] **`SquareShields` vollstaendig geprueft** - `mods\SquareShields.md`.
      Befund: Vollkopie aus `LOUD Unit Additions` ohne jede Aenderung, Aufstiegsstufe
      `...02` fehlt.
- [x] **ENTSCHEIDUNG getroffen (2026-08-15):** Der Mod ist ein **Extrakt** aus
      `LOUD Unit Additions` - nur die vier Schilde der Stufe 01, **ohne** Aufstieg,
      `conflicts` gegen `LOUD Unit Additions`, `LOUD Integrated Storage` wird ignoriert.
      Damit ist die Vollkopie der richtige Mechanismus. Umgesetzt, siehe CHANGELOG.
- [x] **`ImprovedHydrocarbonPowerPlants` vollstaendig geprueft** (2026-08-15) -
      `mods\ImprovedHydrocarbonPowerPlants.md`. Alle acht Scripts und sechs von acht
      Blueprints byte-identisch mit `BlackOpsUnleashed`; uid auf GUID, `conflicts`
      gesetzt. Wichtigster Befund: LOUDs Basiseinheiten `UEB1102` / `UAB1102` / `URB1102`
      / `XSB1102` verweisen selbst auf `beb1202` & Co - ohne diesen Mod zeigt der
      Aufstieg ins Leere.
- [x] **ENTSCHEIDUNG getroffen (2026-08-15): die Aeon-Abweichung.** Alle vier Fraktionen
      gleich, Wahl zentral. Umgesetzt ueber `config.lua` plus Hook auf `ModBlueprints`;
      `BAB1202`/`BAB1302` zurueck auf den BlackOps-Wert, `RegenRate = 10` entfernt.
      Alle acht Blueprints sind jetzt byte-identisch mit `BlackOpsUnleashed`.
- [x] **MULTIPLAYER: wird die Mod-Konfiguration uebertragen?** `mods.lua` Z. 266 liest
      sie aus `Prefs.GetFromCurrentProfile("modConfig")`, also **lokal**. Ob die Lobby
      den gewaehlten Wert an alle Spieler weitergibt, ist **nicht geprueft**. Falls
      nicht, laufen bei unterschiedlichen Einstellungen die Blueprints auseinander -
      Desync. **Vor dem Gruppeneinsatz klaeren.** Betrifft jeden kuenftigen Mod mit
      `config.lua`.
      **Aufgeraeumt 2026-10-14:** ersetzt durch den Eintrag "Multiplayer: wird die `config.lua`-Einstellung uebertragen?" (geklaert 2026-08-16, unten).
- [x] **`t4add` und `dynamic_gameplay` einzeln durchgehen** - je ein Dokument unter
      `mods\` nach dem Muster von `SquareShields.md`. Beide haben noch keine GUID und
      kein `conflicts`. **Stand 2026-10-14:** beide erledigt (`mods\T4UnitAdditions.md`); fuer
      `t4add` steht der Testlauf aus.
      **Aufgeraeumt 2026-10-14:** beide erledigt - DynamicGameplay 2026-08-15, t4add/T4UnitAdditions 2026-10-14.
- [x] **Ordnernamen von `t4add` und `dynamic_gameplay` pruefen.** `dynamic_gameplay` ->
      `DynamicGameplay` (2026-08-15); `t4add` -> `T4UnitAdditions` (2026-10-14).
- [x] **Stammen die Wertaenderungen an `UAL0402`, `UEL0402`, `WEL0401` vom Kollegen oder
      aus `UEF_trans_men`?** Geklaert 2026-10-14: alle aus `UEF_trans_men`, t4add
      aendert nur Pfade. `mods\T4UnitAdditions.md` Abschnitt 3-4.
- [x] **`.sca`-Pfade: wie loest die Engine sie auf?** Geklaert 2026-08-15 durch drei
      Testlaeufe mit `PlayTest`. **Strikt und absolut** - kein Rueckfall auf das
      Blueprint-Verzeichnis, keine Dateinamensuche, keine Suche innerhalb von `/units/`.
      Fehlschlaege bleiben stumm, kein Logeintrag. Regel in `07_KONVENTIONEN.md`
      Abschnitt 4, Auswertung im CHANGELOG (7).
- [x] **Multiplayer: wird die `config.lua`-Einstellung uebertragen?** Geklaert 2026-08-16 -
      `ImprovedHydrocarbonPowerPlants` lief im Mehrspielerspiel ohne Auffaelligkeiten.
      Kein Desync.
      **Einschraenkung:** belegt ist damit, dass der Mod im MP laeuft. Ob die Uebertragung
      auch bei **abweichender** Einstellung je Spieler traegt, ist nur dann mitgeprueft,
      wenn nicht alle auf der Vorgabe standen.

### Aus dem Durchgang AcidPools und test21000 (2026-08-16)

- [x] **`AcidPools`: `icon` zeigte ins Leere** (`/mods/BrewLAN_Gameplay/AcidPools/...`) -
      korrigiert auf `/mods/acidpools/acidpools.png`.
- [x] **`AcidPools`: Endlosschleife** `while self do` - jede jemals gebaute Landeinheit
      hinterliess einen Thread. Korrigiert auf `while not self.Dead do`.
- [x] **`AcidPools`: Schadensformel ohne Deckel.** Der Schaden waechst mit der
      Verweildauer im Wasser - nach 60 Sekunden 60 Schaden **pro Tick**, also 600 pro
      Sekunde, unbegrenzt steigend. Sieht nach Absicht aus, aber ohne Obergrenze.
      Entscheiden, ob ein Deckel hinein soll.
      **Aufgeraeumt 2026-10-14:** **Entscheidung Paul: die Schadensformel ist gut so, kein Deckel.**
- [x] **`test21000` ausgemustert** nach `_Altlasten\test21000\`. Vollstaendig durch
      `PlayTest` ersetzt. `BuildableCategory`-Semantik gesichert in `03_BLUEPRINTS.md`
      Abschnitt 2a.
- [x] **`t4add\units\SSL0403`: drei kaputte Pfade korrigieren.** Erledigt 2026-10-14:
      jetzt `/mods/t4unitadditions/units/SSL0403/...` (eigene Kopie). Im Spiel ungeprueft, siehe
      Testlauf `t4add`.
- [x] **`PlayTest` aufraeumen.** Beide Hooks sind stillgelegt, enthalten aber noch die
      Befunde als Kommentar. Loeschen, sobald sie in `07_KONVENTIONEN.md` und `TODO.md`
      vollstaendig aufgegangen sind.
      **Erledigt 2026-10-14 (Paul):** der verbliebene `hook\lua\sim\Unit.lua` nach
      `_Altlasten\PlayTest\` verschoben; Befund in `mods\PlayTest.md` Abschnitt 4.

### Aus dem Durchgang DynamicGameplay (2026-08-15)

- [x] **Dreifachvergleich Original -> `UEF_trans_men` -> Extrakt** fuer alle vier
      Blueprints und alle vier Scripts. Ergebnis: **der Extrakt aendert kein
      Spielverhalten**, nur Pfade und Importe. Alle inhaltlichen Abweichungen stammen aus
      `UEF_trans_men`.
- [x] **Ballast nach `_Altlasten` verschoben:** `lua\legacy\VersionCheck.lua`,
      `lua\sim\AdjacencyBuffs.lua`, `lua\sim\Buff.lua`,
      `units\BSB2402\BSB2402_Script.lua.original`. `unitdescription.lua` von zehn auf
      drei Eintraege gekuerzt.
- [x] **`DarknessEffect` existiert nicht** - `SRB4402_script.lua` Z. 76 ruft
      `Buff.ApplyBuff(v, 'DarknessEffect')` auf. In BrewLAN gesucht und in keiner der
      plausiblen Dateien gefunden; der Aufruf laeuft also schon im Original ins Leere.
      Der einzige Darkness-Bezug in BrewLAN ist die **Kategorie** `DARKNESSIMMUNE`
      (`BrewLAN_LOUD\hook\lua\system\Blueprints.lua` Z. 239).
      **Entscheidung 2026-08-15: nicht geaendert**, Zeile bleibt wie im Original.
      Offen bleibt: (1) was `ApplyBuff` mit unbekanntem Namen tut - `Buffs[buffName]`
      waere `nil`, das kann still nichts tun oder einen Sim-Fehler ausloesen; im
      Testlauf mit gebautem Darkness am Log ablesbar. (2) Ein vollstaendiger
      Negativbeweis braucht ein Suchskript in `doc.claude\tools\` - bisher wurden nur
      die plausiblen Kandidaten gelesen (`CLAUDE.md` Abschnitt 4).
      **Aufgeraeumt 2026-10-14:** ersetzt durch die Richtigstellung vom 2026-08-16 - der Buff ist LOUD-eigen (naechster Eintrag).
- [x] **`DarknessEffect` existiert nicht** - **RICHTIGSTELLUNG 2026-08-16:** der Buff ist
      sehr wohl definiert, und zwar **LOUD-eigen** in
      `gamedata\lua\lua\sim\buffdefinitions.lua` Z. 217. Der frühere Befund war falsch -
      es wurde nur nach BrewLANs Namen `DarknessOmniNerf` gesucht, nie nach
      `DarknessEffect`. Der Darkness funktioniert.
- [x] **Warum schaltet sich das Panopticon ab?** Geklaert 2026-08-16 durch vier
      Testlaeufe: LOUDs `IntelWatchThread` vergleicht den gespeicherten Energievorrat
      gegen den Sekundenverbrauch und ignoriert das Einkommen. Siehe
      `mods\BasegameBugfixes.md` **B-03**. Nicht behoben, Behelf: genug Energiespeicher.
- [x] **Beschreibungstexte nach `t4add` uebernehmen** - erledigt 2026-10-14, aber
      **nicht** aus dieser Datei: nur drei der sieben betrafen t4add-Einheiten, und Paul
      hat die sachlichen Texte der Quellpakete gewaehlt. `mods\T4UnitAdditions.md` Abschnitt 11.2.
      `ual0310`, `srl0319`, `urs0304`, `sel0324` liegen nicht in t4add.
- [x] **Vier Verhaltensabweichungen aus `UEF_trans_men` - Entscheidung offen:**
      `SEB3404` Radar- statt Omni-Radius und Mauern/Minen nicht mehr ausgenommen
      (`SEB3404_Script.lua` Z. 72); `SRB4402` ohne `sab2306` in der Ausnahmeliste, also
      Darkness trifft Aeons Aria mit (Z. 74); `SRB4402` toter `BrewLANPath`-Aufruf (Z. 5).
      Jeweils zurueck aufs Original oder behalten?
      **Entschieden 2026-10-14 (Paul): bleibt alles wie von Colin.** Der tote
      `BrewLANPath`-Aufruf war schon am 2026-08-15 entfernt (`mods\DynamicGameplay.md` 5.5).

### Aus `T4UnitAdditions`, vormals `t4add` (2026-10-14)

- [x] **Acht Entscheidungen** - alle nach Vorschlag, umgesetzt 2026-10-14.
- [x] **`UEL0402`: Repair ohne `BuildRate`** - **im Spiel bestaetigt 2026-10-14 (Paul):**
      repariert nichts, kostet aber Energie. **Entscheidung Paul:** `BuildRate = 60` (wie
      UEF-SCU `UEL0301`), `MaxBuildDistance = 15` - ergaenzt 2026-10-14. **Reparieren
      funktioniert** (Paul, 2026-10-14).
- [x] **Fatboy unsichtbar (B-04, `mods\BasegameBugfixes.md`)** - Ursache per Diagnose
      belegt: Bauzeit unter ~6 Ticks, nicht die Acclamator. Fix in
      `T4UnitAdditions\hook\lua\terranunits.lua`, Diagnose wieder entfernt (2026-10-14).
      Fix im Spiel bestaetigt (Paul) und nach `BasegameBugfixes\hook\lua\terranunits.lua`
      verschoben (2026-10-14).
- [x] **T4-Transportregel pruefen** - funktioniert (Paul, 2026-10-14).
- [x] **`UAL0402` Energie 395000 -> 55000** - Absicht oder Tippfehler? Gegenlaeufig zu
      Masse und Bauzeit, die steigen. **Einschaetzung, nicht belegt.** Uebernommen wie
      alle Werte Colins (Entscheidung 2026-10-14); bei Balanceproblemen hier zuerst.
      **Entschieden 2026-10-14 (Paul): bleibt so.**
- [x] **`UEL0401` als Merge: Ablageort** - am Code geklaert: `units\` genuegt
      (`Blueprints.lua` Z. 1219/1289). Wirkung im Spiel steht mit dem Testlauf aus.

### Ungeprueftes und Modsystem

- [x] R-02 bis R-06 in `15_LOG.md` - offene Befunde, naechster Schritt jeweils notiert.
      **Aufgeraeumt 2026-10-14:** doppelt - die Befunde stehen im Abschnitt Log.
- [x] **`/schook` gegen mod-eigenes `hook\`** - Reihenfolge der Ausfuehrung.
      **Aufgeraeumt 2026-10-14:** doppelt - steht unter Modsystem und Engine.
- [x] **`ModBlueprints`-Hookpfad.** ~~`hook\lua\system\` vs. `hook\system\`~~
      → **GEKLÄRT 05.08.2026 aus dem `LOUD.log`:** `hook\lua\system\Blueprints.lua`.
      Beleg: LOUD-eigener Mod `Enhanced Resources`. Nachgetragen in `03_BLUEPRINTS.md` §5,
      `10_VORLAGEN.md` §3, `15_LOG.md` §4.1.
      **Aufgeraeumt 2026-10-14:** geklaert 2026-08-05, siehe Text.
- [x] **`mountpoints` / `hooks` in `mod_info.lua`.** ~~Undokumentierte LOUD-Erweiterung~~
      → **ERLEDIGT 2026-08-05:** Felder sind wirkungslos, werden von nichts ausgewertet.
      Dokumentiert in `11_DATAPATH.md` §2 und `08_BESTANDSAUFNAHME.md`.
      **Aufgeraeumt 2026-10-14:** erledigt 2026-08-05, siehe Text.
- [x] **LOUD `CustomUnits\LOUD_Buildings.lua`.** Mechanismus zum Registrieren neuer
      Bauoptionen bisher nur dem Namen nach bekannt — Datei lesen und dokumentieren.
      → neuer Abschnitt in `03_BLUEPRINTS.md` §6.
      **Aufgeraeumt 2026-10-14:** doppelt - steht mit Teilbefund vom 2026-10-14 unter Modsystem und Engine.

### Verifikation der Doku selbst

- [x] **Sechs Paketdateien gegengeprueft** (2026-08-06). Ergebnis: vier Fehler gefunden
      und behoben - zwei Kopfzahlen in `blackops.md`, zwei Fraktionszahlen und 62 nicht
      auffindbare IDs in `civ_units.md`. Verfahren jetzt in `units\README.md`,
      Abschnitt "Zaehlung pruefen".
- [x] **Zwischenueberschriften nachgerechnet** - alle acht Paketdateien ohne Abweichung.
- [x] **Veraltete Zahlen in aelteren Dateien geprueft** (2026-08-06). Befund: `08_BESTANDSAUFNAHME.md`,
      `12_NEUSCHNITT.md` und `16_UNITS.md` enthielten **keine** veralteten Gesamtzahlen -
      der TODO-Eintrag war selbst eine ungepruefte Vermutung. Gefunden wurde anderes:
      die uid-Aussage in `08_BESTANDSAUFNAHME.md` (zweimal) und der falsche Ausgabepfad
      in `16_UNITS.md`. Beides behoben.
- [x] **Tote Links geprueft** - keine gefunden. Der Verweis auf `units.md` in
      `16_UNITS.md` meint die **Skriptausgabe**, nicht die frueher so benannte
      Paketdatei; zur Klarstellung ergaenzt.

### Als Naechstes (Stand 2026-08-05)

- [x] **`Get-Units.ps1` ausführen** (durch den Nutzer) → erzeugt die vollständige
      Einheitenliste in `doc.claude\units\`. Aufruf und Details: `16_UNITS.md`.
      **Aufgeraeumt 2026-10-14:** erledigt - `Get-Units.ps1` ist am 2026-08-06 gelaufen (Chronik unten).

### Bestand - Befunde fuer den Neubau (Lehren, keine Aufgaben)

Alles in `usermods\` gehört uns, wird aber nicht mehr repariert. Diese Punkte sind Lehren
für die neuen Mods (`12_NEUSCHNITT.md` §2), keine Aufgaben.

- [x] `commanders` und `test21000` ersetzen beide `UEL0001` vollständig → Konflikt,
      im Neuschnitt aufzulösen.
- [x] `test21000`: 8 geänderte Felder, ausgeliefert als 1283-Zeilen-Blueprint + 16
      Asset-Kopien → Musterfall für Merge (`12_NEUSCHNITT.md` §2).
- [x] `EscalatingBuildCosts`: O(n) pro Bauauftrag → im Neuschnitt Zähler cachen.
- [x] Falsche Icon-Pfade in `AcidPools` und `commanders`.
- [x] 5 von 7 uids ohne GUID-Charakter; steuern nebenbei die Ladereihenfolge.
- [x] Kein Mod nutzt `requires`/`conflicts`/`before`/`after`.
- [x] Tote Felder `mountpoints`/`hooks` in `nomads-4-loud` und `commanders`.

### Befundregister

- [x] **R-07** Lose Dateien in `usermods\` erzeugen Warnungen → geklärt (`mount_mods`).
- [x] **R-08** `Hooked …` belegt den `ModBlueprints`-Pfad → geklärt.

### Einheitenliste

- [x] **Uebrige Pakete gegen das Dateisystem abgleichen** - **erledigt 2026-08-05.**
      Alle 19 Ablageorte geprueft: 432 + 525 + 218 = 1175.
- [x] **`pakete.md` und `usermods.md` auf das neue Format bringen** - erledigt.

### Zu entscheiden

_Nichts offen._ Ablageformat: **Markdown bleibt** (entschieden 2026-08-05).
Begründung und Konsequenzen in `units\README.md`.

### Chronik bis 2026-08-06

- [x] **2026-08-06** **Einheitendaten abgeschlossen.** Alle 1311 Einheiten in acht
      Paketdateien erfasst, benannt und gegen das Dateisystem verifiziert:
      `basegame.md` (425), `brewlan.md` (209), `loud_misc.md` (136), `civ_units.md` (100),
      `blackops.md` (86), `kleinpakete.md` (75), `totalmayhem.md` (62),
      `usermods.md` (218). `pakete.md` ist Index.
- [x] **2026-08-06** `basegame.md` (425) und `usermods.md` (218) aus der CSV neu erzeugt:
      Namen fast vollstaendig, Spalte "Ersetzt durch" mit Modnamen. Verifiziert gegen
      die CSV, reines ASCII.
- [x] **2026-08-06** `loud_misc` nachgetragen (`units\loud_misc.md`): 136 Einheiten in
      5 LOUD-eigenen Mods, 104 davon Ueberschreibungen. Kollisionen case-insensitiv neu
      gerechnet: **187** statt 163. Basiseinheiten mit Ersatz: **120 von 425**.
      Neue Regeln 9 und 10 in `units\README.md`.
- [x] **2026-08-06** `Get-Units.ps1` gelaufen: 1311 Einheiten mit Namen, Fraktion und
      Techstufe. Ausgabe nach `units\_generiert\` verschoben, Abgleich gegen die
      Handerhebung dokumentiert (`units\_generiert\README.md`).
- [x] **2026-08-05** Alle 19 Ablageorte gegen das Dateisystem geprueft. Bestand:
      432 basegame + 525 mod + 218 usermod = **1175** Blueprint-Ordner, 1075
      verschiedene IDs, **99 mehrfach belegt**. Korrekturen: BlackOpsUnleashed 86 statt
      84, mod-Summe 525 statt 523, Gesamt 1175 statt 1173.
      `units\pakete.md`, `usermods.md`, `ueberschreibungen.md` neu geschrieben.
- [x] **2026-08-05** `units\basegame.md`, `mods.md`, `ueberschreibungen.md` und
      `units\README.md` auf reines ASCII und einspaltige Tabellen umgestellt;
      Ueberschreibungen als eigene Spalte statt Symbol. Formatregeln in
      `units\README.md`.
- [x] **2026-08-05** Kategorisierung auf den **Ablageort** umgestellt:
      `basegame` (`units\units\`, 432) · `mod` (`gamedata.entpackt\<Archiv>\…\units\`, 523) ·
      `usermod` (`usermods\<Mod>\units\`, 218). Die ID-Systematik ist Lesehilfe, kein
      Ordnungsmerkmal.
- [x] **2026-08-05** Ablageformat entschieden: **Markdown**. Fehlerquelle war nicht das
      Format, sondern zweispaltige Tabellen → künftig einspaltig, plus Pflicht zur
      Zählprüfung (`units\README.md`).
- [x] **2026-08-05** `basegame.md` + `mods.md` gegen das Dateisystem verifiziert:
      419 + 13 = 432, kein Eintrag fehlt oder ist erfunden. Frühere Angabe „404" war
      eine Fehlzählung; Gesamtsumme daher 1173 statt 1145.
- [x] **2026-08-05** `units\` in **Basisspiel** (`basegame.md`, 391) und **Mods**
      (`mods.md` als Übersicht, 754) getrennt.
- [x] **2026-08-05** Einheitendaten nach `units\` ausgelagert, `17_UNITLISTE.md` zum
      Index umgebaut. Prinzip „Index oben, Details unten" in `CLAUDE.md` §7 verankert.
- [x] **2026-08-05** Namen des Basispakets ergänzt (385 von 404 aus `strings_db.lua`);
      98 Überschreibungen ermittelt → `units\ueberschreibungen.md`.
- [x] **2026-08-05** `17_UNITLISTE.md` um Namen ergänzt für `nomads-4-loud` (aus der
      Lokalisierung), `NOMADS-try_b4_ur_BI` und `commanders` (aus den Blueprints).
- [x] **2026-08-05** `16_UNITS.md` + `tools\Get-Units.ps1` angelegt (Generator für die
      vollständige Einheitenliste). Ausführung steht aus.
- [x] **2026-08-05** Werkzeugfalle dokumentiert: `search_files` liefert falsche negative
      Ergebnisse über tiefe Verzeichnisbäume (`15_LOG.md` §6). R-01 entsprechend korrigiert.
- [x] **2026-08-05** `15_LOG.md` als **Befundregister** angelegt (statt beschreibender
      Log-Ablage). R-01 vollständig im Code zurückverfolgt.
      Methodenfehler dokumentiert: Ziffern beim Gruppieren nicht wegnormalisieren.
- [x] **2026-08-05** `doc.claude\tools\` angelegt mit Registry-Einträgen für `.scd` als
      gepackten Ordner (An/Aus, HKCU und systemweit). Doku: `14_TOOLS.md`.
      `.sca` bewusst ausgelassen — kein ZIP (Magic `ANIM`, geprüft).
- [x] **2026-08-05** Doku nach `usermods\doc.claude\` umgezogen und alle Referenzen
      angepasst. Damit im Git-Repository und mitversioniert.
      Alter Ordner `LOUD\doc.claude\` gelöscht — geprüft, es gibt nur noch einen Stand.
- [x] **2026-08-05** Zugangsdaten bereinigt: Remote auf SSH umgestellt, Token aus
      `.git\config` und `.git\sourcetreeconfig.json` entfernt. Keine Zugangsdaten mehr
      unterhalb von `usermods\`.
- [x] **2026-08-05** Geltungsbereich des Repositorys festgelegt: nur die Mods unter
      unserer Kontrolle, diese vollständig inkl. Assets.
- [x] **2026-08-05** Git-Anbindung erfasst: `usermods\` ist Arbeitsverzeichnis von
      `Woonerf-1/Supcom-mods` (Branch `main`). `13_GIT.md` angelegt.
      `EscalatingBuildCosts` ist entfallen → Bestand jetzt 6 Mods.
- [x] **2026-08-05** Bestand eingefroren; `12_NEUSCHNITT.md` als Konzeptpapier angelegt.
      `test21000` gegen das Original gediffed → 8 geänderte Felder von 1283 Zeilen.
- [x] **2026-08-05** `.scd`-Zugriff geklärt: direktes Auspacken technisch möglich, aber bei
      306-MB-Archiven unpraktikabel → `gamedata.entpackt\` bleibt die Referenz.
      Aktualitätsprüfung dokumentiert (`01_ARCHITEKTUR.md` §2). Stand: entpackt am
      05.08.2026, neuestes `.scd` vom 01.08.2026 → aktuell.
- [x] **2026-08-05** Eigentumsmodell in `CLAUDE.md` §3 festgehalten; Nomads-Sonderfall
      korrekt eingeordnet (beabsichtigte Installation statt Fehler).
- [x] **2026-08-05** `LOUD\bin\LoudDataPath.lua` und `CommonDataPath.lua` vollständig
      analysiert → `11_DATAPATH.md`, Verbatim-Kopien in `referenz\`.
      Ergebnis: `mount_mods()`-Semantik geklärt, `mountpoints`/`hooks` als wirkungslos
      entlarvt, Sound-Kollisionsregel dokumentiert, Nomads-Überschreibung als noch nicht
      erfolgt bestätigt.
- [x] **2026-08-05** Doku-Struktur `doc.claude\` angelegt, Umgebung analysiert,
      Bestandsaufnahme der 7 vorhandenen usermods erstellt.
