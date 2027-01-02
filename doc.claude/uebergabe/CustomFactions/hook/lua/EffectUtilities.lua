-- Custom Factions: adjacency beam per faction.
-- LOUD's CreateAdjacencyBeams (lua.scd, lua/EffectUtilities.lua from line 1559, checked against 2026-12-06)
-- word for word; the only change: additional factions take the beam from the field AdjacencyBeam of their entry
-- (found through the mapping list, General.FactionName); Cybran and factions without the field keep LOUD's default.
-- Compare with the original after every LOUD update.
function CreateAdjacencyBeams( unit, adjacentUnit, BeamBagInfo )

	local LOUDINSERT = LOUDINSERT
    local LOUDATTACHBEAMENTITY = LOUDATTACHBEAMENTITY

    local TrashAdd = TrashAdd
    local info
    
    if BeamBagInfo then
        info = BeamBagInfo
    else
        info = { Unit = adjacentUnit.EntityID, Trash = TrashBag(), }
    end
    
    local army = unit.Army
    local faction = __blueprints[unit.BlueprintID].General.FactionName

    -- Determine which effects we will be using	-- default to Cybran
    local beamEffect = '/effects/emitters/adjacency_cybran_beam_01_emit.bp'

    if faction == 'Aeon' then
    
        beamEffect = '/effects/emitters/adjacency_aeon_beam_01_emit.bp'
		
    elseif faction == 'UEF' then
    
        beamEffect = '/effects/emitters/adjacency_uef_beam_01_emit.bp'	

    else

        -- Custom Factions: beam from the faction entry (field AdjacencyBeam), else LOUD's Cybran default
        local e = import('/mods/customfactions/lua/factionmap.lua').ByUnitName(faction)
        if e and not e.Standard and e.Entry.AdjacencyBeam then
            beamEffect = e.Entry.AdjacencyBeam
        end

    end    

    if beamEffect then

        if ScenarioInfo.UnitDialog then
            LOG("*AI DEBUG UNIT "..GetAIBrain(unit).Nickname.." "..unit.EntityID.." "..unit.BlueprintID.." CreateAdjacencyBeam to "..adjacentUnit.EntityID.." "..adjacentUnit.BlueprintID.." on tick "..GetGameTick().." info is "..repr(info) )
        end
    
        local beam = LOUDATTACHBEAMENTITY( unit, -1, adjacentUnit, -1, army, beamEffect )
        
        info.Beam = beam
        
        TrashAdd( info.Trash, beam )
        TrashAdd( unit.Trash, beam )

    end

    if not BeamBagInfo then
        LOUDINSERT( unit.AdjacencyBeamsBag, info)
    end

end

