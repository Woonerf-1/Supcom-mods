-- Custom Factions: mapping list of the factions.
-- In the archive: mods\CustomFactions\lua\FactionMap.lua, import '/mods/customfactions/lua/factionmap.lua'
-- (in every Lua state: front end, game UI, loading screen, sim). Doc: doc.claude\mods\CustomFactions.md section 5.
--
-- One table per faction in the order of /lua/factions.lua (= faction index). The source are the faction
-- entries; for the four LOUD factions STANDARD holds the values LOUD has fixed in its code.
--
-- Hooking in (no register function of its own, so that every state has the same list):
--   * Faction mod: fields in its own faction entry (hook on /lua/factions.lua).
--   * Mod that gives an existing faction units with a new id letter: extend that faction's list in the same
--     hook, e.g.
--         local f = Factions[FactionIndexMap.uef]
--         f.IdLetters = f.IdLetters or {}
--         table.insert(f.IdLetters, 'q')
--     Lists are merged with STANDARD, single values in the entry replace STANDARD.
--
-- Fields (all optional except Key):
--   FactionInUnitBp      string   value of General.FactionName of the units (compared ignoring case)
--   Category             string   faction category of the blueprints
--   CampaignFileDesignator string any length; if missing, string.upper(Key)
--   IdLetters            {string} 2nd character of the unit ids, one character each, lower case; only a fallback for
--                                 units without a known General.FactionName (see "Resolving" below)
--   BuildingPrefixes     {string} building prefixes for build templates (construction.lua ConvertID)
--   HotbuildPrefixes     {string} the same for hotbuild (hotbuild.lua ConvertID); default BuildingPrefixes
--   EnhancementIconDir   string   folder below /game/ for upgrade icons, e.g. 'uef-enhancements/'; '' = directly
--   IconSuffix           string   key of the BlackOps icon search (EXUpgradeIconTableScan(icon..Suffix))
--
-- Resolving a unit id (ForUnitId):
--   1. General.FactionName names an additional faction -> that faction (whatever the id letter).
--   2. otherwise the 2nd character of the id decides as in LOUD, but only among the LOUD factions if the
--      blueprint names a LOUD faction; for units without a known name all IdLetters count.
--   So the result for every unit of the four LOUD factions stays exactly as in LOUD.

local STANDARD = {
    uef = {
        FactionInUnitBp = 'UEF', IdLetters = { 'e' },
        BuildingPrefixes = { 'ueb', 'xeb', 'deb', 'beb', 'seb' }, HotbuildPrefixes = { 'ueb', 'xeb', 'deb' },
        EnhancementIconDir = 'uef-enhancements/', IconSuffix = 'U',
    },
    aeon = {
        FactionInUnitBp = 'Aeon', IdLetters = { 'a' },
        BuildingPrefixes = { 'uab', 'xab', 'dab', 'bab', 'sab' }, HotbuildPrefixes = { 'uab', 'xab', 'dab' },
        EnhancementIconDir = 'aeon-enhancements/', IconSuffix = 'A',
    },
    cybran = {
        FactionInUnitBp = 'Cybran', IdLetters = { 'r' },
        BuildingPrefixes = { 'urb', 'xrb', 'drb', 'brb', 'srb' }, HotbuildPrefixes = { 'urb', 'xrb', 'drb' },
        EnhancementIconDir = 'cybran-enhancements/', IconSuffix = 'C',
    },
    seraphim = {
        FactionInUnitBp = 'Seraphim', IdLetters = { 's' },
        BuildingPrefixes = { 'xsb', 'usb', 'dsb', 'bsb', 'ssb' }, HotbuildPrefixes = { 'xsb', 'usb', 'dsb' },
        EnhancementIconDir = 'seraphim-enhancements/', IconSuffix = 'S',
    },
}
-- Sources (LOUD lua.scd 2026-12-06): prefixes lua\ui\game\construction.lua line 3191-3196, lua\hotbuild\hotbuild.lua
-- line 479-484; icon folders and suffixes construction.lua line 505-546; id letters lua\defaultunits.lua line 585.

local LISTS = { 'IdLetters', 'BuildingPrefixes', 'HotbuildPrefixes' }
local SINGLES = { 'FactionInUnitBp', 'Category', 'EnhancementIconDir', 'IconSuffix' }

local map = nil

local function Union(a, b)
    local out, seen = {}, {}
    for _, list in ipairs({ a or {}, b or {} }) do
        for _, v in ipairs(list) do
            if type(v) == 'string' and not seen[v] then
                seen[v] = true
                table.insert(out, v)
            end
        end
    end
    return out
end

