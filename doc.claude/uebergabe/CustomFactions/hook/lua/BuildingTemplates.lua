-- Custom Factions: AI building templates for additional factions.
-- LOUD keeps BuildingTemplates (line 7) and RebuildStructuresTemplate (line 435) per faction index 1-4.
-- Field BuildingTemplatesFile in the faction entry: file with BuildingTemplates (and optional RebuildStructuresTemplate).
do
    for _, e in import('/mods/customfactions/lua/factionmap.lua').Additional() do
        local file = e.Entry.BuildingTemplatesFile
        if file then
            local ok, data = pcall(import, file)
            if ok and data.BuildingTemplates then
                BuildingTemplates[e.Index] = data.BuildingTemplates
                RebuildStructuresTemplate[e.Index] = data.RebuildStructuresTemplate or {}
            else
                WARN('Custom Factions: BuildingTemplatesFile of faction ' .. tostring(e.Key) .. ': ' .. tostring(ok and 'no BuildingTemplates' or data))
            end
        end
    end
end
