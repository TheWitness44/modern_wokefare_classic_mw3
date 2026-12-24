AddCSLuaFile()

include("animations.lua")
include("ads_motion.lua")
include("customization.lua")
AddCSLuaFile("mwc_iw4/gun.lua")
include("mwc_iw4/gun.lua")
AddCSLuaFile("mwc_iw4/launcher.lua")
include("mwc_iw4/launcher.lua")

SWEP.Base = "mwc_base"

SWEP.PrintName = "XM25"
SWEP.Category = "Classic CoD"
SWEP.SubCategory = "Launchers"
SWEP.Slot = 4
SWEP.Spawnable = true
SWEP.AdminSpawnable = true
SWEP.UseHands = true
SWEP.HoldType = "Rifle"
SWEP.IW4AnimType = "m203"
SWEP.IW4WeaponClass = "grenade"

SWEP.VModel = Model("models/weapons/mwc/c_iw5_xm25.mdl")
SWEP.WorldModel = Model("models/weapons/mwc/w_iw5_xm25.mdl")

SWEP.Trigger = {
    Time = 0
}

SWEP.Primary.Sound = Sound("mwc_iw5.xm25.fire")
SWEP.DryFire = {Game = "iw4", Kind = "rifle"}
SWEP.Primary.Ammo = "SMG1_Grenade"
SWEP.Primary.ClipSize = 4
SWEP.Primary.DefaultClip = 8
SWEP.Primary.MaxAmmo = 4
SWEP.Primary.Automatic = false
SWEP.Primary.BurstRounds = 1
SWEP.Primary.BurstDelay = 0
SWEP.Primary.RPM = 150.000
SWEP.CanChamberRound = false
SWEP.CanDisableAimReload = false
SWEP.ReloadRechambers = false
SWEP.MoveSpeedMultiplier = 0.85
SWEP.AdsMoveSpeedMultiplier = 0.8
SWEP.SprintDurationScale = 1

SWEP.Projectile = {
    Class = "mg_xm25_grenade",
    Speed = 210 / 0.0254,
    ArmTime = 5 / 210
}

-- Hide 3D viewmodel when zoomed so MW3's 2D digital rangefinder scope overlay renders cleanly
SWEP.IW4AdsOverlay = true

SWEP.ParticleEffects = {
    MuzzleFlash = "",
    MuzzleFlash_Suppressed = "mwb_suppressor_0",
    Ejection = "mwb_shell_eject"
}

SWEP.IW4FlashEffect = {View = "muzzleflashes/m203_flshview", World = "muzzleflashes/m203_flshview"}

SWEP.Firemodes = {
    {
        Name = "Airburst (+3m)",
        OnSet = function(self)
            self.Primary.Automatic = false
            self.m_XM25ImpactOnly = false
            return "Firemode_Semi"
        end
    },
    {
        Name = "Impact",
        OnSet = function(self)
            self.Primary.Automatic = false
            self.m_XM25ImpactOnly = true
            if SERVER and self.SetXM25AirburstDist then
                self:SetXM25AirburstDist(0)
            end
            return "Firemode_Semi"
        end
    }
}

SWEP.IWSpread = {Stand = {5, 6}, Ducked = {3.5, 6}, Prone = {2, 6},
    DecayRate = 2.5, FireAdd = 0.4, TurnAdd = 0, MoveAdd = 2.3, DuckedDecay = 1.375, ProneDecay = 1.6,
    Ads = 0.25}
SWEP.Cone = {Hip = 0.6, Ads = 0, Increase = 0.012, AdsMultiplier = 0, Max = 1.4, DecaySpeed = 0.8}

SWEP.Recoil = {
    ViewKick = {
        Hip = {Pitch = {60, 95}, Yaw = {-30, 30}, CenterSpeed = 1600},
        Ads = {Pitch = {25, 55}, Yaw = {-15, 15}, CenterSpeed = 2400}
    },
    GunKick = {
        Hip = {Pitch = {-5, -3}, Yaw = {-10, 10}, Accel = 250, SpeedMax = 500, SpeedDecay = 15, StaticDecay = 1},
        Ads = {Pitch = {-18, -12}, Yaw = {-10, 10}, Accel = 250, SpeedMax = 800, SpeedDecay = 12, StaticDecay = 1},
        MaxPitch = 25,
        MaxYaw = 25
    },
    Shake = 0.4, AdsShakeMultiplier = 0.4
}

SWEP.Bullet = {
    Damage = {135, 0},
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
    IdleSway = 0.6,
    FovMultiplier = 30 / 65,
    ViewModelFovMultiplier = 1,
    BreathingMultiplier = 0.6,
    MovementMultiplier = 0.8,
    AdsZoomInFrac = 0,
    AdsZoomOutFrac = 0,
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
        Angles = Angle(-0.0, 0.0, 0.0),
        Pos = Vector(-3.309, -6.857, -0.2887)
    },
    Idle = {
        Angles = Angle(0, 0, 0),
        Pos = Vector(0, 0, 0)
    }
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
    Hip = {Amount = 15, Speed = 5}, Ads = {Amount = 20, Speed = 1},
    CrouchFactor = 0.5, ProneFactor = 0.15, MW2 = true
}
SWEP.IWSway = {
    Hip = {MaxAngle = 30, LerpSpeed = 6, PitchScale = 0.1, YawScale = 0.1, HorizScale = 0.1, VertScale = 0.1},
    Ads = {MaxAngle = 20, LerpSpeed = 6, PitchScale = 0.08, YawScale = 0.08, HorizScale = 0.08, VertScale = 0.08}
}

