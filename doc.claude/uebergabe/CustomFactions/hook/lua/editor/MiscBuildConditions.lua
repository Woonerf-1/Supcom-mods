-- Custom Factions: build condition by faction category instead of fixed index numbers.
-- LOUD only has FactionIndex(aiBrain, n1, n2, n3) (line 17). For builders of faction mods; LOUD itself
-- does not use the condition.
function IsFactionCat(aiBrain, FactionCategory1, FactionCategory2, FactionCategory3)
    local e = import('/mods/customfactions/lua/factionmap.lua').ByIndex(aiBrain:GetFactionIndex())
    local facCat = e and e.Category
    return facCat ~= nil and (facCat == FactionCategory1 or facCat == FactionCategory2 or facCat == FactionCategory3)
end
