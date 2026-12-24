AddCSLuaFile()

-- Real-world USMC MK 153 SMAW — MK 3 Mod 0 HEDM (High-Explosive, Dual-Mode) 83mm rocket.
-- Features the dual-mode nose crush switch:
--   * Hard targets (armored vehicles, thick concrete/stone/metal) -> Quick / Instantaneous detonation
--   * Soft targets / light cover / thin walls (wood, plaster, drywall, glass, sandbags, doors, thin bunkers)
--     -> Penetrating Delay mode: punches through the wall/cover, travels ~0.7 m inside, and detonates
--        the full 83mm HE warhead INSIDE the room/behind cover after a ~15 ms fuse delay.
ENT.Type = "anim"
ENT.Base = "mg_iw4_missile"
ENT.PrintName = "MK 3 HEDM"
ENT.Spawnable = false
ENT.AutomaticFrameAdvance = false
ENT.IW4Explosive = {shake = "grenade"}

if CLIENT then return end

local function getBase()
    local stored = scripted_ents.GetStored("mg_iw4_missile")
    return stored and stored.t
end

local AIR_CLASSES = {npc_helicopter = true, npc_combinegunship = true, npc_combinedropship = true, npc_strider = true}
local SOFT_MATS = {
    [MAT_WOOD] = true,
    [MAT_GRASS] = true,
    [MAT_GLASS] = true,
    [MAT_PLASTIC] = true,
    [MAT_DIRT] = true,
    [MAT_SAND] = true,
    [MAT_GRATE] = true,
    [MAT_FOLIAGE] = true,
    [MAT_VENT] = true,
    [MAT_COMPUTER] = true,
    [MAT_SNOW] = true,
    [MAT_TILE] = true,
    [MAT_FLESH] = true,
    [MAT_ANTLION] = true,
    [MAT_ALIENFLESH] = true,
}

local VEHICLE_DAMAGE = 1250
local OCCUPANT_DAMAGE = 650
local AUTO_MAX_THICKNESS = 56   -- ~1.4 m max auto-breach wall thickness (handles angled thin walls)
local DELAY_MAX_THICKNESS = 72  -- ~1.8 m max forced-delay breach thickness
local INTERIOR_TRAVEL = 56      -- ~1.4 m travel past inner wall face before detonation
local WALL_STEP = 4
local FUSE_DELAY = 0.12         -- 120 ms breaching crush-switch delay (clear punch-through -> BOOM inside)

local function isVehicleRoot(ent)
    if not IsValid(ent) then return false end
    if AIR_CLASSES[ent:GetClass()] or ent.IW4AirTarget or ent.isWacAircraft then return true end
    if ent.IsGlideVehicle or ent.IsSimfphyscar or ent.IsScar or ent.LVS then return true end
    if ent:IsVehicle() and ent:GetClass() ~= "prop_vehicle_prisoner_pod" then return true end
    return false
end

local function findVehicleRoot(ent)
    local cur = ent
    for _ = 1, 6 do
        if not IsValid(cur) then return nil end
        if isVehicleRoot(cur) then return cur end
        cur = cur:GetParent()
    end
    return nil
end

local function damageOccupant(victim, attacker, inflictor, pos)
    if not IsValid(victim) then return end
    if victim:IsPlayer() and not victim:Alive() then return end
    local info = DamageInfo()
    info:SetAttacker(attacker)
    info:SetInflictor(inflictor)
    info:SetDamage(OCCUPANT_DAMAGE)
    info:SetDamageType(bit.bor(DMG_BLAST, DMG_DIRECT))
    info:SetDamagePosition(pos)
    victim:TakeDamageInfo(info)
end

