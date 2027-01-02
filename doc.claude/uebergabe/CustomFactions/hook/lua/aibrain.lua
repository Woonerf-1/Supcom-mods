-- Custom Factions: pre-built units for additional factions.
-- LOUD pre-builds only for the indices 1-4 (lua/aibrain.lua OnSpawnPreBuiltUnits from line 1005, lists line 1077-1101).
-- Field PreBuildUnits = { MassExtractors = {ids}, Regular = {ids} } in the faction entry. Only without
-- multoverride, like LOUD's own pre-built units.

local CFOldAIBrain = AIBrain

AIBrain = Class(CFOldAIBrain) {

    OnSpawnPreBuiltUnits = function(self, multoverride)
        CFOldAIBrain.OnSpawnPreBuiltUnits(self, multoverride)

        if multoverride then return end

        local e = import('/mods/customfactions/lua/factionmap.lua').ByIndex(self.FactionIndex or self:GetFactionIndex())
        local pre = e and not e.Standard and e.Entry.PreBuildUnits
        if not pre then return end

        local posX, posY = self:GetArmyStartPos()

        for _, id in pre.MassExtractors or {} do
            local unit = self:CreateResourceBuildingNearest(id, posX, posY)
            if unit ~= nil and unit:GetBlueprint().Physics.FlattenSkirt then
                unit:CreateTarmac(true, true, true, false, false)
            end
        end

        for _, id in pre.Regular or {} do
            local unit = self:CreateUnitNearSpot(id, posX, posY)
            if unit ~= nil and unit:GetBlueprint().Physics.FlattenSkirt then
                unit:CreateTarmac(true, true, true, false, false)
            end
        end
    end,
}
