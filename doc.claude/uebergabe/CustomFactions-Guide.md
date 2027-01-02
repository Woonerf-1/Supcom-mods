# Custom Factions - guide for faction mods on LOUD

Custom Factions (CF) is the generic interface for additional factions in LOUD (Supreme Commander: Forged Alliance).
A faction mod delivers **data** (a faction entry, units, own files); CF does everything that concerns more than one
faction. This guide is for authors of faction mods. Reference with every LOUD source line:
`doc.claude/mods/CustomFactions.md` (German).

Status: Custom Factions version 9 (2026-12-12), checked against LOUD `gamedata/lua.scd` of 2026-12-06.

---

## 1. Parts

| Part | Where | Role |
|---|---|---|
| Custom Factions | `LOUD\usermods\CustomFactions.scd` (uid `custom-factions`) | the interface; game mod, every player needs it |
| Faction mod | `LOUD\usermods\<YourMod>\` | your faction(s): entry, units, texts, icons |
| Templates | `LOUD\usermods\FactionTemplate_*` | starting points: `_Empty` (placeholders), `_StarCraft`, `_W40K` (lobby only) |

What CF does:

* **Main menu and lobby:** LOUD never applies mod hooks there. CF applies the `frontend_hookdir` of the selected
  mods (in a lobby: the host's game mods), keeps "Random" as the last faction, maps faction indices when the mod
  selection changes, and offers a per-player pool for "Random" (right click on the own faction).
* **Same faction order everywhere:** lobby, sim, game UI and loading screen number the factions alike.
* **Mapping list** (`/mods/customfactions/lua/factionmap.lua`): one row per faction with unit name, category,
  designator, id letters, template prefixes, icon folder. Every CF hook reads it.
* **Game hooks** that make LOUD's fixed four-faction code work for faction 5 and up (section 5).

---

### Turning it on

* Turn on **Custom Factions and your faction mod in the main menu** (mod manager), before you host or join a lobby.
  Every player needs both installed; in the game the host's game mods count.
* No restart of the game is needed to switch it on or off: the archive is mounted at program start in any case and
  Custom Factions checks itself whether it is selected. Restart only after replacing `CustomFactions.scd` itself.
* Switching it on later inside an open lobby reaches the same code path (`lobby.lua` `OnModsChanged`), but the lobby
  is already built then - not checked whether the faction lists follow completely. Prefer the main menu.
## 2. A faction mod in five steps

Start from `FactionTemplate_Empty` (it has every field with a comment and a README).

1. **Copy and rename** the folder; new `uid`; replace `factiontemplate_empty` by your folder name (lower case).
2. **`mod_info.lua`:**
   ```lua
   requires         = { 'custom-factions' }
   frontend_hookdir = '/hook_frontend'   -- main menu, lobby (applied by CF)
   hookdir          = '/hook'            -- game UI, loading screen, sim (applied by the engine)
   ui_only          = false
   ```
3. **Faction entry** in your own Lua file, appended by a hook on `/lua/factions.lua` - the same file in
   `hook_frontend\lua\factions.lua` **and** `hook\lua\factions.lua` (the game state does not see front-end hooks):
   ```lua
   do
       for _, f in import('/mods/<yourmod>/lua/MyFactions.lua').Factions do
           if not FactionIndexMap[f.Key] then
               table.insert(Factions, f)
               FactionIndexMap[f.Key] = table.getn(Factions)
               FactionDesToKey[f.CampaignFileDesignator] = f.Key
           end
       end
   end
   ```
   Never add "Random" yourself; CF does.
4. **Lobby texts:** `hook_frontend\lua\ui\help\tooltips.lua` (`Tooltips['lob_<key>']`) and
   `hook_frontend\lua\ui\lobby\aiNames.lua` (`ainames.<key> = {...}`; without it an AI slot with your faction fails).
5. **Units:** `units\<ID>\<ID>_unit.bp` with `General.FactionName = <FactionInUnitBp>` and your `Category` in
   `Categories`; the commander id goes to `InitialUnit`.

---

## 3. Faction entry - fields

**L** = needed for the lobby, **P** = needed for a playable game, **O** = optional (fallback exists).

| Field | Level | Meaning |
|---|---|---|
| `Key` | L | unique, lower case, **= `string.lower(FactionInUnitBp)`** (the unit view finds a faction by the unit's name) |
| `DisplayName` | L | name in the lobby (`"<LOC key>text"` allowed) |
| `CampaignFileDesignator` | L | unique string, **any length** (LOUD reads it nowhere; CF warns on duplicates) |
| `TooltipID` | L | `'lob_<key>'` |
| `SmallIcon` 18x18, `Icon` 24x24, `LargeIcon` 60x60 | L/P | absolute paths `/mods/<yourmod>/...`; `Icon` is used in game (score, chat, diplomacy) |
| `FactionInUnitBp` | P | exactly `General.FactionName` of your units |
| `Category` | P | faction category of your units (build templates, create-unit filter) |
| `InitialUnit` | P | commander id |
| `VeteranIcon` | P | veteran logo |
| `IdleEngTextures` | P | `{T1, T1F, T2, T2F, T3, T3F, SCU}` icons of idle engineers (missing keys are skipped) |
| `IdleFactoryTextures` | P | `{LAND, AIR, NAVAL, GATE}` with 3 icons each - **GATE is required in LOUD** |
| `DefaultSkin` | O | key in `/lua/skins/skins.lua` (hook it to add a skin), else UEF skin |
| `loadingMovie`, `loadingColor`, `loadingTexture` | O | else UEF loading screen |
| `SoundPrefix`, `TransmissionLogColor` | O | hardly used by LOUD |

Fields read by **Custom Factions** (all optional):

| Field | Effect |
|---|---|
| `IdLetters` | 2nd characters of your unit ids, only a fallback (section 4) |
| `BuildingPrefixes` / `HotbuildPrefixes` | id prefixes of your buildings: build templates of other factions convert to yours (build bar / hotbuild) |
| `EnhancementIconDir`, `IconSuffix` | folder below `/game/` for upgrade icons (`''` = directly), key for the BlackOps icon search |
| `AdjacencyBeam` | emitter of your adjacency beam |
| `TauntsFile` | file with `Taunts = {{text, bank, cue}, ...}`; chat numbers from `/65` on, in faction order; AI uses them too |
| `PreBuildUnits` | `{MassExtractors = {ids}, Regular = {ids}}` for the "prebuilt units" option |
| `BuildingTemplatesFile` | AI building templates (`BuildingTemplates`, optional `RebuildStructuresTemplate`) |
| `LayoutFallback` | 1-4: the AI uses the base layouts of that LOUD faction (default 1 = UEF) |

Adding an id letter to an **existing** faction (e.g. a unit pack with UEF units `uq...`): in your hook on
`/lua/factions.lua`: `local f = Factions[FactionIndexMap.uef]; f.IdLetters = f.IdLetters or {}; table.insert(f.IdLetters, 'q')`.

---

## 4. How a unit finds its faction

LOUD itself takes the faction from the **2nd character of the unit id** in a few places (`e`, `a`, `r`, `s`).
CF's mapping list resolves a unit id like this:

1. `General.FactionName` names an additional faction -> that faction, whatever the id letter (`armcom` is ARM).
2. It names a LOUD faction -> the id letter decides exactly as in LOUD.
3. No known name -> the id letter over all `IdLetters`.

So the four LOUD factions behave exactly as in LOUD, and your ids are free. Use them freely; `IdLetters` is only
needed for units without `General.FactionName`.

API (`import('/mods/customfactions/lua/factionmap.lua')`): `All()`, `Additional()`, `ByIndex(i)`, `ByKey(k)`,
`ByUnitName(name)`, `ByCategory(cat)`, `ByLetter(c)`, `ByDesignator(d)`, `ForUnitId(id)`, `IndexForUnitId(id)`,
`LetterForIndex(i)`, `TauntBlocks()`, `Report()`. A row has `Index, Key, Standard, Category, FactionInUnitBp,
Designator, IdLetters, BuildingPrefixes, HotbuildPrefixes, EnhancementIconDir, IconSuffix, Entry` (the faction entry).

---

## 5. What CF hooks in LOUD (for additional factions only)

| LOUD file | Effect |
|---|---|
| `ui/game/construction.lua` | build templates across factions; upgrade icons |
| `hotbuild/hotbuild.lua` | hotbuild templates across factions |
| `tarmacs.lua` | no crash on an unknown id letter (no terrain suffix) |
| `EffectUtilities.lua` | adjacency beam (`AdjacencyBeam`) |
| `ui/game/taunt.lua`, `AI/sorianutilities.lua` | taunts `/65`+, AI taunts, no crash without taunts |
| `ui/dialogs/createunit.lua` | faction filter in the create-unit dialog |
| `aibrain.lua` | prebuilt units (`PreBuildUnits`) |
| `BuildingTemplates.lua`, `basetemplates.lua`, `AI/AIBuilders/Loud_*_Templates.lua` | AI building templates and base layouts |
| `editor/MiscBuildConditions.lua` | `IsFactionCat(aiBrain, cat1, cat2, cat3)` build condition for your own builders |

The four LOUD factions are unchanged by every hook.

---

## 6. Not covered yet (your faction works, but)

* LOUD's AI: `brain.FactionName` is nil for faction 5+, so `FactionSquads[...]`, `CustomUnits`, formation
  templates, SCU upgrades and the AI plan do not work for your faction - an AI with your faction builds little or
  nothing. Planned in CF.
* Visual/sound details with fixed four factions: unit database filter, build-up effects and build meshes, some
  voice alerts, SCU manager (GAZ UI), mission frame. No crash.
* Tarmac overrides for your faction (no field yet).
* SupremeScoreBoard (LOUD UI mod) shows the Nomads icon for faction 5 and fails from faction 6 on.

---

## 7. Checking

* Log after start: `Custom Factions: front-end hooks ...` (one line per mod), `Custom Factions: factions in the order
  of the game mods` (only when the game UI had to be reordered); warnings start with `Custom Factions:` (duplicate
  letters, names, designators; missing files).
* Lobby: your faction with icon and tooltip; an AI slot with your faction; "Random".
* Game: commander appears; build templates of another faction convert; upgrade icons; `/65` taunt.
