AddCSLuaFile()

-- Call of Duty: Modern Warfare 3's AS50 (iw5_as50_mp), built from authentic Saluki MW3 exports & IW5 zone stats.
include("animations.lua")
include("ads_motion.lua")
include("customization.lua")

SWEP.Base = "mwc_base"

SWEP.PrintName = "AS50"
SWEP.Category = "Classic CoD"
SWEP.SubCategory = "Sniper Rifles"
SWEP.Slot = 3
SWEP.Spawnable = true
SWEP.AdminSpawnable = true
SWEP.UseHands = true
SWEP.HoldType = "Rifle"
SWEP.SourceGame = "iw5"
SWEP.IW4AnimType = "sniper"
SWEP.IW4WeaponClass = "sniper"

SWEP.VModel = Model("models/weapons/mwc/c_iw5_as50.mdl")
SWEP.WorldModel = Model("models/weapons/mwc/w_iw5_as50.mdl")

SWEP.Trigger = {Time = 0}

SWEP.Primary.Sound = Sound("mwc_iw5.as50.fire")
SWEP.SuppressedSound = Sound("mwc_iw5.sniper.fire_silenced")
SWEP.DryFire = {Game = "iw5", Kind = "rifle"}
SWEP.Primary.Ammo = "SniperPenetratedRound"
SWEP.Primary.ClipSize = 5
SWEP.Primary.DefaultClip = SWEP.Primary.ClipSize * 4
SWEP.Primary.MaxAmmo = 30
SWEP.Primary.Automatic = false
SWEP.Primary.BurstRounds = 1
SWEP.Primary.BurstDelay = 0
SWEP.Primary.RPM = 200.0
SWEP.CanChamberRound = false
SWEP.CanDisableAimReload = false
SWEP.ReloadRechambers = false
SWEP.MoveSpeedMultiplier = 0.8
SWEP.AdsMoveSpeedMultiplier = 0.4
SWEP.SprintDurationScale = 1

SWEP.Projectile = {
    Class = "mwc_bullet",
    Speed = 33583,
    Gravity = 8,
    Penetrate = true
}

SWEP.ParticleEffects = {
    MuzzleFlash = "mwb_muzzle_sr_0",
    MuzzleFlash_Suppressed = "mwb_suppressor_0",
    Ejection = "mwb_shell_eject"
}

SWEP.GhostsMuzzleFX = {Class = "snp", ViewAttachment = "muzzle", WorldAttachment = "muzzle"}

SWEP.Firemodes = {
    {
        Name = "Semi Auto",
        OnSet = function(self)
            self.Primary.Automatic = false
            return "Firemode_Semi"
        end
    }
}

SWEP.IWSpread = {Stand = {10.0, 15.0}, Ducked = {9.5, 14.0}, Prone = {9.0, 13.0},
    DecayRate = 5, FireAdd = 1, TurnAdd = 0, MoveAdd = 5, DuckedDecay = 1, ProneDecay = 1, Ads = 0}
SWEP.Cone = {
    Hip = 4.0, Ads = 0.0, Increase = 0.8, AdsMultiplier = 0.0, Max = 8,
    AdsTightenPoint = 0.85, DecaySpeed = 30
}

SWEP.Recoil = {
    ViewKick = {
        Hip = {Pitch = {80.0, 95.0}, Yaw = {-80.0, -95.0}, CenterSpeed = 1000.0},
        Ads = {Pitch = {80.0, 95.0}, Yaw = {-80.0, -95.0}, CenterSpeed = 1000.0}
    },
    GunKick = {
        Hip = {Pitch = {80, 85}, Yaw = {-35, 35}, Accel = 1000, SpeedMax = 1200, SpeedDecay = 100, StaticDecay = 100},
        Ads = {Pitch = {0, 0}, Yaw = {0, 0}, Accel = 600, SpeedMax = 600, SpeedDecay = 100, StaticDecay = 100},
        MaxPitch = 30, MaxYaw = 15
    },
    Shake = 2.0, AdsShakeMultiplier = 0.7
}

SWEP.Bullet = {
    Damage = {98, 98},
    DropOffStartRange = 4000.0 * 0.0254,
    EffectiveRange = (5000.0 - 4000.0) * 0.0254,
    Range = 200,
    Tracer = true,
    NumBullets = 1,
    PhysicsMultiplier = 1,
    HeadshotMultiplier = 1.5 / 2,
    Penetration = {DamageMultiplier = 1, MaxCount = 2, Thickness = 20}
}

