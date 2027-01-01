-- Nomads: Capacitor in der Einheitenansicht, siehe doc.claude\mods\Nomads.md (Abschnitt Hooks).
-- statFuncs[6] (Schild) zeigt bei Capacitor-Einheiten nichts, neue statFuncs fuer den Capacitor (LOUD unitview.lua Z. 209-216,
-- Gruppen ueber LOUDGETN(statFuncs) Z. 682). Entfernt: zweite Anlage von controls.abilityBG (macht LOUD schon, Z. 700-710).
do

statFuncs[6] = function(info, bp)
    if not bp.Abilities.Capacitor and info.shieldRatio > 0 then
        return string.format('%d%%', math.floor(info.shieldRatio*100))
    else
        return false
    end
end
table.insert(statFuncs, function(info, bp)
    if bp.Abilities.Capacitor and info.shieldRatio > 0 then
        return string.format('%d%%', math.floor(info.shieldRatio*100))
    else
        return false
    end
end)

local oldUpdateWindow = UpdateWindow
function UpdateWindow(info)
    oldUpdateWindow(info)


    controls.capacitorBar:Hide()
    if info.blueprintId ~= 'unknown' then
        local bp = __blueprints[info.blueprintId]
        controls.shieldBar:Hide()
        if info.shieldRatio > 0 then
            if bp.Abilities.Capacitor then
                controls.capacitorBar:Show()
                controls.capacitorBar:SetValue(info.shieldRatio)
            else
                controls.shieldBar:Show()
                controls.shieldBar:SetValue(info.shieldRatio)
            end
        end
    end
end



-- Upgrade-Icons ueber der Einheitenansicht auch fuer andere Einheiten mit Upgrades (TODO Dringend 1, 2026-12-21),
-- z. B. Nova XNL0303, Transporter XNA0104 "Yoinker"/XNA0107. LOUD zeigt sie nur fuer COMMAND/SUBCOMMANDER:
-- LOUD\gamedata.entpackt\lua\lua\ui\game\unitview.lua Z. 614-641 (UpdateEnhancementIcons, aufgerufen Z. 611).
-- Gleicher Ablauf, nur die Kategorie-Bedingung ersetzt durch "Blueprint hat Enhancements".
-- eigene Importe: nicht auf die Locals des Originals verlassen (TODO "Widerspruch Hook-Locals")
local NomadsGetEnhancements = import('/lua/enhancementcommon.lua').GetEnhancements
local NomadsUIUtil = import('/lua/ui/uiutil.lua')
local NomadsLayoutHelpers = import('/lua/maui/layouthelpers.lua')
function UpdateEnhancementIcons(info)
    local GetEnhancements = NomadsGetEnhancements
    local UIUtil = NomadsUIUtil
    local LayoutHelpers = NomadsLayoutHelpers
    local GetEnhancementPrefix = import('/lua/ui/game/construction.lua').GetEnhancementPrefix
    local unit = info.userUnit
    local existingEnhancements
    if unit then
        existingEnhancements = GetEnhancements(unit:GetEntityId())
    end
    local bp = unit and unit:GetBlueprint()
    for slot, enhancement in controls.enhancements do
        local enhancementBp = bp and bp.Enhancements and existingEnhancements and existingEnhancements[slot]
            and bp.Enhancements[ existingEnhancements[slot] ]
        if not enhancementBp or not enhancementBp.Icon then
            enhancement:Hide()
        else
            local texture = GetEnhancementPrefix(bp.BlueprintId, enhancementBp.Icon) .. '_btn_up.dds'
            enhancement:Show()
            enhancement:SetTexture(UIUtil.UIFile(texture, true))
            LayoutHelpers.SetDimensions(enhancement, 30, 30)
        end
    end
end

local oldCreateUI = CreateUI
function CreateUI()
    oldCreateUI()
    controls.capacitorBar = StatusBar(controls.bg, 0, 1, false, false, nil, nil, true)


end

end
