-- append the factions of this mod to the faction list (main menu, lobby)
-- A playable faction needs the same file as hook\lua\factions.lua (game UI, loading screen, sim).

do
    for _, faction in import('/mods/factiontemplate_empty/lua/TemplateFactions.lua').Factions do   -- <your mod folder>
        if not FactionIndexMap[faction.Key] then
            table.insert(Factions, faction)
            FactionIndexMap[faction.Key] = table.getn(Factions)
            FactionDesToKey[faction.CampaignFileDesignator] = faction.Key
        end
    end
end