SWEP.GhostsRelativeLocationDamage = {
    [HITGROUP_GENERIC] = 1, [HITGROUP_HEAD] = 1.5,
    [HITGROUP_CHEST] = 1.5, [HITGROUP_STOMACH] = 1.1,
    [HITGROUP_LEFTARM] = 1.1, [HITGROUP_RIGHTARM] = 1.1,
    [HITGROUP_LEFTLEG] = 1.1, [HITGROUP_RIGHTLEG] = 1.1,
    LowerLeg = 1
}

SWEP.IWTracer = "iw4/sniper"
SWEP.IWTracerFMJ = "iw4/sniper_fmj_tracer"

SWEP.Zoom = {
    CanHoldBreath = true,
    IdleSway = 1,
    FovMultiplier = 15 / 65,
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
        Pos = Vector(-4.1227, -6.1542, 0.8672)
    },
    Idle = {Angles = Angle(0, 0, 0), Pos = Vector(0, 0, 0)}
}

SWEP.UniversalSightMounts = {
    att_iw5_scope = {AimPos = Vector(0.0004, 2.3584, -0.0003), AimAngles = Angle(0, 0, 0)},
    att_iw5_acog = {AimPos = Vector(0.0139, 1.1764, 0.1921)},
    att_iw5_thermal = {AimPos = Vector(0.0120, -1.4764, 0.4103)},
    att_iw5_hybrid = {AimPos = Vector(0.0139, -2.2665, 0.0213)},
    att_iw5_hamr = {AimPos = Vector(0.0139, 1.0158, 0.3681)},
    att_iw5_reddot = {
        Bone = "tag_acog_2",
        Position = Vector(0, 0, 0.0936),
        Angles = Angle(0, 0, 0),
        Bodygroups = {},
        AimPos = Vector(0.0139, -1.7776, 0.2967),
        ReticleLocal = Vector(0.7613, -0.0001, 1.1693),
        WorldBone = "tag_acog_2",
        WorldPosition = Vector(0, 0, 0.0936)
    },
    att_iw5_eotech = {
        Bone = "tag_acog_2",
        Position = Vector(0, 0, -0.0292),
        Angles = Angle(0, 0, 0),
        Bodygroups = {},
        AimPos = Vector(0.0139, -0.0645, 0.0603),
        WorldBone = "tag_acog_2",
        WorldPosition = Vector(0, 0, -0.0292)
    },
    att_iw5_barrett_scope = {
        Bone = "tag_acog_2",
        Position = Vector(0.0, -2.5777, -0.264),
        Angles = Angle(0, 0, 0),
        Bodygroups = {},
        AimPos = Vector(-0.0023, 1.8099, -0.1371),
        WorldBone = "tag_acog_2",
        WorldPosition = Vector(0.0, -2.5777, -0.264)
    },
    att_iw5_l118a_scope = {
        Bone = "tag_acog_2",
        Position = Vector(0.0, 0.3829, 2.4915),
        Angles = Angle(0, 0, 0),
        Bodygroups = {},
        AimPos = Vector(0.012, 2.6861, -0.1798),
        WorldBone = "tag_acog_2",
        WorldPosition = Vector(0.0, 0.3829, 2.4915)
    },
    att_iw5_msr_scope = {
        Bone = "tag_acog_2",
        Position = Vector(0.0, 0.2381, 2.3162),
        Angles = Angle(0, 0, 0),
        Bodygroups = {},
        AimPos = Vector(0.012, 1.2856, -0.1525),
        WorldBone = "tag_acog_2",
        WorldPosition = Vector(0.0, 0.2381, 2.3162)
    },
    att_iw5_rsass_scope = {
        Bone = "tag_acog_2",
        Position = Vector(0.0, 0.3829, 2.4264),
        Angles = Angle(0, 0, 0),
        Bodygroups = {},
        AimPos = Vector(0.012, 2.2251, -0.0225),
        WorldBone = "tag_acog_2",
        WorldPosition = Vector(0.0, 0.3829, 2.4264)
    },
    att_iw4_reddot = {Bone = "tag_acog_2", Position = Vector(0, 0, 0), WorldBone = "tag_acog_2", WorldPosition = Vector(0, 0, 0), Angles = Angle(0, 0, 0), Bodygroups = {}, AimPos = Vector(0.0139, -1.7776, 0.3903), ReticleOffset = Vector(1.3433, 0, 1.0757)},
    att_iw4_eotech = {Bone = "tag_acog_2", Position = Vector(0, 0, 0), WorldBone = "tag_acog_2", WorldPosition = Vector(0, 0, 0), Angles = Angle(0, 0, 0), Bodygroups = {}, AimPos = Vector(0.0139, -0.0645, 0.0311)},
    att_iw4_acog = {Bodygroups = {}, AimPos = Vector(0.0139, 1.1764, 0.1921)},
    att_iw4_thermal = {Bodygroups = {}, AimPos = Vector(0.0120, -1.4201, 0.4103)}
}

