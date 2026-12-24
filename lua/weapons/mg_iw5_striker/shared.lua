AddCSLuaFile()

-- Call of Duty: Modern Warfare 3's Striker (MW3) (iw5_striker_mp), built from authentic Saluki MW3 exports & IW5 zone stats.
include("animations.lua")
include("ads_motion.lua")
include("customization.lua")

SWEP.Base = "mwc_base"

SWEP.PrintName = "Striker (MW3)"
SWEP.Category = "Classic CoD"
SWEP.SubCategory = "Shotguns"
SWEP.Slot = 2
SWEP.Spawnable = true
SWEP.AdminSpawnable = true
SWEP.UseHands = true
SWEP.HoldType = "Shotgun"
SWEP.SourceGame = "iw5"
SWEP.IW4AnimType = "other"
SWEP.IW4WeaponClass = "spread"

SWEP.VModel = Model("models/weapons/mwc/c_iw5_striker.mdl")
SWEP.WorldModel = Model("models/weapons/mwc/w_iw5_striker.mdl")

SWEP.Trigger = {Time = 0}

SWEP.Primary.Sound = Sound("mwc_iw5.striker.fire")
SWEP.SuppressedSound = Sound("mwc_iw5.shotgun.fire_silenced")
SWEP.DryFire = {Game = "iw5", Kind = "rifle"}
SWEP.Primary.Ammo = "buckshot"
SWEP.Primary.ClipSize = 12
SWEP.Primary.DefaultClip = SWEP.Primary.ClipSize * 4
SWEP.Primary.MaxAmmo = 60
SWEP.Primary.Automatic = false
SWEP.Primary.BurstRounds = 1
SWEP.Primary.BurstDelay = 0
SWEP.Primary.RPM = 352.9
SWEP.CanChamberRound = false
SWEP.CanDisableAimReload = false
SWEP.ReloadRechambers = false
SWEP.MoveSpeedMultiplier = 1.0
SWEP.AdsMoveSpeedMultiplier = 0.8
SWEP.SprintDurationScale = 1

SWEP.Projectile = {
    Class = "mwc_bullet",
    Speed = 14370,
    Gravity = 8,
    Penetrate = true
}

SWEP.ParticleEffects = {
    MuzzleFlash = "mwb_muzzle_sr_0",
    MuzzleFlash_Suppressed = "mwb_suppressor_0",
    Ejection = "mwb_shell_eject"
}

SWEP.GhostsMuzzleFX = {Class = "ar", ViewAttachment = "muzzle", WorldAttachment = "muzzle"}

SWEP.Firemodes = {
    {
        Name = "Semi Auto",
        OnSet = function(self)
            self.Primary.Automatic = false
            return "Firemode_Semi"
        end
    }
}

SWEP.IWSpread = {Stand = {5.0, 5.0}, Ducked = {5.0, 5.0}, Prone = {5.0, 5.0},
    DecayRate = 5, FireAdd = 0, TurnAdd = 0, MoveAdd = 0.1, DuckedDecay = 1, ProneDecay = 1, Ads = 4.5}
SWEP.Cone = {Hip = 1.0, Ads = 0.9, Increase = 0.012, AdsMultiplier = 0, Max = 1.4, DecaySpeed = 0.8}

SWEP.Recoil = {
    ViewKick = {
        Hip = {Pitch = {85.0, 95.0}, Yaw = {-55.0, 55.0}, CenterSpeed = 1000.0},
        Ads = {Pitch = {85.0, 95.0}, Yaw = {-55.0, 55.0}, CenterSpeed = 1000.0}
    },
    GunKick = {
        Hip = {Pitch = {50, 60}, Yaw = {-30, 30}, Accel = 1000, SpeedMax = 1200, SpeedDecay = 100, StaticDecay = 2},
        Ads = {Pitch = {35, 45}, Yaw = {-25, 25}, Accel = 260, SpeedMax = 600, SpeedDecay = 50, StaticDecay = 10},
        MaxPitch = 80, MaxYaw = 15
    },
    Shake = 0.7, AdsShakeMultiplier = 0.6
}

SWEP.Bullet = {
    Damage = {150, 90},
    DropOffStartRange = 300.0 * 0.0254,
    EffectiveRange = (600.0 - 300.0) * 0.0254,
    Range = 200,
    Tracer = true,
    NumBullets = 6,
    PhysicsMultiplier = 1,
    HeadshotMultiplier = 1 / 2,
    Penetration = {DamageMultiplier = 1, MaxCount = 1, Thickness = 12}
}

SWEP.GhostsRelativeLocationDamage = {
    [HITGROUP_GENERIC] = 1, [HITGROUP_HEAD] = 1,
    [HITGROUP_CHEST] = 1, [HITGROUP_STOMACH] = 1,
    [HITGROUP_LEFTARM] = 1, [HITGROUP_RIGHTARM] = 1,
    [HITGROUP_LEFTLEG] = 1, [HITGROUP_RIGHTLEG] = 1,
    LowerArm = 0.8, LowerLeg = 0.8
}

SWEP.IWTracer = "iw4/shotgun"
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
        Pos = Vector(-3.1634, -4.4289, 0.8207)
    },
    Idle = {Angles = Angle(0, 0, 0), Pos = Vector(0, 0, 0)}
}

