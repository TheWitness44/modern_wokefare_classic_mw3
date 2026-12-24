AddCSLuaFile()

-- Call of Duty: Modern Warfare 3's FMG9 (iw5_fmg9_mp), built from authentic Saluki MW3 exports & IW5 zone stats.
include("animations.lua")
include("ads_motion.lua")
include("customization.lua")
AddCSLuaFile("mwc_iw4/akimbo.lua")
include("mwc_iw4/akimbo.lua")

SWEP.Base = "mwc_base"

SWEP.PrintName = "FMG9"
SWEP.Category = "Classic CoD"
SWEP.SubCategory = "Machine Pistols"
SWEP.Slot = 1
SWEP.Spawnable = true
SWEP.AdminSpawnable = true
SWEP.UseHands = true
SWEP.HoldType = "Pistol"
SWEP.SourceGame = "iw5"
SWEP.IW4AnimType = "pistol"
SWEP.IW4WeaponClass = "smg"

SWEP.VModel = Model("models/weapons/mwc/c_iw5_fmg9.mdl")
SWEP.WorldModel = Model("models/weapons/mwc/w_iw5_fmg9.mdl")

SWEP.Trigger = {Time = 0}

SWEP.Primary.Sound = Sound("mwc_iw5.fmg9.fire")
SWEP.SuppressedSound = Sound("mwc_iw5.mp.fire_silenced")
SWEP.AkimboSound = Sound("mwc_iw5.fmg9.fire")
SWEP.AkimboSuppressedSound = Sound("mwc_iw5.mp.fire_silenced")
SWEP.DryFire = {Game = "iw5", Kind = "pistol"}
SWEP.Primary.Ammo = "pistol"
SWEP.Primary.ClipSize = 36
SWEP.Primary.DefaultClip = SWEP.Primary.ClipSize * 4
SWEP.Primary.MaxAmmo = 288
SWEP.Primary.Automatic = true
SWEP.Primary.BurstRounds = 1
SWEP.Primary.BurstDelay = 0
SWEP.Primary.RPM = 1200
SWEP.CanChamberRound = false
SWEP.CanDisableAimReload = false
SWEP.ReloadRechambers = false
SWEP.MoveSpeedMultiplier = 1.0
SWEP.AdsMoveSpeedMultiplier = 0.8
SWEP.SprintDurationScale = 1

SWEP.Projectile = {
    Class = "mwc_bullet",
    Speed = 14764,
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
        Name = "Automatic",
        OnSet = function(self)
            self.Primary.Automatic = true
            return "Firemode_Auto"
        end
    },
    {
        Name = "Semi Auto",
        OnSet = function(self)
            self.Primary.Automatic = false
            return "Firemode_Semi"
        end
    }
}

SWEP.IWSpread = {Stand = {3.0, 6.0}, Ducked = {2.75, 5.0}, Prone = {2.0, 4.0},
    DecayRate = 4, FireAdd = 0.5, TurnAdd = 0, MoveAdd = 4, DuckedDecay = 1, ProneDecay = 1, Ads = 0}
SWEP.Cone = {Hip = 0.6, Ads = 0, Increase = 0.012, AdsMultiplier = 0, Max = 1.4, DecaySpeed = 0.8}

SWEP.Recoil = {
    ViewKick = {
        Hip = {Pitch = {25.0, 65.0}, Yaw = {70.0, -70.0}, CenterSpeed = 1500.0},
        Ads = {Pitch = {25.0, 65.0}, Yaw = {70.0, -70.0}, CenterSpeed = 1500.0}
    },
    GunKick = {
        Hip = {Pitch = {-25, 30}, Yaw = {-25, 25}, Accel = 1000, SpeedMax = 1200, SpeedDecay = 100, StaticDecay = 2},
        Ads = {Pitch = {-15, 20}, Yaw = {-15, 15}, Accel = 600, SpeedMax = 600, SpeedDecay = 50, StaticDecay = 10},
        MaxPitch = 40, MaxYaw = 15
    },
    Shake = 0.4, AdsShakeMultiplier = 0.4
}

SWEP.Bullet = {
    Damage = {40, 20},
    DropOffStartRange = 400.0 * 0.0254,
    EffectiveRange = (700.0 - 400.0) * 0.0254,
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

SWEP.IWTracer = "iw4/smg"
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
        Pos = Vector(-3.0214, -3.2166, 0.3153)
    },
    Idle = {Angles = Angle(0, 0, 0), Pos = Vector(0, 0, 0)}
}

SWEP.HybridAimPos = Vector(0.0, -1.0972, 0.4217)
SWEP.HybridAimAngles = Angle(0, 0, 0)

