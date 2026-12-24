AddCSLuaFile()

-- Call of Duty: Modern Warfare 3's Desert Eagle (MW3) (iw5_deserteagle_mp), built from authentic Saluki MW3 exports & IW5 zone stats.
include("animations.lua")
include("ads_motion.lua")
include("customization.lua")
AddCSLuaFile("mwc_iw4/akimbo.lua")
include("mwc_iw4/akimbo.lua")

SWEP.Base = "mwc_base"

SWEP.PrintName = "Desert Eagle (MW3)"
SWEP.Category = "Classic CoD"
SWEP.SubCategory = "Pistols"
SWEP.Slot = 1
SWEP.Spawnable = true
SWEP.AdminSpawnable = true
SWEP.UseHands = true
SWEP.HoldType = "Pistol"
SWEP.SourceGame = "iw5"
SWEP.IW4AnimType = "pistol"
SWEP.IW4WeaponClass = "pistol"

SWEP.VModel = Model("models/weapons/mwc/c_iw5_deserteagle.mdl")
SWEP.WorldModel = Model("models/weapons/mwc/w_iw5_deserteagle.mdl")

SWEP.Trigger = {Time = 0}

SWEP.Primary.Sound = Sound("mwc_iw5.deserteagle.fire")
SWEP.SuppressedSound = Sound("mwc_iw5.mp.fire_silenced")
SWEP.AkimboSound = Sound("mwc_iw5.deserteagle.fire")
SWEP.AkimboSuppressedSound = Sound("mwc_iw5.mp.fire_silenced")
SWEP.DryFire = {Game = "iw5", Kind = "pistol"}
SWEP.Primary.Ammo = "357"
SWEP.Primary.ClipSize = 8
SWEP.Primary.DefaultClip = SWEP.Primary.ClipSize * 4
SWEP.Primary.MaxAmmo = 48
SWEP.Primary.Automatic = false
SWEP.Primary.BurstRounds = 1
SWEP.Primary.BurstDelay = 0
SWEP.Primary.RPM = 480
SWEP.CanChamberRound = false
SWEP.CanDisableAimReload = false
SWEP.ReloadRechambers = false
SWEP.MoveSpeedMultiplier = 1.0
SWEP.AdsMoveSpeedMultiplier = 0.8
SWEP.SprintDurationScale = 1

SWEP.Projectile = {
    Class = "mwc_bullet",
    Speed = 18504,
    Gravity = 8,
    Penetrate = true
}

SWEP.ParticleEffects = {
    MuzzleFlash = "mwb_muzzle_sr_0",
    MuzzleFlash_Suppressed = "mwb_suppressor_0",
    Ejection = "mwb_shell_eject"
}

SWEP.GhostsMuzzleFX = {Class = "smg", ViewAttachment = "muzzle", WorldAttachment = "muzzle"}

SWEP.Firemodes = {
    {
        Name = "Semi Auto",
        OnSet = function(self)
            self.Primary.Automatic = false
            return "Firemode_Semi"
        end
    }
}

SWEP.IWSpread = {Stand = {2.0, 4.0}, Ducked = {1.5, 3.0}, Prone = {1.0, 2.0},
    DecayRate = 4, FireAdd = 0.6, TurnAdd = 0, MoveAdd = 3.5, DuckedDecay = 1, ProneDecay = 1, Ads = 0}
SWEP.Cone = {Hip = 0.6, Ads = 0, Increase = 0.012, AdsMultiplier = 0, Max = 1.4, DecaySpeed = 0.8}

SWEP.Recoil = {
    ViewKick = {
        Hip = {Pitch = {60, 80}, Yaw = {-40, -50}, CenterSpeed = 600},
        Ads = {Pitch = {60, 80}, Yaw = {-40, -50}, CenterSpeed = 600}
    },
    GunKick = {
        Hip = {Pitch = {-25, 35}, Yaw = {-20, 20}, Accel = 1000, SpeedMax = 1200, SpeedDecay = 100, StaticDecay = 2},
        Ads = {Pitch = {-15, 25}, Yaw = {-15, 15}, Accel = 600, SpeedMax = 600, SpeedDecay = 50, StaticDecay = 10},
        MaxPitch = 40, MaxYaw = 15
    },
    Shake = 0.5, AdsShakeMultiplier = 0.45
}

