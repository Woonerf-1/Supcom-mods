local TSubUnit = import('/lua/defaultunits.lua').SubUnit

local BareBonesWeapon = import('/lua/sim/DefaultWeapons.lua').BareBonesWeapon

local EmtPath = '/mods/navyrebalance/effects/emitters/'
local MineDetonationEmitters = {
    EmtPath .. 'naval_mine_water_splash_ripples_01_emit.bp',
    EmtPath .. 'naval_mine_water_splash_wash_01_emit.bp',
    EmtPath .. 'naval_mine_water_splash_plume_01_emit.bp',
    EmtPath .. 'naval_mine_underwater_explosion_flash_01_emit.bp',
    EmtPath .. 'naval_mine_underwater_explosion_flash_02_emit.bp',
    EmtPath .. 'naval_mine_underwater_explosion_splash_01_emit.bp',
}

ues0206 = Class(TSubUnit) {

    DestroyOnKilled = false,

    Weapons = {

        -- Muster: MineStructureUnit.Suicide in LOUD\gamedata\lua\lua\defaultunits.lua (Z. 4935 ff.).
        -- Statt ueber RackSalvoFiringState (Projektil, Racks) zu feuern, loest die Waffe direkt aus,
        -- sobald sie feuerbereit ist. Die alte Fassung (CMobileKamikazeBombWeapon ohne RackBones)
        -- lief in LOUD endlos bzw. loeste nicht aus.
        Suicide = Class(BareBonesWeapon) {

            RackSalvoFireReadyState = State {

                WeaponWantEnabled = true,
                WeaponAimWantEnabled = true,

                Main = function(self)
                    self.WeaponCanFire = true
                    self:OnWeaponFired()
                end,
            },

            -- LOUDs BareBonesWeapon.OnFire ruft CreateProjectile mit 8 Argumenten auf und bricht ab
            -- ("expected 2 args, but got 8", defaultweapons.lua Z. 1834 im LOUD.log von Cobble123cutter).
            -- Feuert die Engine OnFire ausserhalb des RackSalvoFireReadyState, direkt ausloesen.
            OnFire = function(self)
                self:OnWeaponFired()
            end,

            OnWeaponFired = function(self)

                local unit = self.unit

                if unit.Dead or unit.Detonated then
                    return
                end

                unit.Detonated = true

                local bp = self.bp

                unit:MineDetonation()

                DamageArea(unit, unit:GetPosition(), bp.DamageRadius, bp.Damage, bp.DamageType or 'Normal', bp.DamageFriendly or false)

                unit:PlayUnitSound('Killed')

                unit:Destroy()

                ChangeState(self, self.DeadState)
            end,
        },
    },

    OnCreate = function(self,builder,layer)
    
        TSubUnit.OnCreate(self)
        
        -- enable cloaking and stealth  
        self:EnableIntel('Cloak') 
        self:EnableIntel('RadarStealth')
    end,

    OnStopBeingBuilt = function(self,builder,layer)
    
        TSubUnit.OnStopBeingBuilt(self,builder,layer)
        
        -- Allows the mine to sink if not already underwater
        if not self.Dead and self:GetCurrentLayer() == 'Water' then 
        
            IssueDive({self})
            self:ForkThread(self.DiveEffects)
        end
        
    end,

    DiveEffects = function(self)
    
        if not self.Dead then
        
            local effects = CreateAttachedEmitter(self, 'ues0206', self.Army, '/effects/emitters/underwater_idle_bubbles_01_emit.bp')

            WaitSeconds(2)
            
            if effects and not self.Dead then
                effects:Destroy()
            end
        end
    end,

    DeathThread = function(self)

        self:HideBone('ues0206', true)

        -- Disables cloaking and stealth
        self:DisableIntel('Cloak') 
        self:DisableIntel('RadarStealth')
        self:DisableIntel('SonarStealth')

        -- Short delay to allow detonation effects to complete
        WaitSeconds(2)

        -- Removes the unwanted damage effects and whats left of the mine after detonation
        self:DestroyAllDamageEffects() 
        self:Destroy()
    end,

    OnDamage = function(self, instigator, amount, vector, damagetype)
        -- Keine Kettenreaktion: Schaden von eigenen oder verbuendeten Minen (auch der eigenen Explosion)
        -- wird ignoriert, sonst zerlegt eine Mine wegen DamageFriendly das ganze Minenfeld.
        if IsUnit(instigator) and EntityCategoryContains(categories.MINE, instigator)
            and IsAlly(self:GetArmy(), instigator:GetArmy()) then
            return
        end

        -- Detonate our mine should it be hit with damage greater then its current hitpoint total
        if IsUnit(instigator) and damagetype == 'Normal' then
            if amount >= self:GetHealth() and not self.Detonated then
                -- direkt ausloesen statt FireWeapon(): kein Umweg ueber Projektil/Racks
                self:GetWeaponByLabel('Suicide'):OnWeaponFired()
                return
            end
        end
        TSubUnit.OnDamage(self, instigator, amount, vector, damagetype)
    end,

    MineDetonation = function(self)
        -- Mine detonation and special effects
        self:ShakeCamera(6, 2.0, 1.0, 2)
        -- Eigene Minen-Emitter (aus BlackOps), liegen in NavyRebalance/effects/emitters
        -- nicht angehaengt: die Mine wird direkt danach zerstoert
        -- CreateEmitterAtBone gibt nil zurueck, wenn der Emitter fehlt -> vor ScaleEmitter pruefen,
        -- sonst bricht OnWeaponFired ab und die Mine explodiert nicht.
        local emitter
        for _, emit in MineDetonationEmitters do
            emitter = CreateEmitterAtBone(self, -2, self.Army, emit)
            if emitter then
                emitter:ScaleEmitter(2.0)
            end
        end
        -- KEIN underwater_idle_bubbles_01 hier: Dauer-Effekt (Kraftwerks-Leerlauf), losgeloest von der
        -- zerstoerten Mine blieb er fuer immer stehen (Screenshot Paul 2026-12-13).
    end,
}
TypeClass = ues0206