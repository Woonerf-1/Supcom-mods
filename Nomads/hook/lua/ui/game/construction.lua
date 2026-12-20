-- Nomads-Hook auf /lua/ui/game/construction.lua
--
-- Problem: OnSelection wandelt Bau-Vorlagen anderer Fraktionen ueber eine feste Praefix-Tabelle um
-- (LOUD\gamedata\lua\lua\ui\game\construction.lua Z. 3183-3198, lokale Funktion ConvertID). Die Tabelle
-- kennt nur AEON/UEF/CYBRAN/SERAPHIM. Mit einem Nomads-Ingenieur in der Auswahl ist
-- prefixes['NOMADS'] nil -> "attempt to loop over field `?' (a nil value)" und OnSelection bricht ab;
-- dadurch wird die Bauleiste nicht fertig aufgebaut.
--
-- Loesung: waehrend des Aufrufs FactionName einer unbekannten Fraktion voruebergehend auf 'UEF' setzen.
-- Eigene Nomads-Vorlagen bleiben gueltig (sie werden ohne Umwandlung gefunden), fremde Vorlagen
-- werden nur nicht umgewandelt. FactionName wird in OnSelection sonst nicht gelesen (Z. 3183 ist die
-- einzige Stelle). Danach wird der Wert immer zurueckgesetzt, auch bei einem Fehler.

local NomadsKnownTemplateFactions = { AEON = true, UEF = true, CYBRAN = true, SERAPHIM = true }

local NomadsOriginalOnSelection = OnSelection

function OnSelection(buildableCategories, selection, isOldSelection)
    local general
    local oldFaction
    if selection and selection[1] then
        local bp = selection[1]:GetBlueprint()
        general = bp and bp.General
        oldFaction = general and general.FactionName
        if oldFaction and not NomadsKnownTemplateFactions[string.upper(oldFaction)] then
            general.FactionName = 'UEF'
        else
            general = nil
        end
    end

    local ok, err = pcall(NomadsOriginalOnSelection, buildableCategories, selection, isOldSelection)

    if general then
        general.FactionName = oldFaction
    end

    if not ok then
        error(err, 0)
    end
end