SWEP.Bullet = {
    Damage = {49, 25},
    DropOffStartRange = 350.0 * 0.0254,
    EffectiveRange = (1200.0 - 350.0) * 0.0254,
    Range = 200,
    Tracer = true,
    NumBullets = 1,
    PhysicsMultiplier = 1,
    HeadshotMultiplier = 1.4 / 2,
    Penetration = {DamageMultiplier = 0.8, MaxCount = 1, Thickness = 8}
}

SWEP.GhostsRelativeLocationDamage = {
    [HITGROUP_GENERIC] = 1, [HITGROUP_HEAD] = 1.4,
    [HITGROUP_CHEST] = 1, [HITGROUP_STOMACH] = 1,
    [HITGROUP_LEFTARM] = 1, [HITGROUP_RIGHTARM] = 1,
    [HITGROUP_LEFTLEG] = 1, [HITGROUP_RIGHTLEG] = 1,
    LowerArm = 0.8, LowerLeg = 0.8
}

SWEP.IWTracer = "iw4/pistol"
SWEP.IWTracerFMJ = "iw4/fmj_tracer"

SWEP.Zoom = {
    CanHoldBreath = false,
    IdleSway = 1,
    FovMultiplier = 55 / 65,
    ViewModelFovMultiplier = 1,
    BreathingMultiplier = 1,
    MovementMultiplier = 1,
    GhostsADSFOV = false,
    Blur = {EyeFocusDistance = 10}
}

SWEP.WorldModelOffsets = {
    Bone = "ValveBiped.Bip01_R_Hand",
    Angles = Angle(0, 0, 0),
    Pos = Vector(0, 0, 0)
}

SWEP.ViewModelOffsets = {
    Aim = {
        Angles = Angle(-0.0000, 0.0000, 0.0000),
        Pos = Vector(-1.8187, 2.7543, 0.8516)
    },
    Idle = {Angles = Angle(0, 0, 0), Pos = Vector(0, 0, 0)}
}

