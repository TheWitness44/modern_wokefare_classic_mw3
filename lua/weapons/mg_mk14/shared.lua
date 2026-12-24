AddCSLuaFile()

-- Call of Duty: Modern Warfare 3's MK14 EBR (iw5_mk14_mp), built from MW3's own assets (Saluki): viewmodel_m14_iw5 on
-- MW3's viewhands with its viewmodel_m14ebr_* / viewmodel_m14_gl_* clips, weapon_m14_iw5 in third person, MW3's
-- textures, sounds and HUD art (CoDTools/mwc_mw3_mk14_20261009). The battle rifle has no bipod or scope; its "sight"
-- bodygroup (1) is the rail mount MW3 shows under a red dot. mg_mk14_dmr builds on this file.
-- MW3's own numbers here: the kick, the clip, the zoom and its timing, the reload and raise timers (animations.lua).
-- The battle rifle's fire modes, damage, cone and rate are the pack's battle-rifle profile (MW3's MK14 is a
-- semi-automatic 75 to 49 damage rifle at 110 ms a shot; mg_mk14_dmr is the closer one).

include("animations.lua")
include("ads_motion.lua")
include("customization.lua")

SWEP.Base = "mwc_base"

-- The other games' sights, by attachment class. MW3's viewmodel has no "align" attachment for the auto-align, so
-- each needs its AimPos.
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
        -- the CQ-T clamps on without the rail mount
        Bodygroups = {},
        -- centred where the L115 scope sits, as measured from in-game silhouettes on the previous MK14 viewmodel (MW3's
        -- rig at 0.3445), carried over to this one: the eye keeps its place against tag_red_dot at full ADS
        Slide = Vector(0, 4.608, 0.025),
        AimPos = Vector(-0.00141, -2.08438, -0.92647),
        -- MW3's world model: tag_red_dot sits on the receiver rail (crown 0.076 up)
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
-- MW3's weapon_m14_iw5, rooted at the player's right hand with the viewmodel idle's grip
SWEP.WorldModel = Model("models/weapons/mwc/w_mk14.mdl")

-- no Trigger.PressedSound: mg_base plays it on every fresh pull, empty ones included
SWEP.Trigger = {
    Time = 0
}

SWEP.Slot = 2
SWEP.HoldType = "Rifle"

-- weap_m14sniper_fire_plr
SWEP.Primary.Sound = Sound("mwc_iw5.mk14.fire")
-- the empty trigger's click: MW2's M14 EBR (m21_mp), standing in for MW3's iw5_mk14_mp, weap_dryfire_rifle (mwc_dryfire)
SWEP.DryFire = {Game = "iw5", Kind = "rifle"}
SWEP.Primary.Ammo = "ar2"
-- iClipSize
SWEP.Primary.ClipSize = 20
SWEP.Primary.DefaultClip = SWEP.Primary.ClipSize * 4 -- the loaded magazine and 3 spares (mg_base LoadoutOwnReserve)
-- MW3's iw5_mk14_mp iMaxAmmo (WeaponDef +876): Scavenger Pro's reserve (mg_base Equip)
SWEP.Primary.MaxAmmo = 120
SWEP.Primary.Automatic = true
SWEP.Primary.BurstRounds = 1
SWEP.Primary.BurstDelay = 0
SWEP.Primary.RPM = 700
SWEP.CanChamberRound = false
SWEP.CanDisableAimReload = false
SWEP.ReloadRechambers = false

-- For the M320: the engine takes GetMaxClip2() from Secondary.ClipSize when the weapon spawns, so it's set here rather
-- than by the attachment (at the default 0 the launcher could never reload). Without a launcher fitted the toggle is
-- blocked anyway.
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

-- Ghosts' marksman rifle muzzle effects (mwc_ghostsfx)
SWEP.GhostsMuzzleFX = {Class = "dmr", ViewAttachment = "muzzle", WorldAttachment = "muzzle"}