SWEP.ClassicSprintLoop = true
SWEP.DisableTacStance = true

-- === MW3 Campaign XM25 Airburst Laser Rangefinder ===
local UNITS_PER_METER = 1 / 0.0254
local MIN_LASE_UNITS = 5 * UNITS_PER_METER
local MAX_LASE_UNITS = 700 * UNITS_PER_METER
local AIRBURST_OFFSET_UNITS = 3 * UNITS_PER_METER -- realistic XM25 +3m past lased cover

local prevSetupDT = SWEP.SetupDataTables
function SWEP:SetupDataTables()
    if prevSetupDT then prevSetupDT(self) end
    self:CustomNetworkVar("Float", "XM25AirburstDist")
end

local function traceRangeUnits(ply)
    local eye = ply:EyePos()
    local tr = util.TraceLine({
        start = eye,
        endpos = eye + ply:EyeAngles():Forward() * (MAX_LASE_UNITS + 4000),
        filter = ply,
        mask = MASK_SHOT
    })
    if not tr.Hit or tr.HitSky then return 0 end
    local d = eye:Distance(tr.HitPos)
    if d < MIN_LASE_UNITS or d > MAX_LASE_UNITS then return 0 end
    return d
end

function SWEP:IsXM25ImpactOnly()
    return self.GetFiremode and self:GetFiremode() == 2
end

function SWEP:XM25LaseTarget(ply)
    if self:IsXM25ImpactOnly() then
        self:SetXM25AirburstDist(0)
        return
    end
    local d = traceRangeUnits(ply)
    if d > 0 then
        self:SetXM25AirburstDist(d + AIRBURST_OFFSET_UNITS)
        if SERVER then
            ply:EmitSound("buttons/blip1.wav", 45, 165, 0.35)
        end
    else
        self:SetXM25AirburstDist(0)
    end
end

local prevThink = SWEP.Think
function SWEP:Think()
    if prevThink then prevThink(self) end
    local ply = self:GetOwner()
    if not IsValid(ply) or not ply:IsPlayer() then return end

    local aimed = self:GetAimDelta() >= 0.95
    local wasAimed = self.m_XM25WasAimed or false
    self.m_XM25WasAimed = aimed

    if SERVER then
        if aimed and not wasAimed then
            -- Auto-lase cover on ADS entry (MW3 SP behavior)
            self:XM25LaseTarget(ply)
        elseif not aimed and wasAimed then
            -- Clear lock when leaving ADS so hipfire is always direct impact
            self:SetXM25AirburstDist(0)
        elseif aimed then
            local useDown = ply:KeyDown(IN_USE)
            if useDown and not self.m_XM25UseDown then
                -- Press E while ADS to re-lase new cover/range (or aim at sky to clear)
                self:XM25LaseTarget(ply)
            end
            self.m_XM25UseDown = useDown
        else
            self.m_XM25UseDown = false
        end
    end
end

require("mwc_ghosts_attachments")
mwc_ghosts_attachments.ConfigureWeapon(SWEP, "iw4", "launcher", {
})

if SERVER then return end

SWEP.WepSelectIcon = surface.GetTextureID("mwc/icons/mw3_xm25/weapon")
SWEP.IW4Icon = {Material("mwc/icons/mw3_xm25/weapon"), 66, 18, 445, 238}
killicon.Add("mg_iw5_xm25", "mwc/icons/mw3_xm25/kill", Color(255, 80, 0, 255))

-- === MW3 XM25 2D Digital Optical Scope Overlay ===
local XM25_MAT = {
    reticle = Material("mwc/scopes/xm25/reticle"),
    frame   = Material("mwc/scopes/xm25/frame"),
    targ    = Material("mwc/scopes/xm25/targ"),
    dist    = Material("mwc/scopes/xm25/dist"),
    mm25    = Material("mwc/scopes/xm25/25mm"),
    numbers = Material("mwc/scopes/xm25/numbers"),
}

local function drawDigitStrip(val, x, y, digitW, digitH, col)
    local s = string.format("%03d", math.Clamp(math.Round(val), 0, 999))
    surface.SetMaterial(XM25_MAT.numbers)
    surface.SetDrawColor(col.r, col.g, col.b, col.a or 255)
    for i = 1, #s do
        local d = tonumber(string.sub(s, i, i)) or 0
        local u0, u1 = d * 0.1, (d + 1) * 0.1
        surface.DrawTexturedRectUV(x + (i - 1) * digitW, y, digitW, digitH, u0, 0, u1, 1)
    end
end

local ORANGE = Color(255, 115, 30, 235)
local AMBER  = Color(255, 175, 65, 255)
local DIM    = Color(200, 85, 25, 150)

