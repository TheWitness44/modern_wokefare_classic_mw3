AddCSLuaFile()

include("animations.lua")
include("ads_motion.lua")
include("customization.lua")
AddCSLuaFile("mwc_iw4/gun.lua")
include("mwc_iw4/gun.lua")
AddCSLuaFile("mwc_iw4/launcher.lua")
include("mwc_iw4/launcher.lua")

SWEP.Base = "mwc_base"

SWEP.PrintName = "Mk 153 SMAW (MW3)"
SWEP.Category = "Classic CoD"
SWEP.SubCategory = "Launchers"
SWEP.Slot = 4
SWEP.Spawnable = true
SWEP.AdminSpawnable = true
SWEP.UseHands = true
SWEP.HoldType = "RPG"
SWEP.IW4AnimType = "rocketlauncher"
SWEP.IW4WeaponClass = "rocketlauncher"

SWEP.VModel = Model("models/weapons/mwc/c_iw5_smaw.mdl")
SWEP.WorldModel = Model("models/weapons/mwc/w_iw5_smaw.mdl")

SWEP.Trigger = {
    Time = 0
}

SWEP.Primary.Sound = Sound("mwc_iw5.smaw.fire")
SWEP.DryFire = {Game = "iw4", Kind = "smg"}
SWEP.Primary.Ammo = "RPG_Round"
SWEP.Primary.ClipSize = 1
SWEP.Primary.DefaultClip = 2
SWEP.Primary.MaxAmmo = 1
SWEP.Primary.Automatic = true
SWEP.Primary.BurstRounds = 1
SWEP.Primary.BurstDelay = 0
SWEP.Primary.RPM = 56.657
SWEP.CanChamberRound = false
SWEP.CanDisableAimReload = false
SWEP.ReloadRechambers = false
SWEP.MoveSpeedMultiplier = 0.85
SWEP.AdsMoveSpeedMultiplier = 0.8
SWEP.SprintDurationScale = 1

SWEP.Projectile = {Class = "mwc_iw5_hedm_missile"}
SWEP.IW4Missile = {
    Model = Model("models/weapons/mwc/projectile_at4.mdl"),
    Speed = 220 / 0.0254,
    Lifetime = 7,
    Guidance = "none",
    MaxSteeringAccel = 0,
    IgnitionDelay = 0,
    DestabilizationRateTime = 0,
    DestabilizationCurvatureMax = 0,
    DestabilizeDistance = 0,
    ImpactDamage = 1250,
    HeadshotMultiplier = 2,
    InnerDamage = 190,
    OuterDamage = 45,
    Radius = 340,
    ActivateDist = 0,
    LoopSound = "weap_rpg_loop",
    IgnitionSound = nil,
    ExplosionSound = nil,
    DudSound = nil,
    TrailEffect = "smoke/smoke_geotrail_rpg",
    IgnitionEffect = nil,
    ExplosionEffect = nil,
    DudEffect = nil
}

SWEP.ParticleEffects = {
    MuzzleFlash = "",
    MuzzleFlash_Suppressed = "mwb_suppressor_0",
    Ejection = "mwb_shell_eject"
}

SWEP.IW4FlashEffect = {View = "muzzleflashes/at4_flash", World = "muzzleflashes/at4_flash"}

SWEP.Firemodes = {
    {
        Name = "HEDM (Auto Dual-Fuse)",
        FuseMode = "auto",
        OnSet = function(self)
            self.Primary.Automatic = true
            return "Firemode_Auto"
        end
    },
    {
        Name = "HEDM (Quick / Instant)",
        FuseMode = "quick",
        OnSet = function(self)
            self.Primary.Automatic = true
            return "Firemode_Auto"
        end
    },
    {
        Name = "HEDM (Delay / Breach)",
        FuseMode = "delay",
        OnSet = function(self)
            self.Primary.Automatic = true
            return "Firemode_Auto"
        end
    }
}

SWEP.IWSpread = {Stand = {5, 6}, Ducked = {3.5, 6}, Prone = {2, 6},
    DecayRate = 2.5, FireAdd = 0.4, TurnAdd = 0, MoveAdd = 2.3, DuckedDecay = 1.375, ProneDecay = 1.6,
    Ads = 1.7}
SWEP.Cone = {Hip = 0.6, Ads = 0, Increase = 0.012, AdsMultiplier = 0, Max = 1.4, DecaySpeed = 0.8}

SWEP.Recoil = {
    ViewKick = {
        Hip = {Pitch = {100, 150}, Yaw = {-50, -80}, CenterSpeed = 1500},
        Ads = {Pitch = {20, 95}, Yaw = {-10, 30}, CenterSpeed = 2500}
    },
    GunKick = {
        Hip = {Pitch = {-5, -3}, Yaw = {-15, 15}, Accel = 250, SpeedMax = 500, SpeedDecay = 15, StaticDecay = 1},
        Ads = {Pitch = {-30, -20}, Yaw = {-17, 17}, Accel = 250, SpeedMax = 1000, SpeedDecay = 10, StaticDecay = 1},
        MaxPitch = 30,
        MaxYaw = 30
    },
    Shake = 0.5, AdsShakeMultiplier = 0.5
}

SWEP.Bullet = {
    Damage = {1000, 0},
    DropOffStartRange = 999999 * 0.0254,
    EffectiveRange = 0,
    Range = 200,
    Tracer = false,
    NumBullets = 1,
    PhysicsMultiplier = 1,
    HeadshotMultiplier = 1,
    Penetration = {
        DamageMultiplier = 1,
        MaxCount = 2,
        Thickness = 0
    }
}

