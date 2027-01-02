-- Custom Factions: taunts of additional factions.
-- taunts is local in LOUD's taunt.lua (line 8); looked up as taunts[number] (line 81, 100, 114).
-- Numbers from FactionMap.TauntBlocks (same rule as hook\lua\AI\sorianutilities.lua).
do
    local FactionMap = import('/mods/customfactions/lua/factionmap.lua')
    if table.getn(taunts) ~= FactionMap.LOUD_TAUNT_COUNT then
        WARN('Custom Factions: LOUD has ' .. table.getn(taunts) .. ' taunts, FactionMap expects ' .. FactionMap.LOUD_TAUNT_COUNT .. ' (numbers of additional factions may collide)')
    end
    for index, block in FactionMap.TauntBlocks() do
        for i, entry in block.entries do
            local n = block.first + i - 1
            if taunts[n] then
                WARN('Custom Factions: taunt ' .. n .. ' already taken (' .. tostring(taunts[n].cue) .. '), faction ' .. index .. ' replaces it')
            end
            taunts[n] = entry
        end
    end
end
