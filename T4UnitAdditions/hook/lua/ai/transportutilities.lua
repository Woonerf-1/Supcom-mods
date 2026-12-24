-- ============================================================================
-- T4UnitAdditions: KI verlaedt T4-Landeinheiten mit der Acclamator (MKT0409)
--
-- Hook auf LOUD\gamedata.entpackt\lua\lua\AI\Transportutilities.lua
-- (Paul, 2026-12-24: "KI-Transport bauen").
--
-- Warum ein eigener Weg statt LOUDs Planung:
--   GetTransports (Z. 342-367) zaehlt Plaetze nur fuer TransportClass 1-3;
--   UseTransports (Z. 1709-1840) verteilt ebenfalls nur auf Small/Medium/Large.
--   Unsere T4 haben TransportClass 4 (doc.claude\mods\T4UnitAdditions.md 11.6).
--   Beide Funktionen umzubauen hiesse rund 1400 Zeilen LOUD-Code zu kopieren.
--   Stattdessen: eine Gruppe, die NUR aus TransportClass-4-Einheiten besteht,
--   bekommt je Einheit eine eigene Acclamator. Alles andere laeuft unveraendert
--   durch LOUDs SendPlatoonWithTransportsLOUD.
--
-- Wer ruft das auf: LandForceAILOUD und AmphibForceAILOUD
--   (LOUD\gamedata.entpackt\lua\lua\platoon.lua Z. 9359, 9504, 9901, 10024) -
--   die Plaene der T4-Gruppen 'T4ExperimentalGroup' / '...Amphibious'
--   (lua\AI\PlatoonTemplates\Loud_AI_Formation_Platoons.lua Z. 526-570).
--   LOUD selbst bricht fuer Land-Gruppen mit Experimentals sofort ab
--   (Transportutilities.lua Z. 1281-1290) - dieser Hook greift davor.
--
-- Die Acclamator kommt ueber die Kategorie TRANSPORTFOCUS in LOUDs
-- TransportPool (AirUnit.OnCreate, lua\defaultunits.lua Z. 4125-4163 ->
-- AssignTransportToPool). Sie hat EINEN Andockpunkt ('Attachpoint' im Mesh)
-- und Class4AttachSize = 1 -> eine T4 je Acclamator.
--
-- Rueckgabe wie das Original: true = transportiert, false = nicht.
--
-- UNGEPRUEFT: alles im Spiel. TODO.md T4UnitAdditions "KI-T4-Transport".
-- ============================================================================

local T4A_OriginalSend = SendPlatoonWithTransportsLOUD

local T4A_ACCLAMATOR = 'mkt0409'

-- Wartezeiten in Ticks (10 Ticks = 1 Sekunde)
local T4A_LOAD_TIMEOUT   = 900     -- 90 s zum Aufnehmen
local T4A_TRAVEL_TIMEOUT = 3000    -- 300 s Flug
local T4A_UNLOAD_TIMEOUT = 600     -- 60 s zum Absetzen
local T4A_MAX_RANGE      = 1000    -- Acclamator weiter weg wird nicht geholt

local function T4A_IsHugeUnit(u)
    return u and not u.Dead and u.TransportClass == 4
end

-- Freie Acclamators aus dem TransportPool, nach Entfernung sortiert
local function T4A_FindAcclamators(aiBrain, position)

    local pool = aiBrain.TransportPool

    if not pool or not PlatoonExists(aiBrain, pool) then
        return {}
    end

    local list = {}

    for _, t in GetPlatoonUnits(pool) do

        if t and not t.Dead and t.BlueprintID == T4A_ACCLAMATOR
           and not IsBeingBuilt(t) and not t.InUse and not t.Assigning then

            local pos = GetPosition(t)
            local d = VDist2(pos[1], pos[3], position[1], position[3])

            if d <= T4A_MAX_RANGE then
                LOUDINSERT(list, { Unit = t, Distance = d })
            end
        end
    end

    LOUDSORT(list, function(a, b) return a.Distance < b.Distance end)

    return list
end

-- Wartet, bis pruef() wahr ist oder die Zeit abgelaufen ist
local function T4A_WaitFor(pruef, ticks)

    local waited = 0

    while waited < ticks do

        if pruef() then
            return true
        end

        WaitTicks(10)
        waited = waited + 10
    end

    return pruef()
end

