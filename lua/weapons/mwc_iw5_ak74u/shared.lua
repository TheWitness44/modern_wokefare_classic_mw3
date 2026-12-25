AddCSLuaFile()

include("animations.lua")
include("ads_motion.lua")
include("customization.lua")
AddCSLuaFile("mwc_iw4/akimbo.lua")
include("mwc_iw4/akimbo.lua")

SWEP.Base = "mwc_base"
SWEP.SourceGame = "iw5"
SWEP.GhostsAttachmentClass = "ar"
SWEP.GhostsAttachmentMounts = {att_iw4_silencer = {Bonemerge = true}}

SWEP.UniversalSightMounts = {
    att_iw5_reddot = {
        Bone = "tag_red_dot",
        AimPos = Vector(-0.0067, 0.4720, -0.4895),
        AimAng = Angle(0, 0, 0)
    },
    att_iw4_reddot = {
        Bone = "tag_red_dot",
        AimPos = Vector(-0.0067, 0.4720, -0.4895),
        AimAng = Angle(0, 0, 0)
    },
    att_iw5_eotech = {
        Bone = "tag_eotech",
        AimPos = Vector(-0.0067, 1.5079, -0.9302),
        AimAng = Angle(0, 0, 0)
    },
    att_iw4_eotech = {
        Bone = "tag_eotech",
        AimPos = Vector(-0.0067, 1.5079, -0.9302),
        AimAng = Angle(0, 0, 0)
    },
    att_iw5_acog = {
        Bone = "tag_acog_2",
        AimPos = Vector(-0.0067, 3.0494, -0.6043),
        AimAng = Angle(0, 0, 0)
    },
    att_iw4_acog = {
        Bone = "tag_acog_2",
        AimPos = Vector(-0.0067, 3.0494, -0.6043),
        AimAng = Angle(0, 0, 0)
    },
    att_iw5_thermal = {
        Bone = "tag_thermal_scope",
        AimPos = Vector(-0.0095, 2.4247, -0.4120),
        AimAng = Angle(0, 0, 0)
    },
    att_iw4_thermal = {
        Bone = "tag_thermal_scope",
        AimPos = Vector(-0.0095, 2.4810, -0.4120),
        AimAng = Angle(0, 0, 0)
    },
    att_iw5_hamr = {
        Bone = "tag_hamr_hybrid",
        AimPos = Vector(-0.0067, 2.9281, -0.4727),
        AimAng = Angle(0, 0, 0)
    }
}

SWEP.PrintName = "AKS-74u (MW3)"
SWEP.Category = "Classic CoD"
SWEP.SubCategory = "Carbines"
SWEP.Slot = 2
SWEP.Spawnable = true
SWEP.AdminSpawnable = true
SWEP.UseHands = true
SWEP.HoldType = "Rifle"
SWEP.IW4AnimType = "autorifle"
SWEP.IW4WeaponClass = "rifle"

SWEP.VModel = Model("models/weapons/mwc/c_iw5_ak74u.mdl")
SWEP.WorldModel = Model("models/weapons/mwc/w_iw5_ak74u.mdl")

SWEP.Trigger = {Time = 0}

SWEP.Primary.Sound = Sound("mwc_iw5.ak74u.fire")
SWEP.SuppressedSound = Sound("mwc_iw5.silenced.fire")
SWEP.AkimboSound = Sound("mwc_iw5.ak74u.fire")
SWEP.AkimboSuppressedSound = Sound("mwc_iw5.silenced.fire")
SWEP.DryFire = {Game = "iw5", Kind = "rifle"}
SWEP.Primary.Ammo = "ar2"
SWEP.Primary.ClipSize = 30
SWEP.Primary.DefaultClip = SWEP.Primary.ClipSize * 4
SWEP.Primary.MaxAmmo = 180
SWEP.Primary.Automatic = true
SWEP.Primary.BurstRounds = 1
SWEP.Primary.BurstDelay = 0
SWEP.Primary.RPM = 800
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
    Stand = {3.0, 7.0},
    Ducked = {2.5, 6.0},
    Prone = {2.0, 5.0},
    DecayRate = 4.0,
    FireAdd = 0.6,
    TurnAdd = 0.0,
    MoveAdd = 5.0,
    DuckedDecay = 1.05,
    ProneDecay = 1.1,
    Ads = 0.0
}

