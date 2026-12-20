local NAirTransportUnit = import('/mods/nomads/lua/nomadsunits.lua').NAirTransportUnit
local DummyWeapon = import('/lua/aeonweapons.lua').AAASonicPulseBatteryWeapon
local Buff = import('/lua/sim/Buff.lua')
--- Tech 1 Air Transport
---@class XNA0107 : NAirTransportUnit
XNA0107 = Class(NAirTransportUnit) {

    Weapons = {
        GuidanceSystem = Class(DummyWeapon) {},
    },

    DestructionPartsLowToss = {0},
    DestroySeconds = 7.5,

    ---@param self XNA0107
    ---@param instigator Unit
    ---@param damageType DamageType
    ---@param overkillRatio number

    OnCreate = function(self)
        NAirTransportUnit.OnCreate(self) -- LOUD-Fix: Basisklasse wurde nie initialisiert
        self:AddBuildRestriction( categories.NOMADS * (categories.BUILTBYTIER1ENGINEER + categories.BUILTBYTIER2COMMANDER + categories.BUILTBYTIER3COMMANDER + categories.BUILTBYTIER4COMMANDER) )
    end,

    OnKilled = function(self, instigator, damageType, overkillRatio)
        self:TransportDetachAllUnits(false)
        NAirTransportUnit.OnKilled(self, instigator, damageType, overkillRatio)
    end,

    -- LOUD-Fix: Upgrade-Logik liegt jetzt in NAirTransportUnit.EngineeringEnhancement (Nomads\lua\nomadsunits.lua).
    -- Die alten Einzelfaelle teilten Buff-Namen mit dem anderen Transporter und entfernten beim
    -- "Remove" falsche Buffs (ACU_T2_Engineering usw.); AltEngineeringBoostRemove hob alle Bausperren auf.
    CreateEnhancement = function(self, enh)
        NAirTransportUnit.CreateEnhancement(self, enh)
        self:EngineeringEnhancement(enh)
    end,
}

TypeClass = XNA0107