local function Build()
    local factions = import('/lua/factions.lua').Factions
    local m = { list = {}, byKey = {}, byName = {}, byCategory = {}, byLetter = {}, byDesignator = {} }

    for index, f in ipairs(factions) do
        local std = STANDARD[f.Key] or {}
        local e = { Index = index, Key = f.Key, Standard = STANDARD[f.Key] ~= nil, Entry = f }

        for _, k in ipairs(SINGLES) do
            if f[k] ~= nil then e[k] = f[k] else e[k] = std[k] end
        end
        for _, k in ipairs(LISTS) do
            e[k] = Union(std[k], f[k])
        end
        if table.getn(e.HotbuildPrefixes) == 0 then e.HotbuildPrefixes = e.BuildingPrefixes end
        e.Designator = f.CampaignFileDesignator or string.upper(tostring(f.Key))

        table.insert(m.list, e)
        m.byKey[f.Key] = e

        local function Claim(tbl, key, what)
            if key == nil then return end
            local other = tbl[key]
            if other then
                WARN('Custom Factions: ' .. what .. ' ' .. tostring(key) .. ' of faction ' .. tostring(f.Key)
                    .. ' already belongs to ' .. tostring(other.Key) .. ' (first one wins)')
            else
                tbl[key] = e
            end
        end

        if e.FactionInUnitBp then Claim(m.byName, string.lower(e.FactionInUnitBp), 'unit faction name') end
        if e.Category then Claim(m.byCategory, string.upper(e.Category), 'category') end
        Claim(m.byDesignator, e.Designator, 'designator')
        for _, letter in ipairs(e.IdLetters) do
            if string.len(letter) ~= 1 then
                WARN('Custom Factions: IdLetters of faction ' .. tostring(f.Key) .. ': "' .. letter .. '" is not one character, ignored')
            else
                -- as LOUD, no case conversion (unit ids are lower case; 'E' is not 'e')
                Claim(m.byLetter, letter, 'unit id letter')
            end
        end
    end
    return m
end

function Get()
    if not map then map = Build() end
    return map
end

-- after a change of the faction list (front end: Custom Factions reloads factions.lua)
function Reset()
    map = nil
end

function All() return Get().list end
function ByIndex(index) return Get().list[index] end
function ByKey(key) return Get().byKey[key] end
function ByUnitName(name) return name and Get().byName[string.lower(name)] end
function ByCategory(cat) return cat and Get().byCategory[string.upper(cat)] end
function ByLetter(letter) return letter and Get().byLetter[letter] end
function ByDesignator(des) return des and Get().byDesignator[des] end

-- Faction of a unit blueprint id (string). nil if unknown, as LOUD.
function ForUnitId(id)
    if type(id) ~= 'string' then return nil end
    local bp = __blueprints[id] or __blueprints[string.lower(id)]
    local named = bp and bp.General and ByUnitName(bp.General.FactionName)
    if named and not named.Standard then
        return named
    end
    local lettered = ByLetter(string.sub(id, 2, 2))
    if named and lettered and not lettered.Standard then
        -- a LOUD unit whose letter belongs to an additional faction: LOUD knew no faction for it
        return nil
    end
    return lettered
end

-- Index as LOUD's {e=1, a=2, r=3, s=4} (defaultunits.lua line 585), for all factions.
function IndexForUnitId(id)
    local e = ForUnitId(id)
    return e and e.Index
end

-- First id letter of a faction (for code that builds ids, e.g. BrewResearch 's'..letter..'r9100').
function LetterForIndex(index)
    local e = ByIndex(index)
    return e and e.IdLetters[1]
end

-- Additional factions (not one of the four LOUD factions), in index order.
function Additional()
    local out = {}
    for _, e in ipairs(All()) do
        if not e.Standard then table.insert(out, e) end
    end
    return out
end

-- Taunt numbers. LOUD has 64 taunts (lua/ui/game/taunt.lua line 8-74, /1 to /64). Every additional faction with the
-- field TauntsFile (file with Taunts = { {text, bank, cue}, ... }) gets the next block, in faction order, so a player
-- types /65 ... for the first such faction. UI (taunt.lua) and sim (sorianutilities.lua) both use this one function.
LOUD_TAUNT_COUNT = 64

function TauntBlocks()
    local m = Get()
    if not m.taunts then
        local blocks = {}
        local nextNumber = LOUD_TAUNT_COUNT + 1
        for _, e in ipairs(Additional()) do
            local file = e.Entry.TauntsFile
            if file then
                local ok, data = pcall(import, file)
                local entries = ok and data.Taunts or {}
                if not ok then WARN('Custom Factions: TauntsFile of faction ' .. tostring(e.Key) .. ': ' .. tostring(data)) end
                blocks[e.Index] = { first = nextNumber, entries = entries }
                nextNumber = nextNumber + table.getn(entries)
            end
        end
        m.taunts = blocks
    end
    return m.taunts
end

-- AI base layouts. LOUD's layout tables have one entry per LOUD faction and are read with [factionIndex]
-- (platoon.lua line 7892, 8071). They name building types, the ids come from BuildingTemplates, so an additional
-- faction can use the layout of a LOUD faction: field LayoutFallback (1-4, default 1 = UEF).
-- env: the module environment of the hooked file, names: the layout tables in it.
-- rawget: a module environment raises an error for a name it does not define (LOUD comments some tables out,
-- e.g. T3PowerFacility in Loud_MAIN_base_templates.lua), so a missing table is skipped instead.
function FillLayouts(env, names)
    for _, name in ipairs(names) do
        local t = rawget(env, name)
        if type(t) == 'table' then
            for _, e in ipairs(Additional()) do
                if t[e.Index] == nil then
                    t[e.Index] = t[e.Entry.LayoutFallback or 1]
                end
            end
        end
    end
end

-- One LOG line per faction (for the log after loading).
function Report()
    for _, e in ipairs(All()) do
        LOG(string.format('Custom Factions: faction %d %s unit=%s category=%s designator=%s letters=%s prefixes=%s icons=%s',
            e.Index, tostring(e.Key), tostring(e.FactionInUnitBp), tostring(e.Category), tostring(e.Designator),
            table.concat(e.IdLetters, ''), table.concat(e.BuildingPrefixes, ','), tostring(e.EnhancementIconDir)))
    end
end
