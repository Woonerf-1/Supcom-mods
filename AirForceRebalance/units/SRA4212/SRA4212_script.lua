local CAirUnit = import('/lua/defaultunits.lua').AirUnit
local Maser = import('/lua/cybranweapons.lua').CDFParticleCannonWeapon--CDFHeavyMicrowaveLaserGeneratorCom
local CleanupEffectBag = import('/lua/EffectUtilities.lua').CleanupEffectBag

-- Tarnregel (Paul, 2026-12-20): unsichtbar nur nach mindestens 3 s Stillstand am Boden,
-- danach 3 s Abklingzeit nach jedem Enttarnen (Bewegung, Abheben, Schuss). Uebrige Regeln wie bisher:
-- nur mit eingeschaltetem Tarnschalter, Schuss enttarnt, Treibstoff leer enttarnt.
local CLOAK_STILL_TICKS = 30      -- 3 s Stillstand
local CLOAK_COOLDOWN_TICKS = 30   -- 3 s Abklingzeit nach Enttarnen

local function SetCloakState(self, state)
    if not state and self.CloakActive then
        self.DecloakTick = GetGameTick()
    end
    self.CloakActive = state and true or nil
    if state then
        self:EnableUnitIntel'Cloak'
        self:SetMaintenanceConsumptionActive()
        if self.IntelEffects and not self.IntelFxOn then
            self:PlaySound(self:GetBlueprint().Audio.Cloak)
            self.IntelFxOn = true
            self.IntelEffectsBag = {}
            self.CreateTerrainTypeEffects( self, self.IntelEffects, 'FXIdle',  self:GetCurrentLayer(), nil, self.IntelEffectsBag )
        end
    else
        self:DisableUnitIntel'Cloak'
        self:SetMaintenanceConsumptionInactive()
        if self.IntelFxOn then
            self:PlaySound(self:GetBlueprint().Audio.Decloak)
            self.IntelFxOn = nil
            CleanupEffectBag(self, 'IntelEffectsBag')
        end
    end
    self:RequestRefreshUI()
end

SRA4212 = Class(CAirUnit) {

    Weapons = {
        MainLaser = Class(Maser) {
            CreateProjectileAtMuzzle = function(self, muzzle)
                SetCloakState(self.unit, false)
                self.unit.DecloakTick = GetGameTick()   -- Abklingzeit auch, wenn gerade nicht getarnt
                Maser.CreateProjectileAtMuzzle(self, muzzle)
            end,
        },
    },

    IntelEffects = {
        {
            Bones = {0},
            Offset = {0, 0, 0},
            Type = 'Jammer01',
        },
    },

    OnStopBeingBuilt = function(self,builder,layer)
        CAirUnit.OnStopBeingBuilt(self,builder,layer)
        local isHuman = self:GetAIBrain().BrainType == 'Human'

        self.StillSinceTick = GetGameTick()
        self.DecloakTick = 0
        self:SetScriptBit('RULEUTC_CloakToggle', isHuman) -- start off for humans
        self.IntelOn = (not isHuman) or nil
        SetCloakState(self, false)
        self:ForkThread(self.CloakMonitorThread)
    end,

    -- prueft alle 0,2 s, ob die Tarnbedingungen erfuellt sind
    CloakMonitorThread = function(self)
        while not self.Dead do
            WaitTicks(2)
            local now = GetGameTick()
            local ok = self.IntelOn and self.Landed
                and self.StillSinceTick and (now - self.StillSinceTick) >= CLOAK_STILL_TICKS
                and (now - (self.DecloakTick or 0)) >= CLOAK_COOLDOWN_TICKS
            if ok and not self.CloakActive then
                SetCloakState(self, true)
            elseif not ok and self.CloakActive then
                SetCloakState(self, false)
            end
        end
    end,

    OnMotionHorzEventChange = function(self, new, old)
        CAirUnit.OnMotionHorzEventChange(self, new, old)
        if new == 'Stopped' then
            self.StillSinceTick = GetGameTick()
        else
            self.StillSinceTick = nil
            if self.CloakActive then
                SetCloakState(self, false)
            end
        end
    end,

    OnLayerChange = function(self, new, old)
        CAirUnit.OnLayerChange(self, new, old)
        self.Landed = new == 'Land'
        if self.Landed then
            self.StillSinceTick = GetGameTick()   -- Stillstand zaehlt ab der Landung
        elseif self.CloakActive then
            SetCloakState(self, false)
        end
    end,

    -- Enable (Tarnung selbst setzt CloakMonitorThread)
    OnScriptBitClear = function(self, bit)
        if bit == 8 then -- cloak toggle
            self.IntelOn = true
        else
            CAirUnit.OnScriptBitClear(self, bit)
        end
    end,

    -- Disable
    OnScriptBitSet = function(self, bit)
        if bit == 8 then -- cloak toggle
            self.IntelOn = nil
            SetCloakState(self, false)
        end
        CAirUnit.OnScriptBitSet(self, bit)
    end,

    OnRunOutOfFuel = function(self)
        CAirUnit.OnRunOutOfFuel(self)
        local noFuelMult = self:GetBlueprint().Physics.NoFuelSpeedMult or 0.6
        self:SetSpeedMult(noFuelMult)
        self:SetAccMult(noFuelMult)
        self:SetTurnMult(noFuelMult)
        SetCloakState(self, false)
    end,
}

TypeClass = SRA4212
