-- Faction entries Arm and Core, mapped from SCTA (github.com/Dragun123/SCTA, hook/lua/factions.lua, table TAFactions,
-- commit of 2026-12-12). SCTA is a FAF mod with the same entry schema (Key, Category, FactionInUnitBp, InitialUnit,
-- icons), so the values map 1:1. Differences for LOUD are marked "LOUD:".
--
-- No SCTA file is copied into this mod (SCTA has no licence file; its content is Total Annihilation material).
-- If SCTA is installed as LOUD\usermods\SCTA-master, the entries point to SCTA's own icons; otherwise to the
-- placeholders of this mod. The game fields (InitialUnit, idle textures ...) only matter for a playable port.

local SCTA = '/mods/scta-master'
local OWN  = '/mods/factiontemplate_totalannihilation'
local HAS_SCTA = DiskGetFileInfo(SCTA .. '/mod_info.lua') and true or false

-- SCTA file if SCTA is installed, else the placeholder of this mod (nil: no placeholder, field stays empty)
local function Pick(sctaPath, ownPath)
    if HAS_SCTA and DiskGetFileInfo(SCTA .. sctaPath) then return SCTA .. sctaPath end
    return ownPath and (OWN .. ownPath) or nil
end

local function Units(list)
    if not HAS_SCTA then return nil end
    local out = {}
    for k, v in list do
        out[k] = (string.sub(v, 1, 7) == '/icons/') and v or (SCTA .. '/textures/ui/common/icons/units/' .. v)
    end
    return out
end

Factions = {
    {
        Key = 'arm',
        Category = 'ARM',
        DisplayName = "ARM",
        FactionInUnitBp = 'ARM',                    -- General.FactionName of the SCTA units (units/ARMCOM)
        CampaignFileDesignator = 'M',
        TooltipID = 'lob_arm',
        SoundPrefix = 'UEF',
        TransmissionLogColor = 'ff00c1ff',
        Icon        = Pick('/textures/ui/common/widgets/faction-icons-alpha_bmp/arm_ico.dds', '/textures/ui/common/widgets/faction-icons-alpha_bmp/arm_ico.png'),
        SmallIcon   = Pick('/textures/ui/common/faction_icon-sm/arm_ico.dds', '/textures/ui/common/faction_icon-sm/arm_ico.png'),
        LargeIcon   = Pick('/textures/ui/common/faction_icon-lg/arm_ico.dds', '/textures/ui/common/faction_icon-lg/arm_ico.png'),
        VeteranIcon = Pick('/textures/ui/common/game/veteran-logo_bmp/arm-veteran_bmp.dds'),
        InitialUnit = 'armcom',
        DefaultSkin = 'arm',                        -- LOUD: skin only with SCTA's skins.lua hook, else UEF skin
        loadingMovie = '/movies/UEF_load.sfd',
        loadingColor = 'FFbadbdb',
        loadingTexture = '/UEF_load.dds',
        -- LOUD reads T1, T1F, T2, T2F, T3, T3F, SCU; SCTA's extra keys (T1V, T1O, T1A ...) are for FAF and do no harm
        IdleEngTextures = Units({
            T1 = 'armck_icon.dds', T1V = 'armcv_icon.dds', T1O = 'armcs_icon.dds', T1F = 'armmlv_icon.dds',
            T2 = 'armack_icon.dds', T2V = 'armacv_icon.dds', T2O = 'armacsub_icon.dds', T2F = 'armfark_icon.dds',
            T3 = 'armch_icon.dds', T3F = 'sel0319_icon.dds',
            T1A = 'armca_icon.dds', T2A = 'armaca_icon.dds', T3A = 'armcsa_icon.dds',
        }),
        IdleFactoryTextures = HAS_SCTA and {
            LAND  = Units({ 'armlab_icon.dds', 'armalab_icon.dds', 'armhp_icon.dds' }),
            AIR   = Units({ 'armap_icon.dds', 'armaap_icon.dds', 'armplat_icon.dds' }),
            NAVAL = Units({ 'armsy_icon.dds', 'armasy_icon.dds', '/icons/units/ueb0303_icon.dds' }),
            -- LOUD: avatars.lua also reads GATE (SCTA has none); UEF quantum gate like LOUD's own entry
            GATE  = Units({ 'armlab_icon.dds', 'armlab_icon.dds', '/icons/units/ueb0304_icon.dds' }),
        } or nil,
    },
    {
        Key = 'core',
        Category = 'CORE',
        DisplayName = "CORE",
        FactionInUnitBp = 'CORE',
        CampaignFileDesignator = 'K',               -- SCTA: 'O' (taken by Orks of FactionTemplate_W40K)
        TooltipID = 'lob_core',
        SoundPrefix = 'Cybran',
        TransmissionLogColor = 'ffff0000',
        Icon        = Pick('/textures/ui/common/widgets/faction-icons-alpha_bmp/core_ico.dds', '/textures/ui/common/widgets/faction-icons-alpha_bmp/core_ico.png'),
        SmallIcon   = Pick('/textures/ui/common/faction_icon-sm/core_ico.dds', '/textures/ui/common/faction_icon-sm/core_ico.png'),
        LargeIcon   = Pick('/textures/ui/common/faction_icon-lg/core_ico.dds', '/textures/ui/common/faction_icon-lg/core_ico.png'),
        VeteranIcon = Pick('/textures/ui/common/game/veteran-logo_bmp/core-veteran_bmp.dds'),
        InitialUnit = 'corcom',
        DefaultSkin = 'core',
        loadingMovie = '/movies/cybran_load.sfd',
        loadingColor = 'FFe24f2d',
        loadingTexture = '/cybran_load.dds',
        IdleEngTextures = Units({
            T1 = 'corck_icon.dds', T1V = 'corcv_icon.dds', T1O = 'corcs_icon.dds', T1F = 'cormlv_icon.dds',
            T2 = 'corack_icon.dds', T2V = 'coracv_icon.dds', T2O = 'coracsub_icon.dds', T2F = 'cornecro_icon.dds',
            T3 = 'corch_icon.dds', T3F = 'srl0319_icon.dds',
            T1A = 'corca_icon.dds', T2A = 'coraca_icon.dds', T3A = 'corcsa_icon.dds',
        }),
        IdleFactoryTextures = HAS_SCTA and {
            LAND  = Units({ 'corvp_icon.dds', 'coravp_icon.dds', 'corhp_icon.dds' }),
            AIR   = Units({ 'corap_icon.dds', 'coraap_icon.dds', 'corplat_icon.dds' }),
            NAVAL = Units({ 'corsy_icon.dds', 'corasy_icon.dds', '/icons/units/urb0303_icon.dds' }),
            GATE  = Units({ 'corvp_icon.dds', 'corvp_icon.dds', '/icons/units/urb0304_icon.dds' }),
        } or nil,
    },
}