SWEP.Zoom = {
    CanHoldBreath = false,
    IdleSway = 1,
    FovMultiplier = 0.846154,
    ViewModelFovMultiplier = 1,
    BreathingMultiplier = 1,
    MovementMultiplier = 1,
    AdsZoomInFrac = 0.5,
    AdsZoomOutFrac = 0.1,
    AdsViewBobMult = 0,
    Blur = {EyeFocusDistance = 10}
}

SWEP.WorldModelOffsets = {
    Bone = "ValveBiped.Bip01_R_Hand",
    Angles = Angle(0, 0, 0),
    Pos = Vector(0, 0, 0)
}

SWEP.ViewModelOffsets = {
    Aim = {
        Angles = Angle(-2.7948, -25.0263, 35.3294),
        Pos = Vector(-1.406, -4.3707, -0.7955)
    },
    Idle = {
        Angles = Angle(0, 0, 0),
        Pos = Vector(0, 0, 0)
    }
}

SWEP.UniversalSightMounts = {
    att_iw5_reddot = {Bodygroups = {}, AimPos = Vector(1.2754, 0.1384, 0.3325), AimAngles = Angle(-2.7948, -25.0263, 35.3294)},
    att_iw5_eotech = {Bodygroups = {}, AimPos = Vector(1.1327, 0.8302, -0.0790), AimAngles = Angle(-2.7948, -25.0263, 35.3294)},
    att_iw5_acog = {Bodygroups = {}, AimPos = Vector(0.5559, 2.0940, -0.1915), AimAngles = Angle(-2.7948, -25.0263, 35.3294)},
    att_iw5_thermal = {Bodygroups = {}, AimPos = Vector(2.5493, -3.8272, 1.8071), AimAngles = Angle(-2.7948, -25.0263, 35.3294)},
    att_iw4_reddot = {Bone = "tag_red_dot", Position = Vector(-0.0117, 0.7347, -0.2268), WorldPosition = Vector(-0.0117, 0.7347, -0.2268), Angles = Angle(0, 0, 0), Bodygroups = {}, AimPos = Vector(1.3786, -0.5098, 0.7332), AimAngles = Angle(-2.7948, -25.0263, 35.3294), ReticleOffset = Vector(1.3433, 0, 1.0757)},
    att_iw4_eotech = {Bone = "tag_eotech", Position = Vector(-0.0145, 0.0081, -0.1023), WorldPosition = Vector(-0.0145, 0.0081, -0.1023), Angles = Angle(0, 0, 0), Bodygroups = {}, AimPos = Vector(1.0844, 0.8340, 0.0127), AimAngles = Angle(-2.7948, -25.0263, 35.3294)},
    att_iw4_acog = {Bone = "tag_acog_2", Position = Vector(0.0685, 0.1460, -0.0206), WorldPosition = Vector(0.0685, 0.1460, -0.0206), Angles = Angle(0, 0, 0), Bodygroups = {}, AimPos = Vector(0.5391, 1.9339, -0.1688), AimAngles = Angle(-2.7948, -25.0263, 35.3294)},
    att_iw4_thermal = {Bone = "tag_thermal_scope", Position = Vector(0.1967, 1.0664, -0.0785), WorldPosition = Vector(0.1967, 1.0664, -0.0785), Angles = Angle(0, 0, 0), Bodygroups = {}, AimPos = Vector(2.6927, -4.8709, 2.0758), AimAngles = Angle(-2.7948, -25.0263, 35.3294)},
}

SWEP.ProceduralMoveBob = true
SWEP.ProceduralIdleSway = true
SWEP.IdleSwayScale = 1
SWEP.IWMotion = {
    StandMove = {0, 0, -0.5}, StandRot = {0, 0, 0},
    StrafeMove = {0, 0, 0}, StrafeRot = {0, 0, 0},
    DuckedOfs = {0, 0.8, 0}, DuckedMove = {-0.5, 0, 0}, DuckedRot = {0, 0, 0},
    ProneOfs = {-2, 1, -1}, ProneMove = {-120, 3, -100}, ProneRot = {0, 300, -300},
    PosMoveRate = 6, PosProneMoveRate = 25, PosRotRate = 6, PosProneRotRate = 30,
    StandMoveMinSpeed = 0, DuckedMoveMinSpeed = 0, ProneMoveMinSpeed = 0,
    AdsAimPitch = 0
}
SWEP.IWIdle = {
    Hip = {Amount = 15, Speed = 5}, Ads = {Amount = 25, Speed = 1},
    CrouchFactor = 0.5, ProneFactor = 0.15, MW2 = true
}
SWEP.IWSway = {
    Hip = {MaxAngle = 30, LerpSpeed = 6, PitchScale = 0.1, YawScale = 0.1, HorizScale = 0.1, VertScale = 0.1},
    Ads = {MaxAngle = 30, LerpSpeed = 6, PitchScale = 0.1, YawScale = 0.1, HorizScale = 0.1, VertScale = 0.1}
}

SWEP.ClassicSprintLoop = true
SWEP.DisableTacStance = true

require("mwc_ghosts_attachments")
mwc_ghosts_attachments.ConfigureWeapon(SWEP, "iw4", "launcher", {
})

if SERVER then return end

SWEP.WepSelectIcon = surface.GetTextureID("mwc/icons/mw3_smaw/weapon")
SWEP.IW4Icon = {Material("mwc/icons/mw3_smaw/weapon"), 26, 43, 486, 212}
killicon.Add("mwc_iw5_smaw", "mwc/icons/mw3_smaw/kill", Color(255, 80, 0, 255))
