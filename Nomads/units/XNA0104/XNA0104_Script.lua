local NomadsEffectTemplate = import('/mods/nomads/lua/nomadseffecttemplate.lua')
local AddLights = import('/mods/nomads/lua/nomadsutils.lua').AddLights
local NAirTransportUnit = import('/mods/nomads/lua/nomadsunits.lua').NAirTransportUnit
local DummyWeapon = import('/lua/aeonweapons.lua').AAASonicPulseBatteryWeapon
local Buff = import('/lua/sim/Buff.lua')

NAirTransportUnit = AddLights(NAirTransportUnit)

-- Tech 2 Air Transport
---@class XNA0104 : NAirTransportUnit
XNA0104 = Class(NAirTransportUnit) {

    DestructionTicks = 250,

    LightBones = { { 'Antenna01' }, },
    ThrusterBurnBones = { 'Engine1', 'Engine2' },
    RocketLauncherBone = 'RocketLauncherArm',

    Weapons = {
        GuidanceSystem = Class(DummyWeapon) {},
    },

    --------------------------------------------------------------------------
    -- Creation
    --------------------------------------------------------------------------

    OnCreate = function(self)
        NAirTransportUnit.OnCreate(self)

        self:HideBone(self.RocketLauncherBone, true)

        self.ThrusterEffectsBag = TrashBag()
        self.ThrusterBurnEffectsBag = TrashBag()

        self.UnfoldAnim = CreateAnimator(self)
        self.Trash:Add(self.UnfoldAnim)

        self.UnfoldAnim:PlayAnim('/mods/nomads/units/XNA0104/XNA0104_Unfold.sca')
        self.UnfoldAnim:SetRate(0)
        self:AddBuildRestriction( categories.NOMADS * (categories.BUILTBYTIER1ENGINEER + categories.BUILTBYTIER2COMMANDER + categories.BUILTBYTIER3COMMANDER + categories.BUILTBYTIER4COMMANDER) )
    end,

    OnStopBeingBuilt = function(self, builder, layer)
        NAirTransportUnit.OnStopBeingBuilt(self, builder, layer)

        if self.UnfoldAnim then
            self.UnfoldAnim:SetRate(1)
        end

        self:PlayThrusterEffects()
    end,

    --------------------------------------------------------------------------
    -- Death
    --------------------------------------------------------------------------

    OnKilled = function(self, instigator, damageType, overkillRatio)

        if self.UnfoldAnim then
            self.UnfoldAnim:SetRate(0)
        end

        self:DestroyThrusterEffects()
        self:DestroyThrusterBurnEffects()

        NAirTransportUnit.OnKilled(self, instigator, damageType, overkillRatio)

        self:TransportDetachAllUnits(true)
    end,

    OnDestroy = function(self)
        self:DestroyThrusterEffects()
        self:DestroyThrusterBurnEffects()
        NAirTransportUnit.OnDestroy(self)
    end,

    --------------------------------------------------------------------------
    -- Vertical Motion Handling
    --------------------------------------------------------------------------

    OnMotionVertEventChange = function(self, new, old)



        NAirTransportUnit.OnMotionVertEventChange(self, new, old)

        if new == 'Top' then

            self:DestroyThrusterBurnEffects()
            self:PlayThrusterEffects()

        elseif new == 'Down' then

            self:DestroyThrusterEffects()
            self:DestroyThrusterBurnEffects()
            self:PlayThrusterBurnEffects()

        elseif new == 'Hover' then

            if old ~= 'Down' then
                self:DestroyThrusterEffects()
                self:DestroyThrusterBurnEffects()
                self:PlayThrusterBurnEffects()
            end

        elseif new == 'Up' then

            if old ~= 'Hover' then
                self:DestroyThrusterEffects()
                self:DestroyThrusterBurnEffects()
                self:PlayThrusterBurnEffects()
            end

        elseif new == 'Bottom' then

            self:DestroyThrusterEffects()
            self:DestroyThrusterBurnEffects()
            self:PlayThrusterBurnEffects()
            self:DelayDestroyThrusterBurnEffects(2)
        end
    end,

    --------------------------------------------------------------------------
    -- Thruster Effects
    --------------------------------------------------------------------------

    PlayThrusterEffects = function(self)

        if self:GetFractionComplete() < 1 then return end

        for _, v in pairs(NomadsEffectTemplate.T2TransportThrusters) do
            for _, bone in ipairs(self.ThrusterBurnBones) do
                local emit = CreateAttachedEmitter(self, bone, self.Army, v)
                self.ThrusterEffectsBag:Add(emit)
                self.Trash:Add(emit)
            end
        end
    end,

    DestroyThrusterEffects = function(self)
        if self.ThrusterEffectsBag then
            self.ThrusterEffectsBag:Destroy()
            self.ThrusterEffectsBag = TrashBag()
        end
    end,

    --------------------------------------------------------------------------

    PlayThrusterBurnEffects = function(self)

        if self:GetFractionComplete() < 1 then return end

        for _, v in pairs(NomadsEffectTemplate.T2TransportThrusterBurn) do
            for _, bone in ipairs(self.ThrusterBurnBones) do
                local emit = CreateAttachedEmitter(self, bone, self.Army, v)
                self.ThrusterBurnEffectsBag:Add(emit)
                self.Trash:Add(emit)
            end
        end
    end,

    DestroyThrusterBurnEffects = function(self)
        if self.ThrusterBurnEffectsBag then
            self.ThrusterBurnEffectsBag:Destroy()
            self.ThrusterBurnEffectsBag = TrashBag()
        end
    end,

    --------------------------------------------------------------------------

    DelayDestroyThrusterBurnEffects = function(self, delay)

    if self.DelayBurnThread then
        KillThread(self.DelayBurnThread)
        self.DelayBurnThread = nil
    end

    self.DelayBurnThread = self:ForkThread(function()

        WaitSeconds(delay)

        if not self.Dead then
            self:DestroyThrusterBurnEffects()
        end

        self.DelayBurnThread = nil
    end)
    end,
    -- LOUD-Fix: Upgrade-Logik liegt jetzt in NAirTransportUnit.EngineeringEnhancement (Nomads\lua\nomadsunits.lua).
    -- Die alten Einzelfaelle teilten Buff-Namen mit dem anderen Transporter und entfernten beim
    -- "Remove" falsche Buffs (ACU_T2_Engineering usw.); AltEngineeringBoostRemove hob alle Bausperren auf.
    CreateEnhancement = function(self, enh)
        NAirTransportUnit.CreateEnhancement(self, enh)
        self:EngineeringEnhancement(enh)
    end,
}

TypeClass = XNA0104