AddCSLuaFile()

include("animations.lua")
include("ads_motion.lua")
include("customization.lua")

SWEP.Base = "mwc_base"

SWEP.UniversalSightMounts = {
    att_iw5_eotech = {
        Bone = "tag_red_dot",
        Position = Vector(0, 1.967, -0.0304),
        WorldPosition = Vector(0, -0.183, -0.116),
        Bodygroups = {sight = 0},
        AimPos = Vector(-0.005, -3.2837, -1.2241),
        AimAng = Angle(0, 0, 0)
    },
    att_iw5_thermal = {
        Bone = "tag_red_dot",
        Position = Vector(0, -0.797, 0.2025),
        WorldPosition = Vector(0, 0.0445, -0.116),
        Bodygroups = {sight = 1},
        AimPos = Vector(-0.0065, -3.4359, -0.9284),
        AimAng = Angle(0, 0, 0)
    },
    att_iw5_hybrid = {
        Bone = "tag_magnifier",
        Bodygroups = {sight = 0},
        AimPos = Vector(-0.0039, -5.90, -1.097),
        AimAng = Angle(0, 0, 0)
    },
    att_iw5_hamr = {
        Bone = "tag_hamr_hybrid",
        Bodygroups = {sight = 1},
        AimPos = Vector(-0.005, -1.5692, -0.9175),
        AimAng = Angle(0, 0, 0)
    },
    att_ghosts_cqt = {
        Bone = "tag_red_dot",
        Position = Vector(-0.207574, 0, 0),
        Angles = Angle(0, 0, 0),
        Bodygroups = {},
        Slide = Vector(0, 4.608, 0.025),
        AimPos = Vector(-0.00141, -2.08438, -0.92647),
        WorldPosition = Vector(-0.207574, 0, 0.192)
    }
}

SWEP.PrintName = "MK14 EBR (BR)"
SWEP.Category = "Classic CoD"
SWEP.SubCategory = "Battle Rifles"
SWEP.Spawnable = true
SWEP.AdminSpawnable = true
SWEP.UseHands = true

SWEP.VModel = Model("models/weapons/mwc/c_mk14.mdl")
SWEP.WorldModel = Model("models/weapons/mwc/w_mk14.mdl")

SWEP.Trigger = {
    Time = 0
}

SWEP.Slot = 2
SWEP.HoldType = "Rifle"

SWEP.Primary.Sound = Sound("mwc_iw5.mk14.fire")
SWEP.DryFire = {Game = "iw5", Kind = "rifle"}
SWEP.Primary.Ammo = "ar2"
SWEP.Primary.ClipSize = 20
SWEP.Primary.DefaultClip = SWEP.Primary.ClipSize * 4
SWEP.Primary.MaxAmmo = 120
SWEP.Primary.Automatic = true
SWEP.Primary.BurstRounds = 1
SWEP.Primary.BurstDelay = 0
SWEP.Primary.RPM = 700
SWEP.CanChamberRound = false
SWEP.CanDisableAimReload = false
SWEP.ReloadRechambers = false

SWEP.Secondary.ClipSize = 1
SWEP.Secondary.DefaultClip = 0
SWEP.Secondary.Automatic = false

SWEP.Projectile = {
    Class = "mwc_bullet",
    Speed = 32283,
    Gravity = 8,
    Penetrate = true
}

SWEP.ParticleEffects = {
    MuzzleFlash = "mwb_muzzle_sr_0",
    MuzzleFlash_Suppressed = "mwb_suppressor_0",
    Ejection = "mwb_shell_eject",
    Overheating = "AC_muzzle_pistol_smoke_barrel"
}

SWEP.GhostsMuzzleFX = {Class = "dmr", ViewAttachment = "muzzle", WorldAttachment = "muzzle"}

SWEP.Firemodes = {
    {
        Name = "Automatic",
        OnSet = function(self)
            self.Primary.Automatic = true
            self.Primary.BurstRounds = 1
            self.Primary.BurstDelay = 0
            self.Bullet.Damage = {40, 30}
            return "Firemode_Auto"
        end
    },
    {
        Name = "2-Round Burst",
        OnSet = function(self)
            self.Primary.Automatic = false
            self.Primary.BurstRounds = 2
            self.Primary.BurstDelay = 0.5
            self.Bullet.Damage = {55, 30}
            return "Firemode_Semi"
        end
    },
    {
        Name = "Semi Auto",
        OnSet = function(self)
            self.Primary.Automatic = false
            self.Primary.BurstRounds = 1
            self.Primary.BurstDelay = 0
            self.Bullet.Damage = {40, 30}
            return "Firemode_Semi"
        end
    }
}

SWEP.BarrelSmoke = {
    Particle = "AC_muzzle_minigun_smoke_barrel",
    Attachment = "muzzle",
    ShotTemperatureIncrease = 30,
    TemperatureThreshold = 100,
    TemperatureCooldown = 65
}

SWEP.IWSpread = {Stand = {5, 9}, Ducked = {4.5, 8}, Prone = {4, 7},
    DecayRate = 4, FireAdd = 0.6, TurnAdd = 0, MoveAdd = 5, DuckedDecay = 1.05, ProneDecay = 1.1,
    Ads = 0}
SWEP.AdsMoveSpeedMultiplier = 1
SWEP.Cone = {
    Hip = 2.0,
    Ads = 0.0,
    Increase = 0.5,
    AdsMultiplier = 0.0,
    Max = 4
}