local function hitArmorVehicle(self, veh, pos)
    local owner = self.m_Owner
    local attacker = IsValid(owner) and owner or self
    local inflictor = self.GetKillInflictor and self:GetKillInflictor() or self

    local hitOccupants = {}
    local function damageSeat(seat)
        if not IsValid(seat) or not seat.GetDriver then return end
        local drv = seat:GetDriver()
        if IsValid(drv) and not hitOccupants[drv] then
            hitOccupants[drv] = true
            damageOccupant(drv, attacker, inflictor, pos)
        end
    end

    damageSeat(veh)
    if veh.seats and istable(veh.seats) then
        for _, seat in pairs(veh.seats) do damageSeat(seat) end
    end
    if veh.pSeats and istable(veh.pSeats) then
        for _, seat in pairs(veh.pSeats) do damageSeat(seat) end
    end
    if veh.GetPassengerSeats then
        local seats = veh:GetPassengerSeats()
        if istable(seats) then
            for _, seat in pairs(seats) do damageSeat(seat) end
        end
    end
    for _, ply in player.Iterator() do
        if not hitOccupants[ply] and ply:Alive() then
            local pVeh = ply.GlideGetVehicle and ply:GlideGetVehicle()
            local seat = ply:GetVehicle()
            if pVeh == veh or seat == veh or (IsValid(seat) and findVehicleRoot(seat) == veh) then
                hitOccupants[ply] = true
                damageOccupant(ply, attacker, inflictor, pos)
            end
        end
    end

    local info = DamageInfo()
    info:SetAttacker(attacker)
    info:SetInflictor(inflictor)
    info:SetDamage(VEHICLE_DAMAGE)
    info:SetDamageType(veh:GetClass() == "npc_strider" and DMG_GENERIC or bit.bor(DMG_BLAST, DMG_AIRBOAT, DMG_DIRECT))
    info:SetDamagePosition(pos)
    if self.m_Vel then
        info:SetDamageForce(self.m_Vel:GetNormalized() * VEHICLE_DAMAGE * 40)
    end
    veh:TakeDamageInfo(info)
end

local function isPointSolid(pos, filter)
    local tr = util.TraceLine({
        start = pos,
        endpos = pos,
        filter = filter,
        mask = MASK_SHOT
    })
    return tr.StartSolid
end

local function findWallExit(hitPos, dir, filter, maxThick)
    local sawSolid = false
    for dist = 2, maxThick, WALL_STEP do
        local probe = hitPos + dir * dist
        if isPointSolid(probe, filter) then
            sawSolid = true
        elseif sawSolid or dist >= WALL_STEP then
            local backTr = util.TraceLine({
                start = probe,
                endpos = hitPos + dir * 1,
                filter = filter,
                mask = MASK_SHOT
            })
            if backTr.Hit and not backTr.StartSolid then
                return backTr.HitPos + backTr.HitNormal * 4, backTr.HitNormal
            end
            return probe, dir
        end
    end
    return nil
end

function ENT:GetFuseMode()
    local owner = self.m_Owner
    if IsValid(owner) and owner:IsPlayer() then
        local wep = owner:GetWeapon(self:GetWeaponClass())
        if IsValid(wep) and wep.GetFiremode and wep.Firemodes then
            local fm = wep.Firemodes[wep:GetFiremode()]
            if fm and fm.FuseMode then
                return fm.FuseMode
            end
        end
    end
    return "auto"
end