SWEP.UniversalSightMounts = {
    att_iw5_reddot = {AimPos = Vector(-0.0228, -0.6963, -0.0311)},
    att_iw5_eotech = {AimPos = Vector(0.0049, 0.9028, -0.3339)},
    att_iw4_reddot = {Bone = "tag_red_dot", Position = Vector(-0.0000, 0.0000, 0.0000), WorldPosition = Vector(-0.0000, 0.0000, 0.0000), Angles = Angle(0, 0, 0), Bodygroups = {sight = 1}, AimPos = Vector(-0.0228, -0.6963, -0.0311), ReticleOffset = Vector(1.3433, 0, 1.0757)},
    att_iw4_eotech = {Bone = "tag_eotech", Position = Vector(-0.0000, 0.0000, -0.0496), WorldPosition = Vector(-0.0000, 0.0000, -0.0496), Angles = Angle(0, 0, 0), Bodygroups = {sight = 1}, AimPos = Vector(0.0049, 0.9028, -0.2843)},
    att_iw5_acog = {Bodygroups = {sight = 1}, AimPos = Vector(-0.0228, 2.2576, -0.1207)},
    att_iw4_acog = {Bone = "tag_acog_2", Position = Vector(0.0000, 0.0000, 0.0000), WorldPosition = Vector(0.0000, 0.0000, 0.0000), Angles = Angle(0, 0, 0), Bodygroups = {sight = 1}, AimPos = Vector(-0.0228, 2.2576, -0.1207)},
    att_iw4_thermal = {Bone = "tag_red_dot", Position = Vector(-0.0000, 0.0000, 0.0000), WorldPosition = Vector(-0.0000, 0.0000, 0.0000), Angles = Angle(0, 0, 0), Bodygroups = {sight = 1}, AimPos = Vector(0.0850, -0.9428, 0.1925)},
    att_iw5_hybrid = {AimPos = Vector(0.0049, -0.5972, -0.221)},
    att_iw5_hamr = {AimPos = Vector(0.0049, 2.8172, 0.0916)},
}

SWEP.Shell = "mwc_shelleject_12g"
SWEP.ShellEject = {View = "iw4:shellejects/shotgun_view", World = "iw4:shellejects/shotgun"}

SWEP.ProceduralMoveBob = true
SWEP.ProceduralIdleSway = true
SWEP.IdleSwayScale = 1
SWEP.IWMotion = {
    StandMove = {0, 0, -0.5}, StandRot = {0, 0, 0},
    StrafeMove = {0, 0.5, 0}, StrafeRot = {0, 0, 5},
    DuckedOfs = {0, 0.8, 0}, DuckedMove = {-0.5, 0, 0}, DuckedRot = {0, 0, 0},
    ProneOfs = {-2, 1.5, 0.8}, ProneMove = {-30, 2, -100}, ProneRot = {0, 120, -100},
    PosMoveRate = 6, PosProneMoveRate = 25, PosRotRate = 6, PosProneRotRate = 30,
    StandMoveMinSpeed = 0, DuckedMoveMinSpeed = 0, ProneMoveMinSpeed = 0, AdsAimPitch = 0
}
SWEP.IWIdle = {
    Hip = {Amount = 15, Speed = 5}, Ads = {Amount = 4, Speed = 1.5},
    CrouchFactor = 0.75, ProneFactor = 0.5, MW2 = true
}
SWEP.IWSway = {
    Hip = {MaxAngle = 20, LerpSpeed = 4, PitchScale = -1, YawScale = -1, HorizScale = 0.3, VertScale = 0.1},
    Ads = {MaxAngle = 4, LerpSpeed = 6, PitchScale = -0.3, YawScale = -0.3, HorizScale = 0.1, VertScale = 0.05}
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

require("mwc_ghosts_attachments")
mwc_ghosts_attachments.ConfigureWeapon(SWEP, "iw5", "shotgun", {
    Optics = false,
    Families = {silencer = true, xmags = true},
    Mounts = {
        muzzle = {Bone = "tag_silencer", Position = Vector(), Angles = Angle()},
        att_iw5_silencer_lmg = {Bonemerge = true},
        att_iw4_silencer = {Bonemerge = true},
    }
})


local HYBRID_FLIP_ANG = Angle(0, 0, 113.246)

function SWEP:BuildViewModelBonePositions(vm, numbones)
    local sight = self:GetSight()
    if not sight or sight.ClassName ~= "att_iw5_hybrid" then return end
    local seqName = vm:GetSequenceName(vm:GetSequence()) or ""
    if string.find(seqName, "hybrid_scope_", 1, true) ~= nil then return end
    local bone = vm:LookupBone("j_flip")
    if not bone then return end
    local parent = vm:GetBoneParent(bone)
    if parent < 0 then return end
    local own, base = vm:GetBoneMatrix(bone), vm:GetBoneMatrix(parent)
    if not own or not base then return end
    local relative = base:GetInverseTR() * own
    relative:SetAngles(self:GetAimMode() == 1 and HYBRID_FLIP_ANG or angle_zero)
    vm:SetBoneMatrix(bone, base * relative)
end

if SERVER then return end

local icon = Material("mwc/icons/mw3_striker/weapon")
SWEP.WepSelectIcon = surface.GetTextureID("mwc/icons/mw3_striker/weapon")
killicon.Add("mg_iw5_striker", "mwc/icons/mw3_striker/kill", Color(255, 80, 0, 255))
local ICON_U0, ICON_V0, ICON_U1, ICON_V1 = 33 / 512, 18 / 256, 479 / 512, 238 / 256
local ICON_ASPECT = 2.0273

function SWEP:DrawWeaponSelection(x, y, width, height, alpha)
    local w = math.min(width - 12, (height - 12) * ICON_ASPECT)
    local h = w / ICON_ASPECT
    surface.SetMaterial(icon)
    surface.SetDrawColor(255, 255, 255, alpha)
    surface.DrawTexturedRectUV(x + (width - w) * 0.5, y + (height - h) * 0.5, w, h, ICON_U0, ICON_V0, ICON_U1, ICON_V1)
end
