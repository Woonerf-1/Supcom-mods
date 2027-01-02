-- append the factions to the faction list (game UI, loading screen, sim); same as hook_frontend\lua\factions.lua,
-- the game state does not see the front-end hooks

do
    for _, faction in import('/mods/factiontemplate_totalannihilation/lua/TemplateFactions.lua').Factions do
        if not FactionIndexMap[faction.Key] then
            table.insert(Factions, faction)
            FactionIndexMap[faction.Key] = table.getn(Factions)
            FactionDesToKey[faction.CampaignFileDesignator] = faction.Key
        end
    end
end
