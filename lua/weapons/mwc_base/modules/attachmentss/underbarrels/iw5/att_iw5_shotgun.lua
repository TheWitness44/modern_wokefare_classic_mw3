-- MW3's Masterkey underbarrel shotgun (viewmodel_shotgun / weapon_shotgun).
-- Uses MW2/MW3 segmented shell reload (Start -> Loop -> End) with trigger interrupt.
ATTACHMENT.Base = "att_underbarrel_gl"
ATTACHMENT.Name = "Shotgun (MW3)"
ATTACHMENT.Description = "An underbarrel pump shotgun. The underbarrel key switches to it."
ATTACHMENT.Model = Model("models/weapons/mwc/c_iw5_shotgun.mdl")
ATTACHMENT.WorldModel = Model("models/weapons/mwc/w_iw5_shotgun.mdl")
ATTACHMENT.Icon = Material("mwc/icons/mw3_shared/weapon_attachment_shotgun.png")
ATTACHMENT.SourceGame = "iw5"
ATTACHMENT.GameExclusive = true
ATTACHMENT.GhostsFamily = "shotgun"
ATTACHMENT.Bodygroups = {bottom = 1}
ATTACHMENT.AttachmentBodygroups = {}

local BaseClass = MWC_GetAttachmentBaseClass(ATTACHMENT.Base)

local AMMO, CLIP, SPARE = "Buckshot", 4, 8
local FIRE_TIME, RECHAMBER_TIME = 0.33, 0.43
local PELLETS = 6
local INCH = 0.0254
local CONE_DEGREES = 5
local SHAKE = 2
local START_TIME, START_ADD = 1.0, 0.6
local LOOP_TIME, LOOP_ADD = 0.75, 0.55
local END_TIME = 1.35
local START_INTERRUPT_FRACTION = 0.4
local START, LOOP, END = "Underbarrel_Reload_Start", "Underbarrel_Reload_Loop", "Underbarrel_Reload_End"

local RECOIL = {
    ViewKick = {
        Hip = {Pitch = {55, 65}, Yaw = {-35, 35}, CenterSpeed = 1400},
        Ads = {Pitch = {55, 65}, Yaw = {-35, 35}, CenterSpeed = 1400}
    },
    GunKick = {
        Hip = {Pitch = {50, 60}, Yaw = {-30, 30}, Accel = 1000, SpeedMax = 1200, SpeedDecay = 100, StaticDecay = 2},
        Ads = {Pitch = {0, 0}, Yaw = {0, 0}, Accel = 260, SpeedMax = 600, SpeedDecay = 50, StaticDecay = 10},
        MaxPitch = 80,
        MaxYaw = 15
    },
    Shake = SHAKE
}

local function bullet()
    return {
        Damage = {25 * PELLETS, 0},
        NumBullets = PELLETS,
        DropOffStartRange = 500 * INCH,
        EffectiveRange = (1750 - 500) * INCH,
        Range = 200,
        Tracer = true,
        PhysicsMultiplier = 1,
        HeadshotMultiplier = 0.5,
        Penetration = {DamageMultiplier = 1, MaxCount = 1, Thickness = 8},
        GhostsLocationDamage = {
            [HITGROUP_GENERIC] = 1, [HITGROUP_HEAD] = 1, [HITGROUP_CHEST] = 1, [HITGROUP_STOMACH] = 1,
            [HITGROUP_LEFTARM] = 1, [HITGROUP_RIGHTARM] = 1, [HITGROUP_LEFTLEG] = 1, [HITGROUP_RIGHTLEG] = 1,
            LowerArm = 0.95, LowerLeg = 0.95
        }
    }
end

function ATTACHMENT:Stats(weapon)
    weapon.Secondary.Automatic = false
    weapon.Secondary.Ammo = AMMO
    weapon.Secondary.ClipSize = CLIP
    weapon.Secondary.RPM = 60 / (FIRE_TIME + RECHAMBER_TIME)
    weapon.Secondary.Sound = Sound("mwc_iw5.shotgun.fire")
    weapon.Secondary.GhostsCrosshair = "gun"
end

local function startPhase(weapon, seq, length, add)
    local rate = mwc_perks.AnimRate(weapon, seq)
    weapon:PlayUnderbarrelAnimation(seq)
    weapon:SetNextReloadSeq(seq)
    weapon:SetNextPrimaryFire(CurTime() + length / rate)
    if add then
        weapon:SetNextSecondaryFire(CurTime() + add / rate)
        weapon:RemoveFlag("MagInserted")
    else
        weapon:AddFlag("MagInserted")
    end
end

