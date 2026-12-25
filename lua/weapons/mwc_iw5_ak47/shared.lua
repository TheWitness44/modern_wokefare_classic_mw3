AddCSLuaFile()

include("animations.lua")
include("ads_motion.lua")
include("customization.lua")

SWEP.Base = "mwc_base"
SWEP.SourceGame = "iw5"
SWEP.GhostsAttachmentClass = "ar"
SWEP.GhostsAttachmentMounts = {att_iw4_silencer = {Bonemerge = true}}

SWEP.UniversalSightMounts = {
    att_iw5_reddot = {
        Bone = "tag_red_dot",
        Bodygroups = {sight = 1},
        AimPos = Vector(0.0078, 1.1767, -0.8625),
        AimAng = Angle(-0.0, 0.0, 0.0)
    },
    att_iw4_reddot = {
        Bone = "tag_red_dot",
        Position = Vector(0.0, -0.7709, 0.0),
        WorldPosition = Vector(0.0, -0.7709, 0.0),
        ReticleLocal = Vector(0.5724, 0.0, 1.0757),
        Bodygroups = {sight = 1},
        AimPos = Vector(0.0078, 1.9476, -0.8625),
        AimAng = Angle(-0.0, 0.0, 0.0)
    },
    att_iw5_eotech = {
        Bone = "tag_eotech",
        Bodygroups = {sight = 1},
        AimPos = Vector(0.0078, 1.8232, -1.1444),
        AimAng = Angle(-0.0, 0.0, 0.0)
    },
    att_iw4_eotech = {
        Bone = "tag_eotech",
        Position = Vector(0.0, -0.9098, 0.0),
        WorldPosition = Vector(0.0, -0.9098, 0.0),
        Bodygroups = {sight = 1},
        AimPos = Vector(0.0078, 2.733, -1.1444),
        AimAng = Angle(-0.0, 0.0, 0.0)
    },
    att_iw5_acog = {
        Bone = "tag_acog_2",
        Bodygroups = {sight = 1},
        AimPos = Vector(0.0001, 4.0504, -0.8429),
        AimAng = Angle(-0.0, 0.0, 0.0)
    },
    att_iw4_acog = {
        Bone = "tag_acog_2",
        Position = Vector(0.0, -0.8459, 0.0),
        WorldPosition = Vector(0.0, -0.8459, 0.0),
        Bodygroups = {sight = 1},
        AimPos = Vector(0.0001, 4.8963, -0.8429),
        AimAng = Angle(-0.0, 0.0, 0.0)
    },
    att_iw5_thermal = {
        Bone = "tag_thermal_scope",
        Bodygroups = {sight = 1},
        AimPos = Vector(0.0008, 0.3704, -0.8337),
        AimAng = Angle(-0.0, 0.0, 0.0)
    },
    att_iw4_thermal = {
        Bone = "tag_thermal_scope",
        Bodygroups = {sight = 1},
        AimPos = Vector(0.0008, 0.4266, -0.8337),
        AimAng = Angle(-0.0, 0.0, 0.0)
    },
    att_iw5_hybrid = {
        Bone = "tag_magnifier",
        Bodygroups = {sight = 1},
        AimPos = Vector(0.0078, 0.0153, -1.0198),
        AimAng = Angle(-0.0, 0.0, 0.0)
    },
    att_iw5_hamr = {
        Bone = "tag_hamr_hybrid",
        Bodygroups = {sight = 1},
        AimPos = Vector(0.0008, 3.8898, -0.7128),
        AimAng = Angle(-0.0, 0.0, 0.0)
    }
}

SWEP.PrintName = "AK Hybrid (MW3)"
SWEP.Category = "Classic CoD"
SWEP.SubCategory = "Assault Rifles"
SWEP.Spawnable = true
SWEP.AdminSpawnable = true
SWEP.UseHands = true

SWEP.VModel = Model("models/weapons/mwc/c_iw5_ak47.mdl")
SWEP.WorldModel = Model("models/weapons/mwc/w_iw5_ak47.mdl")

SWEP.Trigger = {
    Time = 0
}

SWEP.Slot = 2
SWEP.HoldType = "Rifle"

SWEP.Primary.Sound = Sound("mwc_iw5.ak47.fire")
SWEP.SuppressedSound = Sound("mwc_iw5.silenced.fire")
SWEP.DryFire = {Game = "iw5", Kind = "rifle"}
SWEP.Primary.Ammo = "ar2"
SWEP.Primary.ClipSize = 30
SWEP.Primary.DefaultClip = SWEP.Primary.ClipSize * 4
SWEP.Primary.MaxAmmo = 180
SWEP.Primary.Automatic = true
SWEP.Primary.BurstRounds = 1
SWEP.Primary.BurstDelay = 0
SWEP.Primary.RPM = 650
SWEP.CanChamberRound = false
SWEP.CanDisableAimReload = false
SWEP.ReloadRechambers = false