SWEP.UniversalSightMounts = {
    att_iw5_reddot = {AimPos = Vector(0.0000, 0.8971, 0.7992)},
    att_iw5_eotech = {AimPos = Vector(0.0000, 0.6293, 0.3245)},
    att_iw5_hybrid = {Bone = "tag_magnifier", Bodygroups = {sight = 1}, AimPos = Vector(0.0, 0.3528, 0.4217), AimAng = Angle(0, 0, 0)},
    att_iw5_hamr = {Bone = "tag_hamr_hybrid", Bodygroups = {sight = 1}, AimPos = Vector(0.0, 1.3971, 0.777), AimAng = Angle(0, 0, 0)},
    att_iw4_reddot = {Bone = "tag_red_dot", Position = Vector(-0.0000, -1.3556, 0.0334), WorldPosition = Vector(-0.0000, -1.3556, 0.0334), Angles = Angle(0, 0, 0), Bodygroups = {sight = 1}, AimPos = Vector(0.0000, 2.2527, 0.7658), ReticleOffset = Vector(1.3433, 0, 1.0757)},
    att_iw4_eotech = {Bone = "tag_eotech", Position = Vector(-0.0000, -0.9116, -0.0923), WorldPosition = Vector(-0.0000, -0.9116, -0.0923), Angles = Angle(0, 0, 0), Bodygroups = {sight = 1}, AimPos = Vector(0.0000, 1.5409, 0.4168)},
    att_iw4_acog = {Bone = "tag_red_dot", Position = Vector(-0.0000, -1.3556, 0.0504), WorldPosition = Vector(-0.0000, -1.3556, 0.0504), Angles = Angle(0, 0, 0), Bodygroups = {sight = 1}, AimPos = Vector(0.0000, 5.2066, 0.5850)},
    att_iw4_thermal = {Bone = "tag_red_dot", Position = Vector(-0.0000, -1.3556, 0.2034), WorldPosition = Vector(-0.0000, -1.3556, 0.2034), Angles = Angle(0, 0, 0), Bodygroups = {sight = 1}, AimPos = Vector(0.0016, 0.1669, 0.7481)}
}

SWEP.AkimboStats = {
    SpreadScale = 1.35,
    KickScale = 1.15,
    MoveSpeedMultiplier = 1.0
}

SWEP.Shell = "mwc_shelleject_9mm"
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

function SWEP:GetFlashlightAttachment()
    if self:GetSight() then return nil end
    return BaseClass().GetFlashlightAttachment(self)
end

function SWEP:PostAttachment(att)
    BaseClass().PostAttachment(self, att)
    self:UpdateAkimbo()
    if self:GetSight() and self:HasFlag("FlashlightOn") then
        self:RemoveFlag("FlashlightOn")
    end
end

function SWEP:Think()
    BaseClass().Think(self)
    if self.AkimboThink then self:AkimboThink() end
end

function SWEP:BuildViewModelBonePositions(vm, numbones)
    if self.BuildAkimboBonePositions then self:BuildAkimboBonePositions(vm, numbones) end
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
    relative:SetAngles(self:GetAimMode() == 1 and Angle(0, 0, 113.246) or angle_zero)
    vm:SetBoneMatrix(bone, base * relative)
end

require("mwc_ghosts_attachments")
mwc_ghosts_attachments.ConfigureWeapon(SWEP, "iw5", "smg", {
    Optics = false,
    Families = {silencer = true, xmags = true},
    Mounts = {
        muzzle = {Bone = "tag_silencer", Position = Vector(), Angles = Angle()},
        att_iw5_silencer_smg = {Bonemerge = true},
        att_iw4_silencer = {Bonemerge = true}
    }
})

if SERVER then return end

local icon = Material("mwc/icons/mw3_fmg9/weapon")
SWEP.WepSelectIcon = surface.GetTextureID("mwc/icons/mw3_fmg9/weapon")
killicon.Add("mg_iw5_fmg9", "mwc/icons/mw3_fmg9/kill", Color(255, 80, 0, 255))
local ICON_U0, ICON_V0, ICON_U1, ICON_V1 = 66 / 512, 18 / 256, 445 / 512, 238 / 256
local ICON_ASPECT = 1.7227

function SWEP:DrawWeaponSelection(x, y, width, height, alpha)
    local w = math.min(width - 12, (height - 12) * ICON_ASPECT)
    local h = w / ICON_ASPECT
    surface.SetMaterial(icon)
    surface.SetDrawColor(255, 255, 255, alpha)
    surface.DrawTexturedRectUV(x + (width - w) * 0.5, y + (height - h) * 0.5, w, h, ICON_U0, ICON_V0, ICON_U1, ICON_V1)
end
