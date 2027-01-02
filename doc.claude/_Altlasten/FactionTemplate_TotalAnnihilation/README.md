# Total Annihilation on LOUD - handover for SCTA

This mod is the integration point of SCTA's two factions into LOUD through **Custom Factions** (CF), the generic
faction interface for LOUD. It is deliberately minimal: ARM and CORE in the lobby, and a game starts with the SCTA
commander. Everything else of SCTA is up to SCTA.

## What it does

| File | Purpose |
|---|---|
| `lua\TemplateFactions.lua` | ARM / CORE entries, values taken 1:1 from SCTA `hook/lua/factions.lua` (`TAFactions`). Uses SCTA's icons when SCTA is installed, else placeholders. LOUD addition: `IdleFactoryTextures.GATE` (LOUD's `avatars.lua` reads it). |
| `hook_frontend\lua\factions.lua` | appends the entries in main menu and lobby (applied by CF) |
| `hook\lua\factions.lua` | the same for game UI, loading screen and sim |
| `hook_frontend\lua\ui\help\tooltips.lua`, `...\ui\lobby\aiNames.lua` | lobby texts, AI names |
| `hook\lua\armordefinition.lua` | adds SCTA's damage types `TASpec` and `DGun` to LOUD's armour types (SCTA's multipliers; LOUD values unchanged) |
| `hook\lua\system\Blueprints.lua` | loads `units/ARMCOM`, `units/CORCOM`, their projectiles and SCTA's `effects/*.bp` from `/mods/scta-master` (SCTA itself stays off) |

Requirements: Custom Factions version 8 or later, SCTA in `LOUD\usermods\SCTA-master`, SCTA **not** activated
(its hooks target FAF files: `lua/aibrains/index.lua`, FAF's `construction.lua`, `sim/unit.lua`, `platoon.lua` ...).

## Turning it on

In the **main menu** (mod manager), before opening a lobby: Custom Factions + "Faction Template: Total Annihilation" on,
SCTA (`SCTATest`) **off**. No restart needed. Tested 2026-12-12: a skirmish as ARM starts with the SCTA commander.
## What Custom Factions gives a faction mod

Guide: `doc.claude/uebergabe/CustomFactions-Guide.md`; briefing for continuing the TA work (also for an AI assistant):
`doc.claude/uebergabe/TA/CLAUDE.md`; full reference with every LOUD place (German): `doc.claude/mods/CustomFactions.md`. In short, a faction entry in `/lua/factions.lua` may carry, besides FAF's usual
fields: `FactionInUnitBp`, `Category`, `IdLetters`, `BuildingPrefixes`, `HotbuildPrefixes`, `EnhancementIconDir`,
`IconSuffix`, `AdjacencyBeam`, `TauntsFile`, `PreBuildUnits`, `BuildingTemplatesFile`, `LayoutFallback`.
CF resolves units by `General.FactionName` first, so ids like `armcom` / `corcom` work although their 2nd letter is
not a faction letter (LOUD reads `e/a/r/s` there).

## Left to SCTA (not done here)

* Load SCTA as an active mod on LOUD: check its hooks against LOUD's Lua (LOUD is not FAF; many FAF hooks will not
  apply) - or a LOUD-specific hook directory.
* All other units, build lists (the commander's `BuildableCategory` currently finds nothing to build), AI.
* Skin `arm` / `core` (LOUD falls back to the UEF skin), sounds (LOUD mounts no mod sound banks).
* `CampaignFileDesignator` of CORE is `K` here (SCTA: `O`, taken by another template).

FAF functions SCTA calls that LOUD lacks (68 FAF Lua, no FAF engine function): `doc.claude/uebergabe/TA/CLAUDE.md`.

Status: a skirmish as ARM starts with the SCTA commander (2026-12-12). CORE and combat not tested yet.
