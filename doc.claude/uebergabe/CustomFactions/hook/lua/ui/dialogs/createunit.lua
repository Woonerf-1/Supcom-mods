-- Custom Factions: faction filter of the create-unit dialog for additional factions.
-- LOUD keeps the filters local in lua/ui/dialogs/createunit.lua (nameFilters line 105, faction = entry 2, choices
-- from line 120, one per faction by category). Every additional faction with a Category gets an entry.
do
    for _, e in import('/mods/customfactions/lua/factionmap.lua').Additional() do
        if e.Category then
            local category = e.Category
            table.insert(nameFilters[2].choices, {
                title = LOC(e.Entry.DisplayName or e.Key),
                key = e.Key,
                sortFunc = function(unitID)
                    return table.find(__blueprints[unitID].Categories, category)
                end,
            })
        end
    end
end