local function T4A_Send(self, aiBrain, destination, attempts)

    local dialog = "*AI DEBUG "..aiBrain.Nickname.." "..tostring(self.BuilderName).." T4Transport"

    local units = {}

    for _, u in GetPlatoonUnits(self) do
        if u and not u.Dead then
            LOUDINSERT(units, u)
        end
    end

    -- 1. Acclamators sammeln, mehrere Versuche wie das Original (12 s Abstand)
    local carriers = {}

    for versuch = 1, (attempts or 1) do

        if not PlatoonExists(aiBrain, self) then
            return false
        end

        local position = GetPlatoonPosition(self)

        if position then

            local found = T4A_FindAcclamators(aiBrain, position)

            if LOUDGETN(found) >= LOUDGETN(units) then

                for i = 1, LOUDGETN(units) do
                    carriers[i] = found[i].Unit
                end

                break
            end
        end

        if versuch < (attempts or 1) then
            WaitTicks(120)
        end
    end

    if not carriers[1] then
        LOG(dialog.." keine "..LOUDGETN(units).." freien Acclamators")
        return false
    end

    -- 2. reservieren; in eine eigene Plattform, damit LOUDs Pool-Pruefung
    --    (CheckTransportPool) sie nicht zurueckholt
    for _, t in carriers do
        t.InUse = true
        t.Assigning = nil
    end

    -- wie LOUDs eigene Transportplattform (Transportutilities.lua Z. 812-817)
    local ident = Random(10000, 99999)
    local tplatoon = aiBrain:MakePlatoon('T4TransportPlatoon '..tostring(ident), 'none')
    tplatoon.PlanName       = 'T4TransportUnits '..tostring(ident)
    tplatoon.BuilderName    = 'T4 Load and Transport '..tostring(ident)
    tplatoon.UsingTransport = true      -- nicht in Zusammenfuehrungen pruefen
    AssignUnitsToPlatoon(aiBrain, tplatoon, carriers, 'Support', 'none')

    self.UsingTransport = true

    local function Abbruch(grund)

        LOG(dialog.." abgebrochen: "..grund)

        local lebend = {}

        for _, t in carriers do
            if not t.Dead then
                LOUDINSERT(lebend, t)
            end
        end

        if lebend[1] then
            ForkTo(ReturnTransportsToPool, aiBrain, lebend, true)
        end

        self.UsingTransport = false

        return false
    end

    -- 3. aufnehmen: je T4 eine Acclamator
    for i, u in units do
        IssueClearCommands({ u, carriers[i] })
        IssueTransportLoad({ u }, carriers[i])
    end

    local geladen = T4A_WaitFor(function()
        for i, u in units do
            if not u.Dead and not carriers[i].Dead and not IsUnitState(u, 'Attached') then
                return false
            end
        end
        return true
    end, T4A_LOAD_TIMEOUT)

    if not geladen or not PlatoonExists(aiBrain, self) then
        -- Teilweise verladene T4 wieder absetzen
        for i, u in units do
            if not carriers[i].Dead and IsUnitState(u, 'Attached') then
                IssueTransportUnload({ carriers[i] }, GetPosition(carriers[i]))
            end
        end
        return Abbruch("Aufnehmen nicht fertig")
    end

    -- 4. fliegen
    local flieger = {}

    for _, t in carriers do
        if not t.Dead then
            LOUDINSERT(flieger, t)
        end
    end

    if not flieger[1] then
        return Abbruch("alle Acclamators tot")
    end

    IssueClearCommands(flieger)
    IssueMove(flieger, destination)

    T4A_WaitFor(function()
        for _, t in flieger do
            if not t.Dead then
                local p = GetPosition(t)
                if VDist2(p[1], p[3], destination[1], destination[3]) > 40 then
                    return false
                end
            end
        end
        return true
    end, T4A_TRAVEL_TIMEOUT)

    -- 5. absetzen - auch nach Zeitablauf, dann eben dort, wo sie sind
    for _, t in flieger do
        if not t.Dead then
            IssueClearCommands({ t })
            IssueTransportUnload({ t }, destination)
        end
    end

    T4A_WaitFor(function()
        for _, u in units do
            if not u.Dead and IsUnitState(u, 'Attached') then
                return false
            end
        end
        return true
    end, T4A_UNLOAD_TIMEOUT)

    -- 6. zurueck in den Pool (OnTransportDetach aus AssignTransportToPool
    --    erledigt das ebenfalls; doppelt schadet nicht, ReturnTransportsToPool
    --    prueft den Zustand)
    local lebend = {}

    for _, t in flieger do
        if not t.Dead then
            LOUDINSERT(lebend, t)
        end
    end

    if lebend[1] then
        ForkTo(ReturnTransportsToPool, aiBrain, lebend, true)
    end

    self.UsingTransport = false

    LOG(dialog.." "..LOUDGETN(units).." T4 abgesetzt bei "..repr(destination))

    return true
end

function SendPlatoonWithTransportsLOUD(self, aiBrain, destination, attempts, bSkipLastMove, platoonpath, AtGoalDistance)

    -- Nur reine T4-Gruppen bekommen den eigenen Weg
    local alleRiesig = false

    if PlatoonExists(aiBrain, self) then

        for _, u in GetPlatoonUnits(self) do

            if u and not u.Dead then

                if T4A_IsHugeUnit(u) then
                    alleRiesig = true
                else
                    alleRiesig = false
                    break
                end
            end
        end
    end

    if alleRiesig then

        -- dieselben Sperren wie das Original (Transportutilities.lua Z. 1236-1243)
        if CategoryRestricted('AIRTRANSPORTS') then
            return false
        end

        if not loudUtils.BaseInPlayableArea(aiBrain, destination) or aiBrain:GetNoRushTicks() > 100 then
            return false
        end

        return T4A_Send(self, aiBrain, destination, attempts)
    end

    return T4A_OriginalSend(self, aiBrain, destination, attempts, bSkipLastMove, platoonpath, AtGoalDistance)
end