SWEP.AdsMoveSpeedMultiplier = 1.5

SWEP.Cone = {
    Hip = 1.8,
    Ads = 0.0,
    Increase = 0.35,
    AdsMultiplier = 0.0,
    Max = 3.8
}

SWEP.Recoil = {
    ViewKick = {
        Hip = {Pitch = {-20.0, 65.0}, Yaw = {65.0, -65.0}, CenterSpeed = 1600.0},
        Ads = {Pitch = {-20.0, 65.0}, Yaw = {65.0, -65.0}, CenterSpeed = 1600.0}
    },
    GunKick = {
        Hip = {Pitch = {5.0, -15.0}, Yaw = {5.0, -5.0}, Accel = 800.0, SpeedMax = 2000.0, SpeedDecay = 16.0, StaticDecay = 20.0},
        Ads = {Pitch = {5.0, 15.0}, Yaw = {-5.0, 10.0}, Accel = 800.0, SpeedMax = 2000.0, SpeedDecay = 32.0, StaticDecay = 40.0},
        MaxPitch = 8.0,
        MaxYaw = 25.0
    },
    Shake = 0.65,
    AdsShakeMultiplier = 0.5
}

SWEP.Bullet = {
    Damage = {40, 20},
    EffectiveRange = 12.7,
    DropOffStartRange = 22.86,
    Range = 220,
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
        Thickness = 15
    }
}

SWEP.Zoom = {
    CanHoldBreath = false,
    IdleSway = 1,
    FovMultiplier = 55.0 / 65,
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
        Angles = Angle(0.2973, 0.0385, -0.0001),
        Pos = Vector(-2.5335, -4.6420, 0.3797)
    },
    Idle = {
        Angles = Angle(0, 0, 0),
        Pos = Vector(0, 0, 0)
    }
}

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
    CrouchFactor = 1, ProneFactor = 0.4, AdsLerp = {Start = 0.25, Time = 5.0}
}

SWEP.IWSway = {
    Hip = {MaxAngle = 20.0, LerpSpeed = 4.0, PitchScale = -1.0, YawScale = -1.0, HorizScale = 0.3, VertScale = 0.1},
    Ads = {MaxAngle = 2.0, LerpSpeed = 6.0, PitchScale = 0.1, YawScale = 0.1, HorizScale = 0.25, VertScale = 0.25}
}

SWEP.AkimboStats = {
    SpreadScale = 1.35,
    KickScale = 1.15,
    MoveSpeedMultiplier = 1.0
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
        return self:HasFlag("SuperSprint") and "Super_Sprint_Loop" or "Sprint_Loop"
    end
    return "Idle"
end

function SWEP:CanAim()
    if self:IsAkimbo() then return false end
    return BaseClass().CanAim(self)
end

function SWEP:SetupDataTables()
    BaseClass().SetupDataTables(self)
    self:SetupAkimboDataTables()
end

function SWEP:PostAttachment(att)
    BaseClass().PostAttachment(self, att)
    self:UpdateAkimbo()
end

function SWEP:Think()
    BaseClass().Think(self)
    if self.AkimboThink then self:AkimboThink() end
end

function SWEP:BuildViewModelBonePositions(vm, numbones)
    if self.BuildAkimboBonePositions then self:BuildAkimboBonePositions(vm, numbones) end
end

if SERVER then return end

local icon = Material("mwc/icons/mw3_ak74u/weapon")
SWEP.WepSelectIcon = surface.GetTextureID("mwc/icons/mw3_ak74u/weapon")
killicon.Add("mwc_iw5_ak74u", "mwc/icons/mw3_ak74u/kill", Color(255, 80, 0, 255))

local ICON_U0, ICON_V0, ICON_U1, ICON_V1 = 58 / 512, 4 / 256, 299 / 512, 152 / 256
local ICON_ASPECT = 1.6284

function SWEP:DrawWeaponSelection(x, y, width, height, alpha)
    local w = math.min(width - 12, (height - 12) * ICON_ASPECT)
    local h = w / ICON_ASPECT
    surface.SetMaterial(icon)
    surface.SetDrawColor(255, 255, 255, alpha)
    surface.DrawTexturedRectUV(x + (width - w) * 0.5, y + (height - h) * 0.5, w, h, ICON_U0, ICON_V0, ICON_U1, ICON_V1)
end
