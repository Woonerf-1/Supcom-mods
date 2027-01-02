-- Custom Factions: AI taunts of additional factions.
-- AITaunts is local in LOUD's sorianutilities.lua (line 27) and is read with aiBrain.FactionIndex (line 86-97).
-- Numbers from FactionMap.TauntBlocks (same rule as hook\lua\ui\game\taunt.lua). An additional faction without
-- taunts of its own gets the list of index 1 (otherwise AIRandomizeTaunt line 89 fails on nil).
do
    local FactionMap = import('/mods/customfactions/lua/factionmap.lua')
    local blocks = FactionMap.TauntBlocks()
    for _, e in FactionMap.Additional() do
        if not AITaunts[e.Index] then
            local block = blocks[e.Index]
            if block and table.getn(block.entries) > 0 then
                local numbers = {}
                for i = 1, table.getn(block.entries) do
                    table.insert(numbers, block.first + i - 1)
                end
                AITaunts[e.Index] = numbers
            else
                AITaunts[e.Index] = AITaunts[1]
            end
        end
    end
end
