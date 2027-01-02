-- Custom Factions: faction-neutral conversion of build templates.
-- Hook on /lua/ui/game/construction.lua (game UI). Replaces OnSelection by LOUD's version
-- (LOUD lua.scd, lua/ui/game/construction.lua line 3005-3351, checked against 2026-12-06) with ONE change:
-- the prefixes in ConvertID come from the mapping list (lua\FactionMap.lua); a faction without
-- prefixes gives 'not convertible' instead of a Lua error. Compare with the original after every LOUD update.
-- At the end: GetEnhancementPrefix / GetEnhancementTextures through the mapping list (upgrade icons).
-- The engine compiles the original and its hooks as one chunk, so the hook uses the locals of construction.lua.

function OnSelection(buildableCategories, selection, isOldSelection)

    if table.empty(selection) then
        allFactories = false
    else    
        allFactories = true
        
        for i,v in selection do
            if not v:IsInCategory('FACTORY') then
                allFactories = false
                break
            end
        end
    end    

    if table.getsize(selection) > 0 then

        capturingKeys = false

        -- Sorting down units - get all the units
        local buildableUnits = EntityCategoryGetUnitList(buildableCategories)

        if not isOldSelection then
            previousTabSet = nil
            previousTabSize = nil
            activeTab = nil
            ClearSessionExtraSelectList()
        end

        sortedOptions = {}
        UnitViewDetail.Hide()

		-- this is where the category CONSTRUCTIONSORTDOWN comes into play
		-- it's intended to have an item appear one tier down from it's TECH level
		-- this is useful for factories - since they appear as upgrades - but not
		-- so good for engineers as the higher tier unit appears one tier down - can't think of which way to go here
		-- if I knew what kind of unit was doing the selection, I could code around it - let's try this

		-- default this behavior to off
		local do_sortdown = false

		-- turn it on for factories
		for _, v in selection do
			if v:IsInCategory('FACTORY') then
				do_sortdown = true
				break
			end
		end

		local sortDowns = false

		if do_sortdown then
			sortDowns = EntityCategoryFilterDown(categories.CONSTRUCTIONSORTDOWN, buildableUnits)
		end

		-- modded to function if no units have the CONSTRUCTIONSORTDOWN category or have it behave differently between engineers and factories if they do
		if sortDowns then
			sortedOptions.t1 = EntityCategoryFilterDown(categories.TECH1 - categories.CONSTRUCTIONSORTDOWN, buildableUnits)
			sortedOptions.t2 = EntityCategoryFilterDown(categories.TECH2 - categories.CONSTRUCTIONSORTDOWN, buildableUnits)
			sortedOptions.t3 = EntityCategoryFilterDown(categories.TECH3 - categories.CONSTRUCTIONSORTDOWN, buildableUnits)
			sortedOptions.t4 = EntityCategoryFilterDown(categories.EXPERIMENTAL - categories.CONSTRUCTIONSORTDOWN, buildableUnits)

			-- now add the CONSTRUCTIONSORTDOWN units to the tier below
			for _, unit in sortDowns do
				if EntityCategoryContains(categories.EXPERIMENTAL, unit) then
					LOUDINSERT(sortedOptions.t3, unit)
				elseif EntityCategoryContains(categories.TECH3, unit) then
					LOUDINSERT(sortedOptions.t2, unit)
				elseif EntityCategoryContains(categories.TECH2, unit) then
					LOUDINSERT(sortedOptions.t1, unit)
				end
			end
		else
			-- if an engineer or no CONSTRUCTIONSORTDOWN categories
			sortedOptions.t1 = EntityCategoryFilterDown(categories.TECH1, buildableUnits)
			sortedOptions.t2 = EntityCategoryFilterDown(categories.TECH2, buildableUnits)
			sortedOptions.t3 = EntityCategoryFilterDown(categories.TECH3, buildableUnits)
			sortedOptions.t4 = EntityCategoryFilterDown(categories.EXPERIMENTAL, buildableUnits)
		end

        if buildableUnits[1] then
        
            controls.constructionTab:Enable()
            
        else
        
            controls.constructionTab:Disable()
            
            if BuildMode.IsInBuildMode() then
                BuildMode.ToggleBuildMode()    
            end
            
        end

        sortedOptions.selection = selection
        controls.selectionTab:Enable()

        local allSameUnit = true
        local bpID = false
        local allMobile = true

		-- decide if all mobile, all same unit, and bpID if it is
        for i, v in selection do

            if allMobile and not v:IsInCategory('MOBILE') then

                allMobile = false
            end

            if allSameUnit and bpID and bpID != v:GetBlueprint().BlueprintId then

                allSameUnit = false

            else

                bpID = v:GetBlueprint().BlueprintId
            end

            if not allMobile and not allSameUnit then
                break
            end
        end

        -- turn on enhancement tab if it has enhancement and all same unit
		-- this permits multiple units to enhance at once
		if allSameUnit and selection[1]:GetBlueprint().Enhancements then

            controls.enhancementTab:Enable()

        else

            controls.enhancementTab:Disable()
        end

		-- see if there are any building templates
        local templates = Templates.GetTemplates()

        if allMobile and templates and table.getsize(templates) > 0 then

            sortedOptions.templates = {}

            for templateIndex, template in templates do

                local valid = true

                for _, entry in template.templateData do
                    if type(entry) == 'table' then
                        if not table.find(buildableUnits, entry[1]) then
                            valid = false
                            break
                        end
                    end
                end

                if valid then
                    template.templateID = templateIndex
                    LOUDINSERT(sortedOptions.templates, template)
                end
            end
        end

        if LOUDGETN(selection) == 1 then

            currentCommandQueue = SetCurrentFactoryForQueueDisplay(selection[1])

        else
            currentCommandQueue = {}
            ClearCurrentFactoryForQueueDisplay()
        end

		-- Allow all races to build other races templates
		-- by trying to replace unit prefixes - doesn't handle
		-- much but the stock units
        local buildableUnits = EntityCategoryGetUnitList(buildableCategories)

        if allMobile and templates and table.getsize(templates) > 0 then

			local currentFaction = selection[1]:GetBlueprint().General.FactionName

			if currentFaction then

	            sortedOptions.templates = {}

				local function ConvertID(BPID)

					-- Custom Factions: prefixes from the mapping list (FactionMap: LOUD's values for the four
					-- LOUD factions, field BuildingPrefixes for others). A faction without prefixes -> not
					-- convertible instead of a Lua error.
					local fm = import('/mods/customfactions/lua/factionmap.lua').ByUnitName(currentFaction)
					local prefixes = fm and fm.BuildingPrefixes

					if not prefixes or table.getn(prefixes) == 0 then
						return false
					end

					for i, prefix in prefixes do

						if table.find(buildableUnits, string.gsub(BPID, "(%a+)(%d+)", prefix .. "%2")) then

							return string.gsub(BPID, "(%a+)(%d+)", prefix .. "%2")

						end
					end

					return false

				end

	            for templateIndex, template in templates do

	                local valid = true
					local converted = false

	                for _, entry in template.templateData do

	                    if type(entry) == 'table' then

	                        if not table.find(buildableUnits, entry[1]) then

								entry[1] = ConvertID(entry[1])

								converted = true

		                        if not table.find(buildableUnits, entry[1]) then
									valid = false
		                            break
								end
	                        end
	                    end
	                end

	                if valid then

						if converted then
							template.icon = ConvertID(template.icon)
	                    end

						template.templateID = templateIndex

	                    table.insert(sortedOptions.templates, template)

					end
                end
            end
		end

		--refresh the construction tab to show any new available templates
		if not isOldSelection then

            if not controls.constructionTab:IsDisabled() then
                controls.constructionTab:SetCheck(true)
            else
                controls.selectionTab:SetCheck(true)
            end

        elseif controls.constructionTab:IsChecked() then

            controls.constructionTab:SetCheck(true)

        elseif controls.enhancementTab:IsChecked() then

            controls.enhancementTab:SetCheck(true)

        else

            controls.selectionTab:SetCheck(true)

        end

		prevSelection = selection
		prevBuildCategories = buildableCategories
		prevBuildables = buildableUnits
		import(UIUtil.GetLayoutFilename('construction')).OnSelection(false)

		controls.constructionGroup:Show()
		controls.choices:CalcVisible()
		controls.secondaryChoices:CalcVisible()

    else

        if BuildMode.IsInBuildMode() then
            BuildMode.ToggleBuildMode()
        end

        currentCommandQueue = {}
        ClearCurrentFactoryForQueueDisplay()
        import(UIUtil.GetLayoutFilename('construction')).OnSelection(true)

	end

    if allFactories then

        sortedOptions.templates = {}

        local templates = TemplatesFactory.GetTemplates()

        if templates and not table.empty(templates) then

            local buildableUnits = EntityCategoryGetUnitList(buildableCategories)

            for templateIndex, template in ipairs(templates) do

                local valid = true

                for index, entry in ipairs(template.templateData) do

                    if not table.find(buildableUnits, entry.id) then
                        
                        valid = false

                        -- allow templates containing factory upgrades & higher tech units
                        if index > 1 then
                            
                            for i = index - 1, 1, -1 do
                                
                                local blueprint = __blueprints[template.templateData[i].id]

                                if blueprint.General.UpgradesFrom ~= 'none' then
                                    -- previous entry is a (valid) upgrade
                                    valid = true
                                    break
                                end
                            end
                        end

                        break
                    end
                end

                if valid then
                    template.templateID = templateIndex
                    table.insert(sortedOptions.templates, template)
                end
            end
        end

        -- templates tab enable & refresh
        local templatesTab = GetTabByID('templates')

        if templatesTab then
               
            templatesTab:Enable()

            if templatesTab:IsChecked() then
                templatesTab:SetCheck(true)
            end
        end
    end    