SWEP.Secondary.ClipSize = 1
SWEP.Secondary.DefaultClip = 0
SWEP.Secondary.Automatic = false

SWEP.Projectile = {
    Class = "mwc_bullet",
    Speed = 28150,
    Gravity = 8,
    Penetrate = true
}

SWEP.ParticleEffects = {
    MuzzleFlash = "mwb_muzzle_ar_0",
    MuzzleFlash_Suppressed = "mwb_suppressor_0",
    Ejection = "mwb_shell_eject",
    Overheating = "AC_muzzle_pistol_smoke_barrel"
}

SWEP.GhostsMuzzleFX = {Class = "ar", ViewAttachment = "muzzle", WorldAttachment = "muzzle"}

SWEP.Firemodes = {
    {
        Name = "Automatic",
        OnSet = function(self)
            self.Primary.Automatic = true
            self.Primary.BurstRounds = 1
            self.Primary.BurstDelay = 0
            return "Firemode_Auto"
        end
    },
    {
        Name = "Semi Auto",
        OnSet = function(self)
            self.Primary.Automatic = false
            self.Primary.BurstRounds = 1
            self.Primary.BurstDelay = 0
            return "Firemode_Semi"
        end
    }
}

SWEP.BarrelSmoke = {
    Particle = "AC_muzzle_minigun_smoke_barrel",
    Attachment = "muzzle",
    ShotTemperatureIncrease = 25,
    TemperatureThreshold = 100,
    TemperatureCooldown = 65
}

SWEP.IWSpread = {
    Stand = {3.5, 7.0},
    Ducked = {3.0, 6.0},
    Prone = {2.5, 5.0},
    DecayRate = 4.0,
    FireAdd = 0.6,
    TurnAdd = 0.0,
    MoveAdd = 5.0,
    DuckedDecay = 1.05,
    ProneDecay = 1.1,
    Ads = 0.0
}

SWEP.AdsMoveSpeedMultiplier = 1.0

SWEP.Cone = {
    Hip = 2.0,
    Ads = 0.0,
    Increase = 0.4,
    AdsMultiplier = 0.0,
    Max = 4
}

SWEP.Recoil = {
    ViewKick = {
        Hip = {Pitch = {-20.0, 40.0}, Yaw = {30.0, -30.0}, CenterSpeed = 1500.0},
        Ads = {Pitch = {-30.0, 60.0}, Yaw = {60.0, -60.0}, CenterSpeed = 1400.0}
    },
    GunKick = {
        Hip = {Pitch = {5.0, -15.0}, Yaw = {5.0, -5.0}, Accel = 800.0, SpeedMax = 2000.0, SpeedDecay = 16.0, StaticDecay = 20.0},
        Ads = {Pitch = {-25.0, 0.0}, Yaw = {0.0, -25.0}, Accel = 900.0, SpeedMax = 2000.0, SpeedDecay = 32.0, StaticDecay = 40.0},
        MaxPitch = 8.0,
        MaxYaw = 25.0
    },
    Shake = 0.65,
    AdsShakeMultiplier = 0.5
}

SWEP.Bullet = {
    Damage = {49, 39},
    EffectiveRange = 13.97,
    DropOffStartRange = 31.75,
    Range = 250,
    Tracer = true,
    NumBullets = 1,
    PhysicsMultiplier = 1,
    HeadshotMultiplier = 1.4 / 2,
    GhostsLocationDamage = {
        [HITGROUP_GENERIC] = 1, [HITGROUP_HEAD] = 1.4, [HITGROUP_CHEST] = 1, [HITGROUP_STOMACH] = 1,
        [HITGROUP_LEFTARM] = 1, [HITGROUP_RIGHTARM] = 1, [HITGROUP_LEFTLEG] = 1, [HITGROUP_RIGHTLEG] = 1,
        LowerArm = 0.8, LowerLeg = 0.8
    },
    Penetration = {
        DamageMultiplier = 1,
        MaxCount = 3,
        Thickness = 18
    }
}

