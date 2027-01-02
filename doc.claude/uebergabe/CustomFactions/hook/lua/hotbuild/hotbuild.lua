-- Custom Factions: build templates by hotbuild key across factions. Doc: doc.claude\mods\CustomFactions.md 5.1.
-- LOUD's buildActionTemplate (lua.scd, lua/hotbuild/hotbuild.lua line 452-599, checked against 2026-12-06) word for
-- word; the only change is in ConvertID: prefixes from the mapping list (lua\FactionMap.lua), a faction without
-- prefixes gives 'not convertible' instead of a Lua error (LOUD: for ... in nil, line 486).
-- Counterpart of hook\lua\ui\game\construction.lua. The hook uses the locals of hotbuild.lua (the engine
-- compiles the original and its hooks as one chunk). Compare with the original after every LOUD update.
function buildActionTemplate(modifier)

    local options = Prefs.GetFromCurrentProfile('options')
  
    -- Reset everything that could be fading or running  
    hideCycleMap()

    -- find all avaiable templates
    local effectiveTemplates = {}
    local effectiveIcons = {}
    local allTemplates = Templates.GetTemplates()

    if (not allTemplates) or table.empty(allTemplates) then
        return
    end
  
    local selection = GetSelectedUnits()
    local availableOrders,  availableToggles, buildableCategories = GetUnitCommandData(selection)
    local buildableUnits = EntityCategoryGetUnitList(buildableCategories)
  
    --Allow all races to build other races templates
    local currentFaction = selection[1]:GetBlueprint().General.FactionName
  
    if options.gui_all_race_templates != 0 and currentFaction then

        local function ConvertID(BPID)
    
            -- Custom Factions: prefixes from the mapping list (FactionMap: LOUD's values for the four
            -- LOUD factions, HotbuildPrefixes or BuildingPrefixes for others). A faction without
            -- prefixes -> not convertible instead of a Lua error.
            local fm = import('/mods/customfactions/lua/factionmap.lua').ByUnitName(currentFaction)
            local prefixes = fm and fm.HotbuildPrefixes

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
    
    for templateIndex, template in allTemplates do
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
        table.insert(effectiveTemplates, template)
		table.insert(effectiveIcons, template.icon)
      end
    end
  else
    for templateIndex, template in allTemplates do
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
        table.insert(effectiveTemplates, template)
		table.insert(effectiveIcons, template.icon)
      end
    end
  end
  
  local maxPos = table.getsize(effectiveTemplates)
  if (maxPos == 0) then
    return
  end
  
  -- Check if the selection/key has changed
  if ((cycleLastName == '_templates') and (cycleLastMaxPos == maxPos)) then
    cyclePos = cyclePos + 1
    if(cyclePos > maxPos) then
      cyclePos = 1
    end
  else
    initCycleButtons(effectiveIcons)
    cyclePos = 1
    cycleLastName = '_templates'
    cycleLastMaxPos = maxPos
  end
  
  
  if (options.hotbuild_cycle_preview == 1) then
    -- Highlight the active button
    for i, button in cycleButtons do
      if (i == cyclePos) then
        button:SetAlpha(1, true)
      else
        button:SetAlpha(0.4, true)
      end
    end
  
    cycleMap:Show()
    -- Start the fading thread  
    cycleThread = ForkThread(function()
		stayTime = options.hotbuild_cycle_reset_time / 2000.0;
		local fadeTime = options.hotbuild_cycle_reset_time / 2000.0;
		
        WaitSeconds(stayTime)
        if (not cycleMap:IsHidden()) then
          Effect.FadeOut(cycleMap, fadeTime, 0.6, 0.1)
        end
        WaitSeconds(fadeTime)
        cyclePos = 0
      end)
  else
      cycleThread = ForkThread(function()
		WaitSeconds(options.hotbuild_cycle_reset_time / 1000.0);
        cyclePos = 0
      end)
  end
    
  local template = effectiveTemplates[cyclePos]
  local cmd = template.templateData[3][1]

  -- LOG("BAT cmd: " .. cmd .. " tplD: " .. repr(template.templateData))

  ClearBuildTemplates()
  CommandMode.StartCommandMode("build", {name = cmd})
  SetActiveBuildTemplate(template.templateData)

end
