# Faction Template: Empty

Starting point for a faction mod on Custom Factions. Placeholders are written `<like this>`.
Guide (English): `LOUD\usermods\doc.claude\uebergabe\CustomFactions-Guide.md`; full reference (German):
`LOUD\usermods\doc.claude\mods\CustomFactions.md`.

## 1. Copy and rename

1. Copy this folder, e.g. to `LOUD\usermods\MyFaction\`.
2. `mod_info.lua`: new `uid`, `name`, `author`, `description` (at most 3 lines in the mod manager, about
   240 characters - longer text overlaps), `icon` path.
3. Replace `factiontemplate_empty` by your folder name in lower case in every file
   (`mod_info.lua`, `lua\TemplateFactions.lua`, `hook_frontend\lua\factions.lua`).

Turn Custom Factions and your mod on in the **main menu** before opening a lobby (no restart needed).

## 2. Faction entry (`lua\TemplateFactions.lua`)

Fill in key, display name, designator, tooltip id, unit name (`FactionInUnitBp`) and category. One block per faction.
`Key` must be `string.lower(FactionInUnitBp)`.

## 3. Lobby texts and icons

* `hook_frontend\lua\ui\help\tooltips.lua`: one tooltip per faction (`lob_<key>`).
* `hook_frontend\lua\ui\lobby\aiNames.lua`: `ainames.<key>` - without it an AI slot with the faction fails.
* Icons under `textures\ui\common\` (PNG or DDS, same names as in the entry): 18 x 18 (`faction_icon-sm`),
  24 x 24 (`widgets\faction-icons-alpha_bmp`), 60 x 60 (`faction_icon-lg`). The shipped ones are grey placeholders.

Now the faction appears in the lobby (lobby-only, like the other FactionTemplate mods).

## 4. Playable

* Units (`units\<ID>\...`) with `General.FactionName = FactionInUnitBp` and the category `Category`.
* Uncomment and fill the block "playable faction" in the entry (`InitialUnit`, `VeteranIcon`, idle textures).
* `mod_info.lua`: `hookdir = '/hook'`; copy `hook_frontend\lua\factions.lua` to `hook\lua\factions.lua`
  (the game state does not see the front-end hooks).
* Optional: skin, loading screen, and the Custom Factions fields (taunts, adjacency beam, AI templates ...).
