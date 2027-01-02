# Briefing: Total Annihilation (SCTA) on LOUD

For a Claude session that continues the TA work. Read this first, then `../CustomFactions-Guide.md`.

## Goal and ownership

* **Goal:** SCTA (github.com/Dragun123/SCTA, a FAF mod by Dragun, originally Raevn) playable on LOUD through
  Custom Factions.
* **Paul's part:** the integration interface - Custom Factions (CF) and the template `FactionTemplate_TotalAnnihilation`.
  Deliberately minimal: ARM/CORE in the lobby, a game starts with the SCTA commander.
* **Dragun's part:** everything else of SCTA (units, build lists, AI, skins, sounds, balance). Changes to SCTA itself
  are proposals for Dragun, not Paul's code.

## Paths

| What | Path |
|---|---|
| LOUD mods (write zone) | `C:\Program Files (x86)\Steam\steamapps\common\Supreme Commander Forged Alliance\LOUD\usermods\` - git repo of Paul (he commits; read-only git for Claude). Project rules: `usermods\doc.claude\CLAUDE.md` |
| TA template | `usermods\FactionTemplate_TotalAnnihilation\` (README.md = handover note for Dragun) |
| CF archive (installed) | `usermods\CustomFactions.scd` |
| CF source | `C:\Users\paulm\source\repos\SupComNet\tools\CustomFactions\inhalt\`, build `make_customfactions.ps1` (Windows PowerShell 5.1), then copy the .scd to usermods (compare hash; never while a game runs) |
| SCTA clone | `C:\Users\paulm\source\repos\SCTA`, branch `loud` (no changes yet) |
| SCTA installed copy | `usermods\SCTA-master` (git-ignored by `usermods\.gitignore`; copy of the clone without `.git`) |
| LOUD Lua (read only) | `LOUD\gamedata\lua.scd` (zip) - extract to a temp folder to read; never write under `LOUD\gamedata` |
| CF reference doc (German) | `usermods\doc.claude\mods\CustomFactions.md` (every LOUD place with line numbers), `mods\FactionTemplates.md` (SCTA mapping table) |

## How the TA start works now

1. CF (game mod) puts ARM/CORE into the faction list via the template's `hook_frontend\lua\factions.lua` (lobby) and
   `hook\lua\factions.lua` (game, sim). Entries: `lua\TemplateFactions.lua`, values 1:1 from SCTA's
   `hook/lua/factions.lua` (`TAFactions`), icons from `/mods/scta-master/...` if installed, else placeholders.
2. The template's `hook\lua\system\Blueprints.lua` wraps `ExtractAllMeshBlueprints` and, just before it, loads
   `units/armcom`, `units/corcom`, the projectiles `armcomlaser`, `corcomlaser`, `arm_disintegrator` and all
   `effects/*.bp` from `/mods/scta-master`. **SCTA itself stays inactive** - its hooks are written for FAF.
3. LOUD spawns `InitialUnit` (`armcom`/`corcom`). Their scripts import SCTA's library (`/mods/SCTA-master/lua/TA*.lua`),
   which derives from LOUD's base classes (`/lua/sim/Unit.lua`, `defaultunits.lua`, `DefaultWeapons.lua`).
4. CF's mapping list resolves the units by `General.FactionName = 'ARM'/'CORE'` (their 2nd id letter `r`/`o` would
   mean Cybran/unknown in LOUD).

## Rules

* Do not copy SCTA files into Paul's mods (no licence file in SCTA, Total Annihilation material). Reference them
  under `/mods/scta-master` or change them in the SCTA clone (for Dragun).
* CF stays generic: nothing TA-specific in CF. A gap that affects every faction belongs in CF (tell Paul), a TA
  detail belongs in the template or in SCTA.
* Never test while Paul plays (the game is running); windowed, not fullscreen; sandbox prefs, never Paul's
  `Game.prefs`.
* Check Lua with the game's own compiler: `C:\Users\paulm\source\repos\SupComNet\tools\LuaPlusRef\bin\Release\net11.0\LuaPlusRef.exe
  "<FA>\bin" <file.lua>` ("attempt to call a nil value" at the end only means: no `bench()` function - the file
  compiled and ran; write a `bench()` returning a string for real checks).
* Answer Paul in German.

## State (2026-12-12)

* Done: lobby ARM/CORE; template version 3 with commander loading; CF version 9.
* **Tested 2026-12-12:** a skirmish as ARM starts with the SCTA commander. Not yet run: CORE, combat (weapons, D-Gun). Paul tests by hand: Custom Factions + "Faction Template: Total
  Annihilation" on, SCTA off, skirmish as ARM, then CORE. Expected log line:
  `Total Annihilation template: loaded <n> blueprints from SCTA`.

## Next steps (in this order)

1. Evaluate the first start (`LOUD\bin\LOUD.log`): blueprint load, commander spawn, script errors in
   SCTA's `TA*.lua` (FAF-only functions?), weapons.
2. Damage/armour: done in the template (`hook\lua\armordefinition.lua`): SCTA's damage types `TASpec` and `DGun` are
   added to LOUD's armour types with SCTA's multipliers (LOUD already has `Commander` and `Deathnuke`; an unlisted
   damage type would mean multiplier 1.0, engine `Unit::GetArmorMult`).
3. Commander build list: `BuildableCategory` finds nothing until SCTA's structures are loaded. Loading more of SCTA
   = Dragun's side (likely a LOUD-specific hook directory in SCTA instead of the FAF hooks).
4. Optional for the template: `SCU` idle icon, skin (`arm`/`core` -> needs SCTA's `skins.lua` hook).

## FAF functions SCTA calls that LOUD does not have

Generated 2026-12-12 from the SCTA clone (all `*.lua`). Method, by name (the owning class is not resolved):
every called name that SCTA does not define itself is checked against LOUD's Lua (`lua.scd` 2026-12-06), the
classic engine's Lua bindings (1291 names), FAF's Lua (`Repos\FAF\lua`) and FAF's engine annotations
(`Repos\FAF\engine`). Script: `usermods\doc.claude\tools\Find-FafCalls.ps1` (rerun after SCTA changes).

* **FAF engine functions missing in LOUD/classic: none.** SCTA needs no engine change.
* **FAF Lua functions missing in LOUD: 68** (table below). They exist in FAF's Lua, not in LOUD's - either SCTA stops
  using them on LOUD, or a LOUD hook provides them.
* **Unknown: 10** - mostly SCTA-internal names the name scan cannot resolve (local function values, `debug.getupvalue`).
* False negatives are possible: a name that exists anywhere in LOUD (any class) counts as present.

Areas: `lua` = SCTA's library and AI (matters on LOUD), `units`/`projectiles` = unit and projectile scripts (matter),
`hook` = SCTA's FAF hooks (not applied on LOUD while SCTA stays off), `SCTABalance` = the balance sub-mod.

**On the commander path** (`units/ARMCOM`, `units/CORCOM` -> `lua/TAconstructor.lua` ...): only `ReportScore`
(`lua/TAconstructor.lua`, `OnKilled` of the commander, in a forked thread -> error in the log, the game goes on).

### lua/units/projectiles (matter on LOUD)

| Category | Function | Calls | Areas | First call |
|---|---|---|---|---|
| FAF Lua | `AddEnabledEnergyExcessUnit` | 4 | units | `units/ARMMAKR/ARMMAKR_Script.lua:22` |
| FAF Lua | `AddInitialEnemyThreat` | 1 | lua | `lua/AI/sctaai-brain.lua:208` |
| FAF Lua | `AddUnitStat` | 1 | lua | `lua/TATransport.lua:44` |
| FAF Lua | `AIGetSortedMassLocations` | 4 | hook,lua | `hook/lua/platoon.lua:1844` |
| FAF Lua | `DoPropCallbacks` | 1 | lua | `lua/TADeath.lua:11` |
| FAF Lua | `event` | 1 | lua | `lua/TAWeather.lua:8` |
| FAF Lua | `Generate` | 1 | lua | `lua/AI/sctaai-brain.lua:28` |
| FAF Lua | `GenerateExpansionMarkers` | 1 | lua | `lua/AI/sctaai-brain.lua:31` |
| FAF Lua | `GetLocationCoords` | 6 | hook,lua | `hook/lua/AI/aibuildstructures.lua:15` |
| FAF Lua | `GetManagerCount` | 2 | lua | `lua/AI/TAEditors/TAAIUtils.lua:164` |
| FAF Lua | `GetNumCategoryUnits` | 1 | lua | `lua/AI/TAEditors/TAAIUtils.lua:96` |
| FAF Lua | `GetUnitStat` | 1 | lua | `lua/TAconstructor.lua:421` |
| FAF Lua | `LauncherCallbacks` | 8 | projectiles,SCTABalance | `projectiles/CRBLMSSL/CRBLMSSL_script.lua:12` |
| FAF Lua | `ReportScore` | 1 | lua | `lua/TAconstructor.lua:404` |
| FAF Lua | `RotateTowardsMid` | 3 | hook,lua | `hook/lua/defaultunits.lua:21` |
| FAF Lua | `SetRotation` | 1 | lua | `lua/TAStructure.lua:58` |
| FAF Lua | `SetUnitStat` | 1 | lua | `lua/TAconstructor.lua:422` |
| FAF Lua | `SetupCheat` | 1 | lua | `lua/AI/sctaai-brain.lua:189` |
| FAF Lua | `VeterancyDispersal` | 1 | lua | `lua/TATransport.lua:38` |
| unknown | `getupvalue` | 5 | lua | `lua/AI/LobbyOptions/lobbyoptions.lua:88` |
| unknown | `orig` | 6 | lua | `lua/AI/LobbyOptions/lobbyoptions.lua:457` |

### only in SCTA's FAF hooks / SCTABalance

| Category | Function | Calls | Areas | First call |
|---|---|---|---|---|
| FAF Lua | `AddScoutArea` | 1 | hook | `hook/lua/platoon.lua:2874` |
| FAF Lua | `AddToBuildQueue` | 2 | hook | `hook/lua/AI/aibuildstructures.lua:39` |
| FAF Lua | `AddUnit` | 5 | hook | `hook/lua/AI/aiarchetype-managerloader.lua:39` |
| FAF Lua | `AIFindBrainTargetInRange` | 2 | hook | `hook/lua/platoon.lua:1824` |
| FAF Lua | `AIFindExpansionAreaNeedsEngineer` | 3 | hook | `hook/lua/platoon.lua:348` |
| FAF Lua | `AIFindFirebaseLocation` | 3 | hook | `hook/lua/platoon.lua:335` |
| FAF Lua | `AIFindFurthestStartLocationNeedsEngineer` | 3 | hook | `hook/lua/platoon.lua:363` |
| FAF Lua | `AIFindNavalAreaNeedsEngineer` | 3 | hook | `hook/lua/platoon.lua:611` |
| FAF Lua | `AIFindStartLocationNeedsEngineer` | 6 | hook | `hook/lua/platoon.lua:366` |
| FAF Lua | `AIGetEconomyNumbers` | 4 | hook | `hook/lua/platoon.lua:1649` |
| FAF Lua | `BuildToNormalLocation` | 2 | hook | `hook/lua/AI/aibuildstructures.lua:35` |
| FAF Lua | `CDRRevertPriorityChange` | 1 | hook | `hook/lua/AI/aibehaviors.lua:123` |
| FAF Lua | `CheckInstanceCount` | 1 | hook | `hook/lua/sim/PlatoonFormManager.lua:64` |
| FAF Lua | `DoHackyLogic` | 1 | hook | `hook/lua/AI/aibuildstructures.lua:65` |
| FAF Lua | `FactoryAlreadyExists` | 1 | hook | `hook/lua/sim/FactoryBuilderManager.lua:91` |
| FAF Lua | `FindClosestBuilderManagerPosition` | 8 | hook | `hook/lua/platoon.lua:2113` |
| FAF Lua | `FormDebug` | 1 | hook | `hook/lua/sim/PlatoonFormManager.lua:94` |
| FAF Lua | `GetBasePatrolPoints` | 4 | hook | `hook/lua/platoon.lua:326` |
| FAF Lua | `GetBestThreatTarget` | 2 | hook | `hook/lua/AI/aiattackutilities.lua:5` |
| FAF Lua | `GetBuilderName` | 1 | hook | `hook/lua/sim/EngineerManager.lua:297` |
| FAF Lua | `GetBuilderType` | 12 | hook | `hook/lua/sim/EngineerManager.lua:164` |
| FAF Lua | `GetEngineerPlatoonTemplate` | 1 | hook | `hook/lua/sim/EngineerManager.lua:254` |
| FAF Lua | `GetFormRadius` | 2 | hook | `hook/lua/sim/PlatoonFormManager.lua:96` |
| FAF Lua | `GetHighestThreatClusterLocation` | 1 | hook | `hook/lua/platoon.lua:1630` |
| FAF Lua | `GetKey` | 1 | hook | `hook/lua/sim/BrainConditionsMonitor.lua:61` |
| FAF Lua | `GetLocationNeedingWalls` | 4 | hook | `hook/lua/platoon.lua:321` |
| FAF Lua | `GetNumTransports` | 2 | hook | `hook/lua/AI/aiattackutilities.lua:119` |
| FAF Lua | `GetPlan` | 2 | hook | `hook/lua/AI/aibehaviors.lua:141` |
| FAF Lua | `GetPlatoonAddBehaviors` | 4 | hook | `hook/lua/sim/EngineerManager.lua:290` |
| FAF Lua | `GetPlatoonAddFunctions` | 4 | hook | `hook/lua/sim/EngineerManager.lua:284` |
| FAF Lua | `GetPlatoonAddPlans` | 4 | hook | `hook/lua/sim/EngineerManager.lua:278` |
| FAF Lua | `GetPlatoonAIFunction` | 4 | hook | `hook/lua/sim/EngineerManager.lua:267` |
| FAF Lua | `GetPlatoonAIPlan` | 4 | hook | `hook/lua/sim/EngineerManager.lua:272` |
| FAF Lua | `GetPriority` | 1 | hook | `hook/lua/sim/EngineerManager.lua:296` |
| FAF Lua | `GetUnits` | 1 | hook | `hook/lua/sim/EngineerManager.lua:122` |
| FAF Lua | `GetUntaggedMustScoutArea` | 1 | hook | `hook/lua/platoon.lua:2864` |
| FAF Lua | `HasBuilderList` | 2 | hook | `hook/lua/AI/aiarchetype-managerloader.lua:21` |
| FAF Lua | `PathToWithThreatThreshold` | 1 | hook | `hook/lua/AI/aiattackutilities.lua:83` |
| FAF Lua | `PauseUnitDeath` | 1 | hook | `hook/lua/ScenarioFramework.lua:11` |
| FAF Lua | `PBMGetLocationCoords` | 8 | hook | `hook/lua/platoon.lua:318` |
| FAF Lua | `PBMGetLocationRadius` | 9 | hook | `hook/lua/platoon.lua:171` |
| FAF Lua | `PickEnemyLogic` | 1 | hook | `hook/lua/platoon.lua:2747` |
| FAF Lua | `PlayMusic` | 4 | hook | `hook/lua/UserMusic.lua:24` |
| FAF Lua | `RemoveHandle` | 1 | hook | `hook/lua/platoon.lua:1700` |
| FAF Lua | `SetCDRHome` | 1 | hook | `hook/lua/AI/aibehaviors.lua:55` |
| FAF Lua | `SetConstantEvaluate` | 1 | hook | `hook/lua/AI/aiarchetype-managerloader.lua:17` |
| FAF Lua | `SortScoutingAreas` | 6 | hook | `hook/lua/platoon.lua:2236` |
| FAF Lua | `SplitTransportOverflow` | 1 | hook | `hook/lua/AI/aiattackutilities.lua:132` |
| FAF Lua | `TaskFinished` | 1 | hook | `hook/lua/platoon.lua:1728` |
| unknown | `BitmapHeight` | 1 | hook | `hook/lua/ui/game/construction.lua:22` |
| unknown | `BitmapWidth` | 1 | hook | `hook/lua/ui/game/construction.lua:22` |
| unknown | `expandFunc` | 1 | hook | `hook/lua/ui/game/avatars.lua:174` |
| unknown | `SCTASpawnCommander` | 1 | hook | `hook/lua/ScenarioFramework.lua:18` |
| unknown | `TAAIBuildAdjacency` | 1 | hook | `hook/lua/AI/aibuildstructures.lua:46` |
| unknown | `TACreateAvater` | 1 | hook | `hook/lua/ui/game/avatars.lua:758` |
| unknown | `TAExecutePlan` | 1 | hook | `hook/lua/AI/aiarchetype-managerloader.lua:15` |
| unknown | `TASetupMainBase` | 1 | hook | `hook/lua/AI/aiarchetype-managerloader.lua:51` |


## Known traps

* LOUD is not FAF: `lua/aibrains/index.lua`, FAF's `construction.lua` hooks, `ACUUnit` and many FAF helpers do not
  exist in LOUD.
* `IdleFactoryTextures.GATE` is required in LOUD (`lua/ui/game/avatars.lua` line 375).
* Hooks are concatenated to the original file (one chunk): locals of the original are visible; Lua 5.0 (no `#`,
  `table.concat` only with strings).
* VFS paths are case-insensitive; SCTA's own paths use `/mods/SCTA-master/`, so the folder must keep that name.
* `CampaignFileDesignator` of CORE is `K` (SCTA: `O`, taken by the W40K template).
