AddCSLuaFile()

include("animations.lua")
include("ads_motion.lua")
include("customization.lua")

SWEP.Base = "mwc_base"
SWEP.SourceGame = "iw5"
SWEP.GhostsAttachmentClass = "smg"
SWEP.GhostsAttachmentMounts = {att_iw4_silencer = {Bonemerge = true}}

SWEP.UniversalSightMounts = {
    att_iw5_reddot = {
        Bone = "tag_red_dot",
        Bodygroups = {sight = 0},
        AimPos = Vector(-0.0169, -1.4733, -0.3854),
        AimAng = Angle(-0.0, 0.0, 0.0)
    },
    att_iw5_eotech = {
        Bone = "tag_eotech",
        Bodygroups = {sight = 0},
        AimPos = Vector(-0.0135, -0.6339, -0.7296),
        AimAng = Angle(-0.0, 0.0, 0.0)
    },
    att_iw5_acog = {
        Bone = "tag_acog_2",
        Bodygroups = {sight = 1},
        AimPos = Vector(-0.0038, 0.3259, -0.5034),
        AimAng = Angle(-0.0, 0.0, 0.0)
    },
    att_iw5_thermal = {
        Bone = "tag_thermal_scope",
        Bodygroups = {sight = 1},
        AimPos = Vector(-0.0035, -2.0050, -0.5088),
        AimAng = Angle(0, 0, 0)
    },
    att_iw5_hybrid = {
        Bone = "tag_magnifier",
        Bodygroups = {sight = 1},
        AimPos = Vector(-0.0038, -2.1209, -0.8204),
        AimAng = Angle(0.0, 0.0, 0.0)
    },
    att_iw5_hamr = {
        Bone = "tag_hamr_hybrid",
        Bodygroups = {sight = 0},
        AimPos = Vector(-0.0034, 0.4698, -0.3549),
        AimAng = Angle(-0.0, 0.0, 0.0)
    },
    att_iw4_reddot = {Bodygroups = {sight = 0}, AimPos = Vector(-0.0169, -1.4733, -0.3854)},
    att_iw4_eotech = {Bodygroups = {sight = 0}, AimPos = Vector(-0.0135, -0.6339, -0.7296)},
    att_iw4_acog = {Bodygroups = {sight = 1}, AimPos = Vector(-0.0038, 0.3259, -0.5034)},
    att_iw4_thermal = {Bodygroups = {sight = 1}, AimPos = Vector(-0.0035, -1.9488, -0.5088)}
}

SWEP.PrintName = "MP5 (MW3)"
SWEP.Category = "Classic CoD"
SWEP.SubCategory = "Submachine Guns"
SWEP.Spawnable = true
SWEP.AdminSpawnable = true
SWEP.UseHands = true

SWEP.VModel = Model("models/weapons/mwc/c_iw5_mp5.mdl")
SWEP.WorldModel = Model("models/weapons/mwc/w_iw5_mp5.mdl")

SWEP.Trigger = {
    Time = 0
}

SWEP.Slot = 2
SWEP.HoldType = "Rifle"

SWEP.Primary.Sound = Sound("mwc_iw5.mp5.fire")
SWEP.SuppressedSound = Sound("mwc_iw5.silenced.smg")
SWEP.DryFire = {Game = "iw5", Kind = "smg"}
SWEP.Primary.Ammo = "smg1"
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

SWEP.Projectile = {
    Class = "mwc_bullet",
    Speed = 15748,
    Gravity = 8,
    Penetrate = true
}

SWEP.ParticleEffects = {
    MuzzleFlash = "mwb_muzzle_smg_0",
    MuzzleFlash_Suppressed = "mwb_suppressor_0",
    Ejection = "mwb_shell_eject",
    Overheating = "AC_muzzle_pistol_smoke_barrel"
}

SWEP.GhostsMuzzleFX = {Class = "smg", ViewAttachment = "muzzle", WorldAttachment = "muzzle"}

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
        Name = "3-Round Burst",
        OnSet = function(self)
            self.Primary.Automatic = false
            self.Primary.BurstRounds = 3
            self.Primary.BurstDelay = 60 / 800 + 0.18
            return "Firemode_Semi"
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
    ShotTemperatureIncrease = 22,
    TemperatureThreshold = 100,
    TemperatureCooldown = 70
}

SWEP.IWSpread = {
    Stand = {3.0, 5.0},
    Ducked = {2.0, 4.5},
    Prone = {1.5, 4.0},
    DecayRate = 3.0,
    FireAdd = 0.52,
    TurnAdd = 0.0,
    MoveAdd = 4.0,
    DuckedDecay = 1.0,
    ProneDecay = 1.0,
    Ads = 0.0
}

