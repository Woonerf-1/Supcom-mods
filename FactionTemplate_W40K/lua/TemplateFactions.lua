-- Faction entries of this template (data only). Custom Factions reads Key, DisplayName, the icons and TooltipID
-- in the lobby. FactionInUnitBp and Category name the units a playable version would have (Custom Factions mapping list,
-- doc.claude\mods\CustomFactions.md). A playable faction also needs InitialUnit, Icon, VeteranIcon, the idle textures
-- and the Custom Factions fields (see the Nomads mod for a complete entry).

Factions = {
    {
        Key = 'imperium',
        DisplayName = "Imperium",
        FactionInUnitBp = 'Imperium',
        Category = 'IMPERIUM',
        CampaignFileDesignator = 'I',
        TooltipID = 'lob_imperium',
        SoundPrefix = 'UEF',
        TransmissionLogColor = 'ffc9a227',
        Icon      = '/mods/factiontemplate_w40k/textures/ui/common/widgets/faction-icons-alpha_bmp/imperium_ico.png',   -- 24 x 24
        SmallIcon = '/mods/factiontemplate_w40k/textures/ui/common/faction_icon-sm/imperium_ico.png',                   -- 18 x 18
        LargeIcon = '/mods/factiontemplate_w40k/textures/ui/common/faction_icon-lg/imperium_ico.png',                   -- 60 x 60
    },
    {
        Key = 'orks',
        DisplayName = "Orks",
        FactionInUnitBp = 'Orks',
        Category = 'ORKS',
        CampaignFileDesignator = 'O',
        TooltipID = 'lob_orks',
        SoundPrefix = 'UEF',
        TransmissionLogColor = 'ff4c8a2e',
        Icon      = '/mods/factiontemplate_w40k/textures/ui/common/widgets/faction-icons-alpha_bmp/orks_ico.png',   -- 24 x 24
        SmallIcon = '/mods/factiontemplate_w40k/textures/ui/common/faction_icon-sm/orks_ico.png',                   -- 18 x 18
        LargeIcon = '/mods/factiontemplate_w40k/textures/ui/common/faction_icon-lg/orks_ico.png',                   -- 60 x 60
    },
    {
        Key = 'eldar',
        DisplayName = "Eldar",
        FactionInUnitBp = 'Eldar',
        Category = 'ELDAR',
        CampaignFileDesignator = 'L',   -- 'E' is UEF (factions.lua)
        TooltipID = 'lob_eldar',
        SoundPrefix = 'UEF',
        TransmissionLogColor = 'ff2a9a9a',
        Icon      = '/mods/factiontemplate_w40k/textures/ui/common/widgets/faction-icons-alpha_bmp/eldar_ico.png',   -- 24 x 24
        SmallIcon = '/mods/factiontemplate_w40k/textures/ui/common/faction_icon-sm/eldar_ico.png',                   -- 18 x 18
        LargeIcon = '/mods/factiontemplate_w40k/textures/ui/common/faction_icon-lg/eldar_ico.png',                   -- 60 x 60
    },
    {
        Key = 'necrons',
        DisplayName = "Necrons",
        FactionInUnitBp = 'Necrons',
        Category = 'NECRONS',
        CampaignFileDesignator = 'C',
        TooltipID = 'lob_necrons',
        SoundPrefix = 'UEF',
        TransmissionLogColor = 'ff2fbf4f',
        Icon      = '/mods/factiontemplate_w40k/textures/ui/common/widgets/faction-icons-alpha_bmp/necrons_ico.png',   -- 24 x 24
        SmallIcon = '/mods/factiontemplate_w40k/textures/ui/common/faction_icon-sm/necrons_ico.png',                   -- 18 x 18
        LargeIcon = '/mods/factiontemplate_w40k/textures/ui/common/faction_icon-lg/necrons_ico.png',                   -- 60 x 60
    },
    {
        Key = 'tyranids',
        DisplayName = "Tyranids",
        FactionInUnitBp = 'Tyranids',
        Category = 'TYRANIDS',
        CampaignFileDesignator = 'Y',
        TooltipID = 'lob_tyranids',
        SoundPrefix = 'UEF',
        TransmissionLogColor = 'ff9a2f5a',
        Icon      = '/mods/factiontemplate_w40k/textures/ui/common/widgets/faction-icons-alpha_bmp/tyranids_ico.png',   -- 24 x 24
        SmallIcon = '/mods/factiontemplate_w40k/textures/ui/common/faction_icon-sm/tyranids_ico.png',                   -- 18 x 18
        LargeIcon = '/mods/factiontemplate_w40k/textures/ui/common/faction_icon-lg/tyranids_ico.png',                   -- 60 x 60
    },
    {
        Key = 'chaos',
        DisplayName = "Chaos",
        FactionInUnitBp = 'Chaos',
        Category = 'CHAOS',
        CampaignFileDesignator = 'H',
        TooltipID = 'lob_chaos',
        SoundPrefix = 'UEF',
        TransmissionLogColor = 'ff8a1c1c',
        Icon      = '/mods/factiontemplate_w40k/textures/ui/common/widgets/faction-icons-alpha_bmp/chaos_ico.png',   -- 24 x 24
        SmallIcon = '/mods/factiontemplate_w40k/textures/ui/common/faction_icon-sm/chaos_ico.png',                   -- 18 x 18
        LargeIcon = '/mods/factiontemplate_w40k/textures/ui/common/faction_icon-lg/chaos_ico.png',                   -- 60 x 60
    },
}