SWEP.Firemodes = {
    {
        Name = "Automatic",
        OnSet = function(self)
            self.Primary.Automatic = true
            self.Primary.BurstRounds = 1
            self.Primary.BurstDelay = 0
            -- weaker on full auto: 40 to the body
            self.Bullet.Damage = {40, 30}
            return "Firemode_Auto"
        end
    },
    {
        Name = "2-Round Burst",
        OnSet = function(self)
            self.Primary.Automatic = false
            self.Primary.BurstRounds = 2
            -- the pause between bursts
            self.Primary.BurstDelay = 0.5
            -- the full marksman damage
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

-- IW's hip spread, MW3's iw5_mk14_mp's (mwc_spread): degrees standing, crouched and prone, its recovery,
-- a shot's bloom (a share of the range) and movement growth. Bullets and the crosshair follow it; Cone below
-- is MW Base's own, kept for the base's bookkeeping.
SWEP.IWSpread = {Stand = {5, 9}, Ducked = {4.5, 8}, Prone = {4, 7},
    DecayRate = 4, FireAdd = 0.6, TurnAdd = 0, MoveAdd = 5, DuckedDecay = 1.05, ProneDecay = 1.1,
    Ads = 0}
-- MW3's iw5_mk14_mp's adsMoveSpeedScale: aiming, IW's 0.4 walk takes this in place of the hip scale
-- (mwc_weapon_movespeed)
SWEP.AdsMoveSpeedMultiplier = 1
SWEP.Cone = {
    Hip = 2.0,
    Ads = 0.0,
    Increase = 0.5,
    AdsMultiplier = 0.0,
    Max = 4
}

-- iw5_mk14_mp's kick (mwc_recoil)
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
    -- MW Base's camera shake
    Shake = 0.8, AdsShakeMultiplier = 0.6
}

SWEP.Bullet = {
    -- the automatic profile; the burst mode sets its own damage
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
    -- it can mount the sniper scopes
    CanHoldBreath = false,
    IdleSway = 1,
    -- fAdsZoomFov 50
    FovMultiplier = 50 / 65,
    ViewModelFovMultiplier = 1,
    BreathingMultiplier = 1,
    MovementMultiplier = 0,
    -- fAdsZoomInFrac and fAdsZoomOutFrac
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
    -- the last tag_ads of viewmodel_m14ebr_ads_up, at Source scale (MW3's iron sight picture)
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
-- spent shells: MW3's are MW2's (shellejects/rifle_view, rifle; mwc_ghostsfx shells_iw4, SWEP.Shell is
-- the fallback without them)
SWEP.ShellEject = {View = "iw4:shellejects/rifle_view", World = "iw4:shellejects/rifle"}

-- MW3's model has none of the walk, jog or sprint pose parameters mg_base moves the viewmodel with, and its idle is
-- static, so the gun gets the procedural bob, idle sway and look sway (mg_base's own breathing sway is ADS only)
SWEP.ProceduralMoveBob = true
SWEP.ProceduralIdleSway = true
SWEP.IdleSwayScale = 1
-- IW's stance and move weapon position (mwc_iwmotion): MW3's iw5_mk14_mp WeaponDef, offsets (forward, left,
-- up) and (pitch, yaw, roll)
SWEP.IWMotion = {
    StandMove = {0, 0, -0.5}, StandRot = {0, 0, 0},
    StrafeMove = {0, 0.5, 0}, StrafeRot = {0, 0, 5},
    DuckedOfs = {0, 0.8, 0}, DuckedMove = {-0.5, 0, 0}, DuckedRot = {0, 0, 0},
    ProneOfs = {-2, 1.5, 0}, ProneMove = {-160, 3, -120}, ProneRot = {0, 300, -300},
    PosMoveRate = 6, PosProneMoveRate = 25, PosRotRate = 6, PosProneRotRate = 30,
    StandMoveMinSpeed = 0, DuckedMoveMinSpeed = 0, ProneMoveMinSpeed = 0,
    AdsAimPitch = 0
}
-- MW3's iw5_mk14_mp idle (mwc_breath): the hip and aimed amounts (0.01 degrees) and speeds, the crouched and
-- prone factors, and the aimed amount's ramp-in after full ADS
SWEP.IWIdle = {
    Hip = {Amount = 15, Speed = 5}, Ads = {Amount = 20, Speed = 1.5},
    CrouchFactor = 1, ProneFactor = 0.4, AdsLerp = {Start = 0.25, Time = 4}
}
-- look sway: iw5_mk14_mp's sway block (MW3)
SWEP.IWSway = {
    Hip = {MaxAngle = 20, LerpSpeed = 4, PitchScale = -1, YawScale = -1, HorizScale = 0.3, VertScale = 0.1},
    Ads = {MaxAngle = 1.25, LerpSpeed = 6, PitchScale = 0.1, YawScale = 0.1, HorizScale = 0.14, VertScale = 0.25}
}

-- The sprint loop is the model's real sprint clip, which mg_base's classic sprint driver replays every stride
SWEP.ClassicSprintLoop = true
-- classic CoD has no tactical stance
SWEP.DisableTacStance = true

local function BaseClass()
    return weapons.GetStored("mwc_base")
end

-- Aimed shots play MW3's fire_ads. The base translates more than once, so this has to give the same answer for its
-- own output.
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

-- the battle rifle has no bipod ("bottom" 1, on both models); the DMR replaces this and keeps its bipod
function SWEP:PostAttachment(attachment)
    self:DoBodygroup("bottom", 1)
end

-- The Ghosts optics on MW3's rail mount (the "sight" bodygroup), in tag_red_dot's frame: the mount's top is 0.2029
-- up and it spans -1.957 to 0.273 along the barrel, each mounted optic's base centred on it. The L115 scope and the
-- holo (whose base is too long for the mount) clamp to the gun's own rail (-0.0914) without it. In third person they
-- sit on the world model's receiver rail at its tag_red_dot (crown 0.076; Height is taken from the CQ-T's world
-- placement, 0.192 up). Measured on the MW3 meshes (the previous viewmodel's fit, scaled 0.375 / 0.3445). Shared
-- with mg_mk14_dmr.
-- IW7's rail optics (their Forward also gets their OPTICS offset along the rail, mwc_ghosts_attachments): the Trojan's
-- base (2.17 long) is centred on the mount like the others; the Reflex's and ELO's (3.2 and 3.15) are too long for it,
-- so like the holo they clamp to the gun's own rail (teeth from 0.6 to 5.0 along tag_red_dot), their bases' rear ends
-- at 0.75. The Scout's and Thermal's sit on that rail too, at the default Forward with their OPTICS offsets (they
-- floated at the mount's height ahead of it). IW7's optics seat on its teeth's tops, -0.0661 (the holo's -0.0914 is
-- the MW3 meshes' figure). Third person, each base sits where the Ghosts reflex's does. Measured with
-- CoDTools/att_probe (iw7_optics_probe.py, railfit) and the optics' casts (USER 2026-10-11: the Trojan sat off the
-- mount's end, floating).
-- MW2's ACOG and holographic sight (bases 2.86 and 2.80 long, their contact 1.184 and 1.294 behind their origins)
-- are too long for the mount too: their bases' rear ends at 0.75 on the teeth, as the Reflex's and ELO's, and third
-- person centred where theirs are (CoDTools/mwc_mw2_attachments_20261014 research/clamp_centres.py).
SWEP.MK14OpticRail = {
    Height = {default = 0.2025, att_ghosts_variable_zoom = -0.0914, att_ghosts_eotech = -0.0914,
        att_iw7_reflex = -0.0661, att_iw7_elo = -0.0661, att_iw7_scout = -0.0661, att_iw7_thermal = -0.0661,
        att_iw4_acog = -0.0661, att_iw4_eotech = -0.0661},
    -- MW2's thermal: its clamp (centred 0.0446 behind its origin) centred on the mount, like the others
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

-- Muzzle devices thread on at tag_silencer, MW3's own: the base of the flash hider, behind tag_flash at its tip, so a
-- device covers the hider instead of butting onto its end. Up 0.1578 to the barrel's centre line, which sits above
-- both tags' axis. Shared with mg_mk14_dmr.
SWEP.MK14MuzzleMount = {Bone = "tag_silencer", Position = Vector(0, 0, 0.1578), Angles = Angle()}

-- the shared Ghosts attachments; each fit stays explicit per gun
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

-- MW3's weapon_mk14 (weapon select) and hud_mk14_mp (kill feed, centred on a 128x64 canvas so it draws at the size of
-- the other classic guns' 2:1 icons)
local icon = Material("mwc/icons/mw3_mk14/weapon")
SWEP.WepSelectIcon = surface.GetTextureID("mwc/icons/mw3_mk14/weapon")
killicon.Add("mg_mk14", "mwc/icons/mw3_mk14/kill", Color(255, 80, 0, 255))

-- the 300x152 art sits unscaled at the texture's top left: draw its (2, 37)-(299, 142) bounds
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