SWEP.AdsMoveSpeedMultiplier = 1.0

SWEP.Cone = {
    Hip = 1.6,
    Ads = 0.0,
    Increase = 0.35,
    AdsMultiplier = 0.0,
    Max = 3.5
}

SWEP.Recoil = {
    ViewKick = {
        Hip = {Pitch = {-30.0, 70.0}, Yaw = {80.0, -80.0}, CenterSpeed = 1700.0},
        Ads = {Pitch = {-30.0, 70.0}, Yaw = {80.0, -80.0}, CenterSpeed = 1650.0}
    },
    GunKick = {
        Hip = {Pitch = {35.0, 40.0}, Yaw = {-25.0, 25.0}, Accel = 1000.0, SpeedMax = 1200.0, SpeedDecay = 100.0, StaticDecay = 100.0},
        Ads = {Pitch = {5.0, 15.0}, Yaw = {-5.0, 10.0}, Accel = 700.0, SpeedMax = 2000.0, SpeedDecay = 35.0, StaticDecay = 10.0},
        MaxPitch = 6.0,
        MaxYaw = 6.0
    },
    Shake = 0.5,
    AdsShakeMultiplier = 0.5
}

SWEP.Bullet = {
    Damage = {42, 20},
    DropOffStartRange = 15.24,
    EffectiveRange = 5.08,
    Range = 200,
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
        MaxCount = 2,
        Thickness = 12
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
    AdsZoomInFrac = 0.7,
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
        Angles = Angle(-0.0, 0.0525, 0.0),
        Pos = Vector(-3.1614, -3.7638, 1.1529)
    },
    Idle = {
        Angles = Angle(0, 0, 0),
        Pos = Vector(0, 0, 0)
    }
}

SWEP.HybridAimPos = Vector(-0.0026, -0.8385, -1.6197)
SWEP.HybridAimAngles = Angle(-0.0, 0.0, 0.0)

SWEP.Shell = "mwc_shelleject_9mm"
SWEP.ShellEject = {View = "iw4:shellejects/pistol_view", World = "iw4:shellejects/pistol"}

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
    CrouchFactor = 1, ProneFactor = 0.4, AdsLerp = {Start = 0.25, Time = 4.0}
}

SWEP.IWSway = {
    Hip = {MaxAngle = 20.0, LerpSpeed = 4.0, PitchScale = -1.0, YawScale = -1.0, HorizScale = 0.3, VertScale = 0.1},
    Ads = {MaxAngle = 2.0, LerpSpeed = 6.0, PitchScale = 0.1, YawScale = 0.1, HorizScale = 0.15, VertScale = 0.2}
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

-- === Akimbo Support (mwc_iw4/akimbo.lua) ===
include("mwc_iw4/akimbo.lua")

SWEP.AkimboSound = SWEP.Primary.Sound
SWEP.AkimboSuppressedSound = SWEP.SuppressedSound
SWEP.AkimboStats = {
    MaxAmmo = (SWEP.Primary.MaxAmmo or 180) * 2
}

function SWEP:CanAim()
    if self:IsAkimbo() then return false end
    return BaseClass().CanAim(self)
end

function SWEP:SetupDataTables()
    BaseClass().SetupDataTables(self)
    self:SetupAkimboDataTables()
end

function SWEP:PostAttachment(attachment)
    BaseClass().PostAttachment(self, attachment)
    self:UpdateAkimbo()
end

function SWEP:Think()
    BaseClass().Think(self)
    self:AkimboThink()
end

local HYBRID_FLIP_ANG = Angle(0, 0, 113.246)

function SWEP:BuildViewModelBonePositions(vm, numbones)
    if self.BuildAkimboBonePositions then
        self:BuildAkimboBonePositions(vm, numbones)
    end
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

local icon = Material("mwc/icons/mw3_mp5/weapon")
SWEP.WepSelectIcon = surface.GetTextureID("mwc/icons/mw3_mp5/weapon")
killicon.Add("mg_iw5_mp5", "mwc/icons/mw3_mp5/kill", Color(255, 80, 0, 255))

local ICON_U0, ICON_V0, ICON_U1, ICON_V1 = 23 / 512, 16 / 256, 488 / 512, 240 / 256
local ICON_ASPECT = 2.0759

function SWEP:DrawWeaponSelection(x, y, width, height, alpha)
    local w = math.min(width - 12, (height - 12) * ICON_ASPECT)
    local h = w / ICON_ASPECT
    surface.SetMaterial(icon)
    surface.SetDrawColor(255, 255, 255, alpha)
    surface.DrawTexturedRectUV(x + (width - w) * 0.5, y + (height - h) * 0.5, w, h, ICON_U0, ICON_V0, ICON_U1, ICON_V1)
end