end

-- ====================================================================================================================
-- Custom Factions: upgrade icons through the mapping list (lua\FactionMap.lua).
-- LOUD (construction.lua line 505-644, 2026-12-06) takes the faction from the 2nd character of the unit id
-- (a/e/r/s -> icon folder and BlackOps suffix A/U/C/S). Here folder and suffix come from FactionMap.ForUnitId:
-- the same result for every unit of the four LOUD factions, for additional factions their EnhancementIconDir and
-- IconSuffix (whatever the id letter). Otherwise word for word LOUD. Compare with the original after every LOUD update.
-- ====================================================================================================================

-- module function, not local: construction.lua already has many top-level locals (Lua 5.0: at most 200)
function CF_EnhancementFaction(unitID)
    local e = import('/mods/customfactions/lua/factionmap.lua').ForUnitId(unitID)
    if e then
        return e.EnhancementIconDir or '', e.IconSuffix
    end
    return '', nil
end

function GetEnhancementPrefix(unitID, iconID)

    local factionPrefix, suffix = CF_EnhancementFaction(unitID)

    local prefix = '/game/' .. factionPrefix .. iconID

	local EXunitID = unitID

	if BlackopsIcons.EXUpgradeIconTableOverwrites(EXunitID) and DiskGetFileInfo(BlackopsIcons.EXUpgradeIconTableOverwrites(EXunitID)..iconID..'_btn_up.dds') then

		prefix = BlackopsIcons.EXUpgradeIconTableOverwrites(EXunitID)..iconID

	elseif suffix and BlackopsIcons.EXUpgradeIconTableScan(iconID..suffix) then

		prefix = BlackopsIcons.EXUpgradeIconTableScan(iconID..suffix)..iconID

	elseif DiskGetFileInfo('/textures/ui/common'..prefix..'_btn_up.dds') then

		prefix = '/textures/ui/common'..prefix

	else

		if not BlackopsIcons.EXNoIconLogSpamControl[string.upper(iconID)] then
			WARN('Blackops Icon Mod: Upgrade Icon Not Found ENHANCEMENT PREFIX - '..iconID.." prefix "..repr(prefix) )
			BlackopsIcons.EXNoIconLogSpamControl[string.upper(iconID)] = iconID
		end

	end

    return prefix