SWEP.Tactical = false
SWEP.QuickKnifeOwn = false
local tacticalAimed = SWEP.AdsMotions.tactical.In[#SWEP.AdsMotions.tactical.In]
SWEP.TacticalStats = {
    Aim = {Pos = tacticalAimed.Pos, Angles = tacticalAimed.Angles},
    Melee = {Animation = "Melee_Own", ChargeAnimation = "Melee_Own", SwipeDelay = 0.079,
        ChargeDelay = 0.079, SwipeTime = 0.529, ChargeTime = 0.529}
}

SWEP.AkimboStats = {
    SpreadScale = 1.35,
    KickScale = 1.15,
    MoveSpeedMultiplier = 1.0
}

SWEP.Shell = "mwc_shelleject_50ae"
SWEP.ShellEject = {View = "iw4:shellejects/pistol_view", World = "iw4:shellejects/pistol"}

SWEP.ProceduralMoveBob = true
SWEP.ProceduralIdleSway = true
SWEP.IdleSwayScale = 1
SWEP.IWMotion = {
    StandMove = {0, 0, -0.5}, StandRot = {0, 0, 0},
    StrafeMove = {0, 0.5, 0}, StrafeRot = {0, 0, 5},
    DuckedOfs = {0, 0.8, 0}, DuckedMove = {-0.5, 0, 0}, DuckedRot = {0, 0, 0},
    ProneOfs = {-2, 1.5, 0.8}, ProneMove = {-25, 2, -80}, ProneRot = {0, 100, -80},
    PosMoveRate = 6, PosProneMoveRate = 25, PosRotRate = 6, PosProneRotRate = 30,
    StandMoveMinSpeed = 0, DuckedMoveMinSpeed = 0, ProneMoveMinSpeed = 0, AdsAimPitch = 0
}
SWEP.IWIdle = {
    Hip = {Amount = 12, Speed = 5}, Ads = {Amount = 3, Speed = 1.5},
    CrouchFactor = 0.75, ProneFactor = 0.5, MW2 = true
}
SWEP.IWSway = {
    Hip = {MaxAngle = 18, LerpSpeed = 5, PitchScale = -1, YawScale = -1, HorizScale = 0.3, VertScale = 0.1},
    Ads = {MaxAngle = 3, LerpSpeed = 6, PitchScale = -0.3, YawScale = -0.3, HorizScale = 0.1, VertScale = 0.05}
}

SWEP.ClassicSprintLoop = true
SWEP.DisableTacStance = true

local function BaseClass()
    return weapons.GetStored("mwc_base")
end

local ADS_ANIMATIONS = {Fire = "Fire_Ads", Fire_Last = "Fire_Ads"}

function SWEP:GetTranslatedAnimIndex(index)
    index = BaseClass().GetTranslatedAnimIndex(self, index)
    if self:GetAimDelta() > 0.5 and ADS_ANIMATIONS[index] then
        return ADS_ANIMATIONS[index]
    end
    return index
end

function SWEP:GetIdleAnimation()
    if self:HasFlag("Sprinting") then
        return self:HasFlag("SuperSprint") and "Super_Sprint_Loop" or "Sprint_Loop"
    end
    return "Idle"
end

-- Akimbo hooks (mwc_iw4/akimbo.lua)
function SWEP:CanAim()
    if self:IsAkimbo() then return false end
    return BaseClass().CanAim(self)
end

function SWEP:SetupDataTables()
    BaseClass().SetupDataTables(self)
    self:SetupAkimboDataTables()
end

function SWEP:GetAdsMotion()
    if self.Tactical then return self.AdsMotions.tactical end
    return BaseClass().GetAdsMotion(self)
end

function SWEP:PostAttachment(att)
    BaseClass().PostAttachment(self, att)
    self:UpdateAkimbo()
    self:DoBodygroup("knife", self.Tactical and 1 or 0)
end

function SWEP:Think()
    BaseClass().Think(self)
    self:AkimboThink()
end

SWEP.SlideLock = {
    Bone = "j_bolt", LeftBone = "lgun_j_bolt", Back = -4.0929,
    Clips = {
        viewmodel_desert_eagle_ads_fire = 2 / 15, viewmodel_desert_eagle_fire = 2 / 15,
        viewmodel_desert_eagle_fire_l = 2 / 15, viewmodel_desert_eagle_fire_r = 2 / 15,
        tactical_fire = 2 / 15, tactical_fire_ads = 2 / 15,
        viewmodel_desert_eagle_reload_empty = false, viewmodel_desert_eagle_reload_empty_l = false,
        viewmodel_desert_eagle_reload_empty_r = false, tactical_reload_empty = false
    }
}

if CLIENT then require("mwc_slidelock") end

function SWEP:BuildViewModelBonePositions(vm, numbones)
    if self.BuildAkimboBonePositions then self:BuildAkimboBonePositions(vm, numbones) end
    local lock = self.SlideLock
    if lock then
        ---@diagnostic disable-next-line: undefined-global
        mwc_slidelock.Hold(vm, lock, lock.Bone, self:Clip1(), vm:GetSequenceName(vm:GetSequence()), vm:GetCycle())
    end
end

if SERVER then return end

local icon = Material("mwc/icons/mw3_deserteagle/weapon")
SWEP.WepSelectIcon = surface.GetTextureID("mwc/icons/mw3_deserteagle/weapon")
killicon.Add("mg_iw5_deserteagle", "mwc/icons/mw3_deserteagle/kill", Color(255, 80, 0, 255))
local ICON_U0, ICON_V0, ICON_U1, ICON_V1 = 84 / 512, 18 / 256, 427 / 512, 238 / 256
local ICON_ASPECT = 1.5591

function SWEP:DrawWeaponSelection(x, y, width, height, alpha)
    local w = math.min(width - 12, (height - 12) * ICON_ASPECT)
    local h = w / ICON_ASPECT
    surface.SetMaterial(icon)
    surface.SetDrawColor(255, 255, 255, alpha)
    surface.DrawTexturedRectUV(x + (width - w) * 0.5, y + (height - h) * 0.5, w, h, ICON_U0, ICON_V0, ICON_U1, ICON_V1)
end
