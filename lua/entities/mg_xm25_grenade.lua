AddCSLuaFile()

-- Real-world XM25 CDTE 25x40mm HEAB programmable airburst grenade.
-- Analytic swept-trace ballistics (bypasses VPhysics 4000 u/s cap):
--   * Muzzle velocity: 210 m/s (8267.72 Source units/s)
--   * Real Earth gravity: 9.80665 m/s^2 (386.0886 u/s^2)
--   * Quadratic aerodynamic drag matched to 25x40mm ballistics:
--       100 m -> ~0.48 s, ~1.1 m drop
--       200 m -> ~0.97 s, ~4.6 m drop
--       300 m -> ~1.48 s, ~10.6 m drop
--       500 m -> ~2.56 s, ~31 m drop
DEFINE_BASECLASS("mg_ghosts_gl_grenade")
ENT.Base = "mg_ghosts_gl_grenade"
ENT.Spawnable = false
ENT.Model = Model("models/weapons/mwc/m320_grenade.mdl")
ENT.ExplosionRadius = 260
ENT.ImpactDamage = 95
ENT.InnerDamage = 135
ENT.OuterDamage = 35
ENT.ExplosionAliasPrefix = "grenade_explode_"
ENT.DudSound = "grenade_bounce_flesh"

if CLIENT then return end

local UNITS_PER_METER = 1 / 0.0254
local MUZZLE_SPEED = 210 * UNITS_PER_METER       -- 210 m/s = 8267.72 u/s
local GRAVITY = 9.80665 * UNITS_PER_METER        -- 9.80665 m/s^2 = 386.0886 u/s^2
local DRAG_PER_UNIT = 0.00022 * 0.0254           -- ~0.00022 / m quadratic drag
local ARM_DIST = 5 * UNITS_PER_METER             -- 5 m minimum arming distance
local MAX_LIFETIME = 8
local HULL_MIN = Vector(-1.5, -1.5, -1.5)
local HULL_MAX = Vector(1.5, 1.5, 1.5)

function ENT:Initialize()
    BaseClass.Initialize(self)
    self:SetMoveType(MOVETYPE_NONE)
    self:SetSolid(SOLID_NONE)

    local phys = self:GetPhysicsObject()
    if IsValid(phys) then
        phys:EnableMotion(false)
    end

    local speed = (self.Projectile and self.Projectile.Speed) or MUZZLE_SPEED
    self.m_StartPos = self:GetPos()
    self.m_Vel = self:GetAngles():Forward() * speed
    self.m_Traveled = 0
    self.m_SpawnTime = CurTime()
    self.m_LastThink = CurTime()
    self.m_AirburstDist = 0
    self.m_AirburstDetonated = false
    if IsValid(self.Weapon) and self.Weapon.GetXM25AirburstDist then
        self.m_AirburstDist = self.Weapon:GetXM25AirburstDist()
    end

    self:NextThink(CurTime())
end

function ENT:PhysicsCollide()
    -- Handled by swept TraceHull in Think() so 210 m/s never tunnels or hits VPhysics velocity clamp
end

function ENT:Think()
    if self.m_Exploded or self.m_AirburstDetonated then return end

    local now = CurTime()
    if now - (self.m_SpawnTime or now) > MAX_LIFETIME then
        self:Remove()
        return
    end

    local dt = math.Clamp(now - (self.m_LastThink or now), 0.001, 0.05)
    self.m_LastThink = now

    local pos = self:GetPos()
    local vel = self.m_Vel
    local speed = vel:Length()

    -- Real Earth gravity + quadratic aerodynamic drag
    local dragFactor = math.max(0, 1 - DRAG_PER_UNIT * speed * dt)
    vel = vel * dragFactor
    vel.z = vel.z - GRAVITY * dt
    self.m_Vel = vel

    local delta = vel * dt
    local step = delta:Length()
    local nextPos = pos + delta
    local owner = self:GetOwner()
    local filter = IsValid(owner) and {self, owner} or self

    -- Check if we reach programmed airburst range during this tick
    local airDist = self.m_AirburstDist or 0
    local willAirburst = airDist > 0 and (self.m_Traveled + step >= airDist)
    local traceEnd = nextPos
    if willAirburst and step > 0.001 then
        local remain = math.max(0, airDist - self.m_Traveled)
        traceEnd = pos + (delta / step) * remain
    end

    local tr = util.TraceHull({
        start = pos,
        endpos = traceEnd,
        mins = HULL_MIN,
        maxs = HULL_MAX,
        filter = filter,
        mask = MASK_SHOT
    })

    if tr.Hit then
        local hitDist = self.m_Traveled + pos:Distance(tr.HitPos)
        self:SetPos(tr.HitPos)
        local colData = {
            HitPos = tr.HitPos,
            HitNormal = -tr.HitNormal,
            HitEntity = tr.Entity,
            OurOldVelocity = vel
        }
        if hitDist < ARM_DIST then
            if IsValid(tr.Entity) then
                local info = DamageInfo()
                info:SetAttacker(IsValid(owner) and owner or self)
                info:SetInflictor(IsValid(self.Weapon) and self.Weapon or self)
                info:SetDamage(self.ImpactDamage)
                info:SetDamageType(DMG_CLUB)
                info:SetDamagePosition(tr.HitPos)
                info:SetDamageForce(vel:GetNormalized() * self.ImpactDamage * 200)
                tr.Entity:TakeDamageInfo(info)
            end
            self.m_Exploded = true
            self:Dud(colData)
        else
            self.m_Exploded = true
            self:Explode(colData)
        end
        return
    end

    if willAirburst then
        self.m_AirburstDetonated = true
        self.m_Exploded = true
        self:SetPos(traceEnd)
        self:Explode({
            HitPos = traceEnd,
            HitNormal = Vector(0, 0, -1),
            HitEntity = game.GetWorld(),
            OurOldVelocity = vel
        })
        return
    end

    self.m_Traveled = self.m_Traveled + step
    self:SetPos(nextPos)
    if step > 0.001 then
        self:SetAngles(vel:Angle())
    end

    self:NextThink(now)
    return true
end

function ENT:ExplosionEvent(colData)
    if self.m_AirburstDetonated then
        local pos = self:GetPos()
        local fx = _G.CoD_MW2FX
        if fx and fx.PlayImpact then
            fx.PlayImpact("grenade_explode", "default", pos, Vector(0, 0, 1))
        else
            local ed = EffectData()
            ed:SetOrigin(pos)
            util.Effect("Explosion", ed)
        end
        self:EmitSound("mwc_iw5.xm25.explo")
        return
    end
    BaseClass.ExplosionEvent(self, colData)
end
