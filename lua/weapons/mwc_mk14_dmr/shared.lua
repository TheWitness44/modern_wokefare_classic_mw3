AddCSLuaFile()
include("weapons/mwc_mk14/shared.lua")
SWEP.PrintName = "MK14 EBR (DMR)"
SWEP.SubCategory = "Marksman Rifles"
SWEP.Primary.Ammo = "SniperPenetratedRound"
SWEP.Primary.Automatic = false
SWEP.Primary.RPM = 480
SWEP.Primary.BurstRounds = 1
SWEP.Primary.BurstDelay = 0
SWEP.Firemodes = {{Name = "Semi-Automatic", OnSet = function(self)
    self.Primary.Automatic = false
    self.Primary.BurstRounds = 1
    self.Primary.BurstDelay = 0
    return "Firemode_Semi"
end}}
SWEP.Bullet.Damage = {50, 29.4}
SWEP.Bullet.DropOffStartRange = 60
SWEP.Bullet.EffectiveRange = 150
SWEP.Bullet.HeadshotMultiplier = 2
SWEP.GhostsRelativeLocationDamage = {
    [HITGROUP_GENERIC] = 1, [HITGROUP_HEAD] = 2,
    [HITGROUP_CHEST] = 1, [HITGROUP_STOMACH] = 0.8,
    [HITGROUP_LEFTARM] = 0.75, [HITGROUP_RIGHTARM] = 0.75,
    [HITGROUP_LEFTLEG] = 0.75, [HITGROUP_RIGHTLEG] = 0.75
}
table.RemoveByValue(SWEP.Customization[1], "att_iw5_mk14_scope")
table.insert(SWEP.Customization[1], 1, "att_iw5_mk14_scope")
for _, scopeAtt in ipairs({"att_iw5_as50_scope", "att_iw5_barrett_scope", "att_iw5_l118a_scope", "att_iw5_msr_scope", "att_iw5_rsass_scope"}) do
    if not table.HasValue(SWEP.Customization[1], scopeAtt) then
        table.insert(SWEP.Customization[1], scopeAtt)
    end
end
SWEP.UniversalSightMounts.att_iw5_as50_scope = {
    Bone = "tag_red_dot",
    Position = Vector(0.0, 1.259, -0.4771),
    WorldPosition = Vector(0.0, 1.259, -0.4771),
    Bodygroups = {sight = 0},
    AimPos = Vector(-0.0575, -4.3019, -1.1763),
    AimAng = Angle(0, 0, 0)
}
SWEP.UniversalSightMounts.att_iw5_barrett_scope = {
    Bone = "tag_red_dot",
    Position = Vector(0.0, 0.0, -0.4239),
    WorldPosition = Vector(0.0, 0.0, -0.4239),
    Bodygroups = {sight = 0},
    AimPos = Vector(-0.0208, -3.8418, -1.2451),
    AimAng = Angle(0, 0, 0)
}
SWEP.UniversalSightMounts.att_iw5_l118a_scope = {
    Bone = "tag_red_dot",
    Position = Vector(0.0, 0.0, 2.0908),
    WorldPosition = Vector(0.0, 0.0, 2.0908),
    Bodygroups = {sight = 0},
    AimPos = Vector(-0.0065, -0.005, -1.0469),
    AimAng = Angle(0, 0, 0)
}
SWEP.UniversalSightMounts.att_iw5_msr_scope = {
    Bone = "tag_red_dot",
    Position = Vector(0.0, 3.2804, 2.0432),
    WorldPosition = Vector(0.0, 3.2804, 2.0432),
    Bodygroups = {sight = 0},
    AimPos = Vector(-0.0065, -4.8308, -1.1474),
    AimAng = Angle(0, 0, 0)
}
SWEP.UniversalSightMounts.att_iw5_rsass_scope = {
    Bone = "tag_red_dot",
    Position = Vector(0.0, 5.7716, 2.1351),
    WorldPosition = Vector(0.0, 5.7716, 2.1351),
    Bodygroups = {sight = 0},
    AimPos = Vector(-0.0065, -6.2376, -0.999),
    AimAng = Angle(0, 0, 0)
}
for index, slot in ipairs(SWEP.Customization) do
    if slot[1] == "att_underbarrel" then
        table.remove(SWEP.Customization, index)
        break
    end
end
mwc_ghosts_attachments.ConfigureWeapon(SWEP, "iw5", "dmr", {
    Optics = true,
    OpticRail = SWEP.MK14OpticRail,
    Families = {silencer = true, barrelrange = true, flashsuppress = true, xmags = true, fmj = true, barrelbored = true,
        firetypeburst = true},
    Mounts = {muzzle = SWEP.MK14MuzzleMount}
})

function SWEP:PostAttachment(attachment)
    self:DoBodygroup("bottom", 0)
end

if CLIENT then
    killicon.Add("mwc_mk14_dmr", "mwc/icons/mw3_mk14/kill_dmr", Color(255, 80, 0, 255))

    local icon = Material("mwc/icons/mw3_mk14/weapon_dmr")
    SWEP.WepSelectIcon = surface.GetTextureID("mwc/icons/mw3_mk14/weapon_dmr")
    local ICON_U0, ICON_V0, ICON_U1, ICON_V1 = 1 / 512, 20 / 256, 299 / 512, 142 / 256
    local ICON_ASPECT = 298 / 122

    function SWEP:DrawWeaponSelection(x, y, width, height, alpha)
        local w = math.min(width - 12, (height - 12) * ICON_ASPECT)
        local h = w / ICON_ASPECT
        surface.SetMaterial(icon)
        surface.SetDrawColor(255, 255, 255, alpha)
        surface.DrawTexturedRectUV(x + (width - w) * 0.5, y + (height - h) * 0.5, w, h,
            ICON_U0, ICON_V0, ICON_U1, ICON_V1)
    end
end