end

function GetEnhancementTextures(unitID, iconID)

    local factionPrefix, suffix = CF_EnhancementFaction(unitID)

    local prefix = '/game/' .. factionPrefix .. iconID

	local EXunitID = unitID

	if BlackopsIcons.EXUpgradeIconTableOverwrites(EXunitID) and DiskGetFileInfo(BlackopsIcons.EXUpgradeIconTableOverwrites(EXunitID)..iconID..'_btn_up.dds') then

		prefix = BlackopsIcons.EXUpgradeIconTableOverwrites(EXunitID)..iconID

		return prefix..'_btn_up.dds', prefix..'_btn_down.dds', prefix..'_btn_over.dds', prefix..'_btn_up.dds', prefix..'_btn_sel.dds'

	elseif suffix and BlackopsIcons.EXUpgradeIconTableScan(iconID..suffix) then

		prefix = BlackopsIcons.EXUpgradeIconTableScan(iconID..suffix)..iconID

		return prefix..'_btn_up.dds', prefix..'_btn_down.dds', prefix..'_btn_over.dds',	prefix..'_btn_up.dds', prefix..'_btn_sel.dds'

	elseif DiskGetFileInfo('/textures/ui/common'..prefix..'_btn_up.dds') then

		return UIUtil.UIFile(prefix..'_btn_up.dds'),UIUtil.UIFile(prefix..'_btn_down.dds'),UIUtil.UIFile(prefix..'_btn_over.dds'),UIUtil.UIFile(prefix..'_btn_up.dds'),UIUtil.UIFile(prefix..'_btn_sel.dds')

	else

		if not BlackopsIcons.EXNoIconLogSpamControl[string.upper(iconID)] then
			WARN('Blackops Icon Mod: Upgrade Icon Not Found ENHANCEMENT TEXTURE - '..iconID)
			BlackopsIcons.EXNoIconLogSpamControl[string.upper(iconID)] = iconID
		end

		return UIUtil.UIFile(prefix..'_btn_up.dds'),UIUtil.UIFile(prefix..'_btn_down.dds'),UIUtil.UIFile(prefix..'_btn_over.dds'),UIUtil.UIFile(prefix..'_btn_up.dds'),UIUtil.UIFile(prefix..'_btn_sel.dds')

	end

end