SWEP.IW5Scope = {
    Model = Model("models/weapons/mwc/c_iw5_as50_scope.mdl"),
    WorldModel = Model("models/weapons/mwc/w_iw5_as50_scope.mdl"),
    HideModel = Model("models/weapons/mwc/c_iw5_as50_scope_hide.mdl"),
    LensMaterial = Material("models/mwc/iw5_as50/lens_rt"),
    Overlay = "models/mwc/iw5_sniper/overlay_us",
    FOV = 15.0,
    Size = 4963.1,
    AimPos = Vector(0.0004, 2.3584, -0.0003),
    Icon = Material("mwc/icons/mw3_as50/weapon")
}

SWEP.Shell = "mwc_shelleject_50bmg"
SWEP.ShellEject = {View = "iw4:shellejects/rifle_view", World = "iw4:shellejects/rifle"}

SWEP.ProceduralMoveBob = true
SWEP.ProceduralIdleSway = true
SWEP.IdleSwayScale = 1
SWEP.IWMotion = {
    StandMove = {0, 0, -0.5}, StandRot = {0, 0, 0},
    StrafeMove = {0, 0.5, 0}, StrafeRot = {0, 0, 5},
    DuckedOfs = {0, 0.8, 0}, DuckedMove = {-0.5, 0, 0}, DuckedRot = {0, 0, 0},
    ProneOfs = {-2, 1.5, 0.8}, ProneMove = {-55, 3, -180}, ProneRot = {0, 220, -200},
    PosMoveRate = 6, PosProneMoveRate = 25, PosRotRate = 6, PosProneRotRate = 30,
    StandMoveMinSpeed = 0, DuckedMoveMinSpeed = 0, ProneMoveMinSpeed = 0, AdsAimPitch = 0
}
SWEP.IWIdle = {
    Hip = {Amount = 15, Speed = 5}, Ads = {Amount = 50, Speed = 1.5},
    CrouchFactor = 1, ProneFactor = 1, MW2 = true
}
SWEP.IWSway = {
    Hip = {MaxAngle = 20, LerpSpeed = 4, PitchScale = -1, YawScale = -1, HorizScale = 0.3, VertScale = 0.1},
    Ads = {MaxAngle = 2, LerpSpeed = 6, PitchScale = 0, YawScale = 0, HorizScale = 0, VertScale = 0}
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

function SWEP:PostAttachment(att)
    BaseClass().PostAttachment(self, att)
    local silenced = self:HasAttachment("att_iw5_silencer_lmg") or self:HasAttachment("att_iw5_silencer") or self:HasAttachment("att_iw4_silencer")
    if silenced and (att.ClassName == "att_iw5_silencer_lmg" or att.ClassName == "att_iw5_silencer" or att.ClassName == "att_iw4_silencer") then
        att.Bodygroups = table.Copy(att.Bodygroups or {})
        att.Bodygroups["tip"] = 1
    end
    self:DoBodygroup("tip", silenced and 1 or 0)
end

require("mwc_ghosts_attachments")
mwc_ghosts_attachments.ConfigureWeapon(SWEP, "iw5", "sniper", {
    Optics = false,
    Families = {fmj = true, xmags = true, silencer = true},
    Mounts = {
        muzzle = {Bone = "tag_silencer", Position = Vector(), Angles = Angle()},
        att_iw5_silencer_lmg = {Bonemerge = true},
        att_iw4_silencer = {Bonemerge = true}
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

local icon = Material("mwc/icons/mw3_as50/weapon")
SWEP.WepSelectIcon = surface.GetTextureID("mwc/icons/mw3_as50/weapon")
killicon.Add("mg_iw5_as50", "mwc/icons/mw3_as50/kill", Color(255, 80, 0, 255))
local ICON_U0, ICON_V0, ICON_U1, ICON_V1 = 26 / 512, 37 / 256, 486 / 512, 219 / 256
local ICON_ASPECT = 2.5275

function SWEP:DrawWeaponSelection(x, y, width, height, alpha)
    local w = math.min(width - 12, (height - 12) * ICON_ASPECT)
    local h = w / ICON_ASPECT
    surface.SetMaterial(icon)
    surface.SetDrawColor(255, 255, 255, alpha)
    surface.DrawTexturedRectUV(x + (width - w) * 0.5, y + (height - h) * 0.5, w, h, ICON_U0, ICON_V0, ICON_U1, ICON_V1)
end
