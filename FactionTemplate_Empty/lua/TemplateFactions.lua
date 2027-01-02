-- Faction entries of this mod (data only). One entry per faction; copy the block for more factions.
-- Contract of the fields: LOUD\usermods\doc.claude\mods\CustomFactions.md, sections 2.3 (read by LOUD) and 2.4/5.1
-- (read by Custom Factions). Placeholders are written <like this>; replace every one before you ship the mod.
--
-- Rules:
--   * Key: unique, lower case, = string.lower(FactionInUnitBp)  (the unit view finds the faction by the unit's name)
--   * FactionInUnitBp: exactly General.FactionName of your units;  Category: the faction category in their Categories
--   * CampaignFileDesignator: unique string of any length (LOUD reads it nowhere; Custom Factions warns on duplicates)
--   * paths: absolute (/mods/<your mod folder in lower case>/...), so the files are found from every Lua state

local MOD = '/mods/factiontemplate_empty'          -- <your mod folder, lower case>
local UI  = MOD .. '/textures/ui/common'

Factions = {
    {
        -- ===== lobby (needed for the faction to appear in the lobby) =====
        Key = 'myfaction',                          -- <key>
        DisplayName = "My Faction",                 -- <display name> (or "<LOC key>text")
        CampaignFileDesignator = 'MYFACTION',       -- <designator>
        TooltipID = 'lob_myfaction',                -- <'lob_' .. key>, text in hook_frontend\lua\ui\help\tooltips.lua
        Icon      = UI .. '/widgets/faction-icons-alpha_bmp/myfaction_ico.png',   -- 24 x 24
        SmallIcon = UI .. '/faction_icon-sm/myfaction_ico.png',                   -- 18 x 18
        LargeIcon = UI .. '/faction_icon-lg/myfaction_ico.png',                   -- 60 x 60

        -- ===== names of the units (mapping list of Custom Factions) =====
        FactionInUnitBp = 'MyFaction',              -- <General.FactionName of your units>
        Category = 'MYFACTION',                     -- <faction category of your units>

        -- ===== playable faction (needed before a game can start; see README.md step 4) =====
        -- InitialUnit = '<id of the commander>',
        -- VeteranIcon = UI .. '/game/veteran-logo_bmp/myfaction-veteran_bmp.dds',
        -- IdleEngTextures = { T1 = '<icon>', T2 = '<icon>', T2F = '<icon>', T3 = '<icon>', SCU = '<icon>' },
        -- IdleFactoryTextures = {
        --     LAND  = { '<T1 icon>', '<T2 icon>', '<T3 icon>' },
        --     AIR   = { '<T1 icon>', '<T2 icon>', '<T3 icon>' },
        --     NAVAL = { '<T1 icon>', '<T2 icon>', '<T3 icon>' },
        --     GATE  = { '<icon>', '<icon>', '<icon>' },
        -- },

        -- ===== optional, LOUD has a fallback =====
        SoundPrefix = 'UEF',                        -- <UEF | Aeon | Cybran | Seraphim>
        TransmissionLogColor = 'ff808080',          -- <ARGB>
        -- DefaultSkin = '<key of your skin in /lua/skins/skins.lua>',   -- else UEF skin
        -- loadingMovie = MOD .. '/movies/<file>.sfd', loadingColor = 'FFbadbdb', loadingTexture = '/UEF_load.dds',

        -- ===== optional, read by Custom Factions (doc.claude\mods\CustomFactions.md 2.4) =====
        -- IdLetters = { '<2nd character of your unit ids, only a fallback>' },
        -- BuildingPrefixes = { '<xyb>', ... },     -- build templates of other factions -> yours
        -- HotbuildPrefixes = { ... },              -- default BuildingPrefixes
        -- EnhancementIconDir = '<folder below /game/ for upgrade icons>/',  -- '' = directly in /game/
        -- IconSuffix = '<key for the BlackOps icon search>',
        -- AdjacencyBeam = MOD .. '/effects/emitters/<beam>.bp',
        -- TauntsFile = MOD .. '/lua/<Taunts>.lua',  -- file with Taunts = { {text = ..., bank = ..., cue = ...}, ... }
        -- PreBuildUnits = { MassExtractors = { '<id>', ... }, Regular = { '<id>', ... } },
        -- BuildingTemplatesFile = MOD .. '/lua/<BuildingTemplates>.lua',
        -- LayoutFallback = 1,                      -- AI base layouts of LOUD faction 1-4
    },
}