SWEP.Recoil = {
    ViewKick = {
        Hip = {Pitch = {-20, 70}, Yaw = {50, -50}, CenterSpeed = 1400},
        Ads = {Pitch = {-20, 70}, Yaw = {50, -50}, CenterSpeed = 1400}
    },
    GunKick = {
        Hip = {Pitch = {5, -15}, Yaw = {5, -5}, Accel = 800, SpeedMax = 2000, SpeedDecay = 16, StaticDecay = 20},
        Ads = {Pitch = {5, 15}, Yaw = {-5, 10}, Accel = 800, SpeedMax = 2000, SpeedDecay = 32, StaticDecay = 40},
        MaxPitch = 8,
        MaxYaw = 25
    },
    Shake = 0.8, AdsShakeMultiplier = 0.6
}

SWEP.Bullet = {
    Damage = {40, 30},
    EffectiveRange = 100,
    DropOffStartRange = 50,
    Range = 250,
    Tracer = true,
    NumBullets = 1,
    PhysicsMultiplier = 1,
    HeadshotMultiplier = 1.0,
    Penetration = {
        DamageMultiplier = 1,
        MaxCount = 3,
        Thickness = 22
    }
}

SWEP.Zoom = {
    CanHoldBreath = false,
    IdleSway = 1,
    FovMultiplier = 50 / 65,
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
        Angles = Angle(0, 0, 0),
        Pos = Vector(-3.6981, -4.8588, 1.4979)
    },
    Idle = {
        Angles = Angle(0, 0, 0),
        Pos = Vector(0, 0, 0)
    }
}

SWEP.HybridAimPos = Vector(-0.0039, -7.35, -1.097)
SWEP.HybridAimAngles = Angle(0, 0, 0)

SWEP.Shell = "mwc_shelleject_308"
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
    Hip = {Amount = 15, Speed = 5}, Ads = {Amount = 20, Speed = 1.5},
    CrouchFactor = 1, ProneFactor = 0.4, AdsLerp = {Start = 0.25, Time = 4}
}
SWEP.IWSway = {
    Hip = {MaxAngle = 20, LerpSpeed = 4, PitchScale = -1, YawScale = -1, HorizScale = 0.3, VertScale = 0.1},
    Ads = {MaxAngle = 1.25, LerpSpeed = 6, PitchScale = 0.1, YawScale = 0.1, HorizScale = 0.14, VertScale = 0.25}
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

function SWEP:PostAttachment(attachment)
    self:DoBodygroup("bottom", 1)
end

SWEP.MK14OpticRail = {
    Height = {default = 0.2025, att_ghosts_variable_zoom = -0.0914, att_ghosts_eotech = -0.0914,
        att_iw7_reflex = -0.0661, att_iw7_elo = -0.0661, att_iw7_scout = -0.0661, att_iw7_thermal = -0.0661,
        att_iw4_acog = -0.0661, att_iw4_eotech = -0.0661},
    Forward = {default = 3.1, att_ghosts_reflex = -0.8485, att_ghosts_acog = -1.2285,
        att_ghosts_thermal_hybrid = -1.1385, att_iw4_thermal = -0.797,
        att_iw7_reflex = 3.394, att_iw7_elo = 3.175, att_iw7_phase = 0.3935, att_iw4_acog = 1.934,
        att_iw4_eotech = 1.967},
    World = {
        Height = -0.116,
        Forward = {default = 0, att_ghosts_reflex = -0.007, att_ghosts_acog = -0.387, att_ghosts_thermal_hybrid = -0.297,
            att_iw4_thermal = 0.0445, att_iw7_reflex = 1.045, att_iw7_elo = 0.849, att_iw7_phase = 1.236,
            att_iw4_acog = -0.245, att_iw4_eotech = -0.183}
    },
    Bodygroups = {default = {sight = 1}, att_ghosts_variable_zoom = {}, att_ghosts_eotech = {},
        att_iw7_reflex = {}, att_iw7_elo = {}, att_iw7_scout = {}, att_iw7_thermal = {}, att_iw4_acog = {},
        att_iw4_eotech = {}}
}

SWEP.MK14MuzzleMount = {Bone = "tag_silencer", Position = Vector(0, 0, 0.1578), Angles = Angle()}

require("mwc_ghosts_attachments")
mwc_ghosts_attachments.ConfigureWeapon(SWEP, "iw5", "ar", {
    Optics = true,
    OpticRail = SWEP.MK14OpticRail,
    Families = {silencer = true, barrelrange = true, flashsuppress = true, xmags = true, fmj = true},
    Mounts = {muzzle = SWEP.MK14MuzzleMount}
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

local icon = Material("mwc/icons/mw3_mk14/weapon")
SWEP.WepSelectIcon = surface.GetTextureID("mwc/icons/mw3_mk14/weapon")
killicon.Add("mwc_mk14", "mwc/icons/mw3_mk14/kill", Color(255, 80, 0, 255))

local ICON_U0, ICON_V0, ICON_U1, ICON_V1 = 2 / 512, 37 / 256, 299 / 512, 142 / 256
local ICON_ASPECT = 297 / 105

function SWEP:DrawWeaponSelection(x, y, width, height, alpha)
    local w = math.min(width - 12, (height - 12) * ICON_ASPECT)
    local h = w / ICON_ASPECT
    surface.SetMaterial(icon)
    surface.SetDrawColor(255, 255, 255, alpha)
    surface.DrawTexturedRectUV(x + (width - w) * 0.5, y + (height - h) * 0.5, w, h, ICON_U0, ICON_V0, ICON_U1,
        ICON_V1)
end