function ENT:Impact(tr)
    local base = getBase()
    local hit = tr.Entity
    local owner = self.m_Owner
    local attacker = IsValid(owner) and owner or self

    -- Direct vehicle hit -> always Quick / Instantaneous anti-armor detonation
    local veh = findVehicleRoot(hit)
    if not IsValid(veh) then
        for _, ent in ipairs(ents.FindInSphere(tr.HitPos, 48)) do
            veh = findVehicleRoot(ent)
            if IsValid(veh) then break end
        end
    end
    if IsValid(veh) then
        hitArmorVehicle(self, veh, tr.HitPos)
        if base and base.Impact then base.Impact(self, tr) end
        return
    end

    -- Direct living target hit -> instantaneous detonation
    if IsValid(hit) and (hit:IsPlayer() or hit:IsNPC() or hit:IsNextBot()) then
        if base and base.Impact then base.Impact(self, tr) end
        return
    end

    local mode = self:GetFuseMode()
    local isSoft = SOFT_MATS[tr.MatType] == true
    local shouldBreach = (mode == "delay") or (mode == "auto" and (isSoft or tr.HitWorld or IsValid(hit)))

    if shouldBreach and mode ~= "quick" and self.m_Vel and self.m_Vel:LengthSqr() > 1 then
        local dir = self.m_Vel:GetNormalized()
        local maxThick = (mode == "delay") and DELAY_MAX_THICKNESS or AUTO_MAX_THICKNESS
        local exitPos, exitNormal = findWallExit(tr.HitPos, dir, {self, owner}, maxThick)

        if exitPos then
            -- Entry breach damage on destructible props/doors/glass
            if IsValid(hit) and not tr.HitWorld then
                local entryInfo = DamageInfo()
                entryInfo:SetAttacker(attacker)
                entryInfo:SetInflictor(self.GetKillInflictor and self:GetKillInflictor() or self)
                entryInfo:SetDamage(250)
                entryInfo:SetDamageType(bit.bor(DMG_BLAST, DMG_CLUB))
                entryInfo:SetDamagePosition(tr.HitPos)
                entryInfo:SetDamageForce(dir * 12000)
                hit:TakeDamageInfo(entryInfo)
            end

            -- Entry & exit breach thud, sparks, and scorch marks
            sound.Play(isSoft and "physics/wood/wood_crate_break3.wav" or "physics/concrete/concrete_impact_hard3.wav", tr.HitPos, 90, 95, 1)
            util.Decal("Scorch", tr.HitPos - dir * 4, tr.HitPos + dir * 12)
            util.Decal("Scorch", exitPos + dir * 4, exitPos - dir * 12)
            local fxIn = EffectData()
            fxIn:SetOrigin(tr.HitPos)
            fxIn:SetNormal(tr.HitNormal)
            fxIn:SetMagnitude(2)
            fxIn:SetScale(1.4)
            util.Effect("ManhackSparks", fxIn, true, true)
            local fxOut = EffectData()
            fxOut:SetOrigin(exitPos)
            fxOut:SetNormal(exitNormal or dir)
            fxOut:SetMagnitude(3)
            fxOut:SetScale(2.0)
            util.Effect("ManhackSparks", fxOut, true, true)

            -- Travel ~1.4 m inside the room/behind cover (or stop at interior wall/target)
            local innerTr = util.TraceLine({
                start = exitPos,
                endpos = exitPos + dir * INTERIOR_TRAVEL,
                filter = {self, owner},
                mask = MASK_SHOT
            })
            local detPos = innerTr.Hit and (innerTr.HitPos + innerTr.HitNormal * 4) or (exitPos + dir * INTERIOR_TRAVEL)
            local detNormal = innerTr.Hit and innerTr.HitNormal or vector_up

            -- Pause flight during the 120 ms crush-switch delay, then detonate the full 83mm warhead INSIDE!
            self:SetNoDraw(true)
            self.m_Exploded = true
            local fakeTr = {
                HitPos = detPos,
                HitNormal = detNormal,
                Entity = innerTr.Hit and innerTr.Entity or game.GetWorld(),
                HitWorld = not (innerTr.Hit and IsValid(innerTr.Entity)),
                MatType = innerTr.Hit and innerTr.MatType or MAT_CONCRETE,
                HitSky = false
            }
            timer.Simple(FUSE_DELAY, function()
                if not IsValid(self) then return end
                self.m_Exploded = false
                self:SetPos(detPos)
                if base and base.Impact then base.Impact(self, fakeTr) end
            end)
            return
        end
    end

    -- Hard thick surface or Quick mode -> instantaneous outer-surface detonation
    if base and base.Impact then base.Impact(self, tr) end
end