local function interrupted(wpn)
    if wpn.GetUnderbarrelInterrupt then return wpn:GetUnderbarrelInterrupt() end
    return wpn.m_UnderbarrelInterrupt == true
end

local function setInterrupted(wpn, on)
    if wpn.SetUnderbarrelInterrupt then
        wpn:SetUnderbarrelInterrupt(on)
    else
        wpn.m_UnderbarrelInterrupt = on
    end
end

local function startFraction(wpn)
    return 1 - (wpn:GetNextPrimaryFire() - CurTime()) * mwc_perks.AnimRate(wpn, START) / START_TIME
end

local function reloadTask()
    local task = {Name = "UnderbarrelReload", Priority = 4, Flag = "Reloading"}

    function task:CanBeSet(wpn)
        return wpn:Ammo2() > 0 and wpn:Clip2() < CLIP and CurTime() >= wpn:GetNextSecondaryFire()
    end

    function task:OnSet(wpn)
        wpn:PlayerGesture(GESTURE_SLOT_ATTACK_AND_RELOAD, wpn.HoldTypes[wpn:GetCurrentHoldType()].Reload)
        setInterrupted(wpn, false)
        startPhase(wpn, START, START_TIME, START_ADD)
    end

    function task:Think(wpn)
        local owner = wpn:GetOwner()
        if not wpn:HasFlag("MagInserted") and CurTime() >= wpn:GetNextSecondaryFire() then
            if wpn:Ammo2() > 0 and wpn:Clip2() < CLIP then
                wpn:SetClip2(wpn:Clip2() + 1)
                if IsValid(owner) then
                    owner:SetAmmo(wpn:Ammo2() - 1, wpn:GetSecondaryAmmoType())
                end
            end
            wpn:AddFlag("MagInserted")
        end

        local phase = wpn:GetNextReloadSeq()
        if IsValid(owner) and owner:KeyPressed(IN_ATTACK) and (phase == LOOP or phase == START
            and startFraction(wpn) > START_INTERRUPT_FRACTION) then
            setInterrupted(wpn, true)
        end

        if CurTime() < wpn:GetNextPrimaryFire() then return false end
        if phase == END then
            if IsValid(owner) and owner:KeyDown(IN_ATTACK) and wpn:Clip2() > 0 then
                wpn:TrySetTask("UnderbarrelPrimaryFire")
            end
            return true
        end
        if IsValid(owner) and owner:KeyDown(IN_ATTACK) then setInterrupted(wpn, true) end
        local canLoad = wpn:Clip2() < CLIP and wpn:Ammo2() > 0
        if not canLoad or interrupted(wpn) and (phase == LOOP or wpn:Clip2() > 0) then
            startPhase(wpn, END, END_TIME, nil)
        else
            startPhase(wpn, LOOP, LOOP_TIME, LOOP_ADD)
        end
        return false
    end

    return task
end

function ATTACHMENT:PostProcess(weapon)
    BaseClass.PostProcess(self, weapon)
    local secondary = weapon.Secondary
    secondary.Projectile = nil
    secondary.Bullet = bullet()
    secondary.Cone = {Hip = 5 / CONE_DEGREES, Increase = 0, Max = 7 / CONE_DEGREES}
    secondary.Recoil = table.Copy(RECOIL)
    secondary.TranslateAnimations = {
        Holster = "Underbarrel_Holster", Draw = "Underbarrel_Draw", Equip = "Underbarrel_Draw",
        Inspect = "Underbarrel_Idle", Inspect_Empty = "Underbarrel_Idle",
        Sprint_In = "Underbarrel_Sprint_In", Sprint_Loop = "Underbarrel_Sprint_Loop",
        Sprint_Out = "Underbarrel_Sprint_Out",
        Underbarrel_Fire = "Underbarrel_Fire", Underbarrel_Fire_Last = "Underbarrel_Fire_Last",
        Underbarrel_Idle = "Underbarrel_Idle", Underbarrel_Sprint_Loop = "Underbarrel_Sprint_Loop"
    }
    weapon:RegisterTask(reloadTask())
    local owner = weapon:GetOwner()
    if SERVER and weapon.m_IW5Underbarrel ~= self.ClassName and IsValid(owner) and owner.GiveAmmo ~= nil then
        weapon.m_IW5Underbarrel = self.ClassName
        weapon:SetClip2(CLIP)
        if not weapon.m_IW5ShotgunAmmoGiven then
            owner:GiveAmmo(SPARE, AMMO)
            weapon.m_IW5ShotgunAmmoGiven = true
        end
    end
end

function ATTACHMENT:PostInitModels(weapon)
    if CLIENT and IsValid(self.m_TpModel) and self.WorldModel ~= nil then
        self.m_TpModel:SetModel(self.WorldModel)
    end
end
