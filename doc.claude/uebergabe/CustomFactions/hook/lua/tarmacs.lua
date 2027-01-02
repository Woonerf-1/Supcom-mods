-- Custom Factions: tarmacs for factions LOUD does not know.
-- LOUD takes the faction index from the 2nd character of the unit id (lua/defaultunits.lua line 585-587, local table
-- {e=1, a=2, r=3, s=4}); for any other character it is nil, and TarmacTable[nil][...] fails (tarmacs.lua line 71).
-- Unknown faction -> no terrain suffix (LOUD's own fallback ''). Unchanged for the LOUD factions.
function GetTarmacType(factionIdx, terrainType, tarmacLayer)
    local t = TarmacTable[factionIdx]
    return (t and t[terrainType]) or ''
end