SWEP.Zoom = {
    CanHoldBreath = false,
    IdleSway = 1,
    FovMultiplier = 50.0 / 65,
    GhostsADSFOV = false,
    GhostsADSFOVAlt = false,
    ViewModelFovMultiplier = 1,
    BreathingMultiplier = 1,
    MovementMultiplier = 0,
    AdsZoomInFrac = 0.5,
    AdsZoomOutFrac = 0.4,
    Blur = {EyeFocusDistance = 10}
}

SWEP.WorldModelOffsets = {
    Bone = "ValveBiped.Bip01_R_Hand",
    Angles = Angle(0, 0, 0),
    Pos = Vector(0, 0, 0)
}

SWEP.ViewModelOffsets = {
    Aim = {
        Angles = Angle(0.1504, 0.0, 0.0),
        Pos = Vector(-2.5438, -3.5352, 0.7802)
    },
    Idle = {
        Angles = Angle(0, 0, 0),
        Pos = Vector(0, 0, 0)
    }
}

SWEP.HybridAimPos = Vector(0.0078, -1.4527, -1.0198)
SWEP.HybridAimAngles = Angle(-0.0, 0.0, 0.0)

SWEP.Shell = "mwc_shelleject_556"
SWEP.ShellEject = {View = "iw4:shellejects/rifle_view", World = "iw4:shellejects/rifle"}

SWEP.ProceduralMoveBob = true
SWEP.ProceduralIdleSway = true
SWEP.IdleSwayScale = 1

SWEP.IWMotion = {
    StandMove = {0, 0, -0.5}, StandRot = {0, 0, 0},
    StrafeMove = {0, 0.5, 0}, StrafeRot = {0, 0, 5},
    DuckedOfs = {0, 0.8, 0}, DuckedMove = {-0.5, 0, 0}, DuckedRot = {0, 0, 0},
    ProneOfs = {-2, 1.5, 0}, ProneMove = {-160, 3, -120}, ProneRot = {0, 300, -300},
    PosMoveRate = 6, PosProneMoveRate = 25, PosRotRate = 6, PosProneRotRate = 30,
    StandMoveMinSpeed = 0, DuckedMoveMinSpeed = 0, ProneMoveMinSpeed = 0,
    AdsAimPitch = 0
}

SWEP.IWIdle = {
    Hip = {Amount = 15, Speed = 5}, Ads = {Amount = 15, Speed = 1.5},
    CrouchFactor = 1, ProneFactor = 0.4, AdsLerp = {Start = 0.35, Time = 6.0}
}

SWEP.IWSway = {
    Hip = {MaxAngle = 20.0, LerpSpeed = 4.0, PitchScale = -1.0, YawScale = -1.0, HorizScale = 0.3, VertScale = 0.1},
    Ads = {MaxAngle = 1.25, LerpSpeed = 6.0, PitchScale = 0.1, YawScale = 0.1, HorizScale = 0.14, VertScale = 0.25}
}

SWEP.ClassicSprintLoop = true
SWEP.DisableTacStance = true

local function BaseClass()
    return weapons.GetStored("mwc_base")
end

function SWEP:GetTranslatedAnimIndex(index)
    index = BaseClass().GetTranslatedAnimIndex(self, index)
    if self:GetAimDelta() > 0.5 and index == "Fire" then
        return "Fire_Ads"
    end
    return index
end

function SWEP:GetIdleAnimation()
    if self:HasFlag("Sprinting") then
        if self:HasFlag("UsingUnderbarrel") then return "Underbarrel_Sprint_Loop" end
        return self:HasFlag("SuperSprint") and "Super_Sprint_Loop" or "Sprint_Loop"
    end
    if self:HasFlag("UsingUnderbarrel") then return "Underbarrel_Idle" end
    return "Idle"
end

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

local icon = Material("mwc/icons/mw3_ak47/weapon")
SWEP.WepSelectIcon = surface.GetTextureID("mwc/icons/mw3_ak47/weapon")
killicon.Add("mwc_iw5_ak47", "mwc/icons/mw3_ak47/kill", Color(255, 80, 0, 255))

local ICON_U0, ICON_V0, ICON_U1, ICON_V1 = 3 / 512, 30 / 256, 299 / 512, 146 / 256
local ICON_ASPECT = (299 - 3) / (146 - 30)

function SWEP:DrawWeaponSelection(x, y, width, height, alpha)
    local w = math.min(width - 12, (height - 12) * ICON_ASPECT)
    local h = w / ICON_ASPECT
    surface.SetMaterial(icon)
    surface.SetDrawColor(255, 255, 255, alpha)
    surface.DrawTexturedRectUV(x + (width - w) * 0.5, y + (height - h) * 0.5, w, h, ICON_U0, ICON_V0, ICON_U1, ICON_V1)
end