function SWEP:DrawXM25Overlay()
    local sw, sh = ScrW(), ScrH()
    local s = sh / 720

    -- Subtle warm electronic optic tint across the full widescreen display
    surface.SetDrawColor(18, 10, 4, 28)
    surface.DrawRect(0, 0, sw, sh)

    -- Authentic MW3 SP XM25 full-screen widescreen ADS overlay (mw3_xm25_ui_a1_target_copy)
    surface.SetMaterial(XM25_MAT.reticle)
    surface.SetDrawColor(255, 255, 255, 235)
    surface.DrawTexturedRect(0, 0, sw, sh)

    local ply = self:GetOwner()
    local liveUnits = IsValid(ply) and traceRangeUnits(ply) or 0
    local liveMeters = liveUnits * 0.0254
    local airUnits = self.GetXM25AirburstDist and self:GetXM25AirburstDist() or 0
    local airMeters = airUnits * 0.0254

    -- Top-left inside optic corner bracket: 25MM label + mode
    local lx = sw * 0.145
    local ty = sh * 0.145
    surface.SetMaterial(XM25_MAT.mm25)
    surface.SetDrawColor(ORANGE)
    surface.DrawTexturedRect(lx, ty, 84 * s, 21 * s)

    local modeTxt = self:IsXM25ImpactOnly() and "IMPACT" or (airMeters > 0 and "AIRBURST +3M" or "NO LOCK")
    draw.SimpleText(modeTxt, "DermaDefaultBold", lx, ty + 24 * s, airMeters > 0 and AMBER or DIM, TEXT_ALIGN_LEFT, TEXT_ALIGN_TOP)

    -- Bottom-left inside optic corner bracket: TARG (live laser rangefinder in meters)
    local by = sh * 0.785
    surface.SetMaterial(XM25_MAT.targ)
    surface.SetDrawColor(ORANGE)
    surface.DrawTexturedRect(lx, by, 76 * s, 19 * s)
    drawDigitStrip(liveMeters, lx + 84 * s, by - 2 * s, 18 * s, 23 * s, liveMeters > 0 and AMBER or DIM)
    draw.SimpleText("M", "DermaDefaultBold", lx + 142 * s, by + 4 * s, ORANGE, TEXT_ALIGN_LEFT, TEXT_ALIGN_TOP)

    -- Bottom-left row 2: DIST (programmed airburst detonation range in meters)
    local by2 = by + 30 * s
    surface.SetMaterial(XM25_MAT.dist)
    surface.SetDrawColor(airMeters > 0 and AMBER or DIM)
    surface.DrawTexturedRect(lx, by2, 76 * s, 19 * s)
    drawDigitStrip(airMeters, lx + 84 * s, by2 - 2 * s, 18 * s, 23 * s, airMeters > 0 and AMBER or DIM)
    draw.SimpleText("M", "DermaDefaultBold", lx + 142 * s, by2 + 4 * s, airMeters > 0 and AMBER or DIM, TEXT_ALIGN_LEFT, TEXT_ALIGN_TOP)

    -- Subtle control hint at bottom center
    draw.SimpleText("[E] LASE COVER (+3M)   [B] AIRBURST / IMPACT", "DermaDefault", sw * 0.5, sh * 0.935, DIM, TEXT_ALIGN_CENTER, TEXT_ALIGN_CENTER)
end

hook.Add("HUDPaint", "MWC_IW5_XM25_Overlay", function()
    local ply = LocalPlayer()
    if not IsValid(ply) or not ply:Alive() or ply:InVehicle() then return end
    local wpn = ply:GetActiveWeapon()
    if not IsValid(wpn) or wpn:GetClass() ~= "mg_iw5_xm25" then return end
    if wpn:GetZoomDelta() > 0.01 and wpn.DrawXM25Overlay then
        wpn:DrawXM25Overlay()
        -- Keep the built-in flashlight tracking view aim while the 2D scope overlay hides the viewmodel.
        local flashAtt = wpn.GetFlashlightAttachment and wpn:GetFlashlightAttachment()
        if flashAtt then
            local empActive = CurTime() < ply:GetNWFloat("MW19_EMPEffect", CurTime())
            if not empActive and wpn:HasFlag("FlashlightOn") and not ply:FlashlightIsOn() and not wpn:HasFlag("Holstering") then
                if not IsValid(flashAtt.m_BuiltinProjTex) then
                    local proj = ProjectedTexture()
                    proj:SetFOV(50)
                    proj:SetTexture("effects/flashlight001")
                    flashAtt.m_BuiltinProjTex = proj
                end
                local proj = flashAtt.m_BuiltinProjTex
                proj:SetBrightness(1)
                proj:SetPos(ply:EyePos())
                proj:SetAngles(ply:EyeAngles())
                proj:SetNearZ(4)
                proj:Update()
            elseif IsValid(flashAtt.m_BuiltinProjTex) then
                flashAtt.m_BuiltinProjTex:Remove()
                flashAtt.m_BuiltinProjTex = nil
            end
        end
    end
end)
