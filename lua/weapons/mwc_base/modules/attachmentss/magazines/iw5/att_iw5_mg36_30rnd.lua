-- G36C 30-round magazine conversion for the G36KV SAW (mg_iw5_mg36).
---@diagnostic disable: undefined-global
ATTACHMENT.Base = "att_magazine"
ATTACHMENT.Name = "30 Round Mag"
ATTACHMENT.Description = "Converts the G36KV SAW to the G36C's 30-round magazine and faster reload, improving ADS speed to 300 ms."
ATTACHMENT.Icon = Material("mwc/icons/mw3_shared/weapon_attachment_xmags.png")
ATTACHMENT.Bodygroups = {magazine = 1}
ATTACHMENT.AttachmentBodygroups = {}

local BaseClass = MWC_GetAttachmentBaseClass(ATTACHMENT.Base)

local function nt(alias)
    return function(self) self:DoSound(Sound(alias)) end
end

local G36_RELOAD_EVENTS = {
    {Time = 0 / 30, Callback = nt("mwc_iw5.nt.weap_g36_lift_plr")},
    {Time = 22 / 30, Callback = nt("mwc_iw5.nt.weap_g36_clipout_plr")},
    {Time = 37 / 30, Callback = nt("mwc_iw5.nt.weap_g36_clipin_plr")}
}

local G36_RELOAD_EMPTY_EVENTS = {
    {Time = 0 / 30, Callback = nt("mwc_iw5.nt.weap_g36_lift_plr")},
    {Time = 22 / 30, Callback = nt("mwc_iw5.nt.weap_g36_clipout_plr")},
    {Time = 37 / 30, Callback = nt("mwc_iw5.nt.weap_g36_clipin_plr")},
    {Time = 68 / 30, Callback = nt("mwc_iw5.nt.weap_mg36_chamber_plr")}
}

local G36_RELOAD = {
    Sequences = {"viewmodel_mg36_g36_reload"},
    Fps = 30,
    Length = 2.433,
    MagLength = 1.5,
    Events = G36_RELOAD_EVENTS
}

local G36_RELOAD_EMPTY = {
    Sequences = {"viewmodel_mg36_g36_reload_empty"},
    Fps = 30,
    Length = 3.10,
    MagLength = 1.5,
    Events = G36_RELOAD_EMPTY_EVENTS
}

local G36_GRIP_RELOAD = {
    Sequences = {"viewmodel_mg36_grip_g36_reload"},
    Fps = 30,
    Length = 2.433,
    MagLength = 1.5,
    Events = G36_RELOAD_EVENTS
}

local G36_GRIP_RELOAD_EMPTY = {
    Sequences = {"viewmodel_mg36_grip_g36_reload_empty"},
    Fps = 30,
    Length = 3.10,
    MagLength = 1.5,
    Events = G36_RELOAD_EMPTY_EVENTS
}

local function apply30RndAnims(anims, reloadAnim, reloadEmptyAnim)
    if not istable(anims) then return end
    anims.Reload = reloadAnim
    anims.Reload_Empty = reloadEmptyAnim
    for _, key in ipairs({"Ads_In", "Ads_Out"}) do
        local anim = anims[key]
        if istable(anim) and isnumber(anim.Length) then
            anim.Length = math.max(0.05, anim.Length - 0.08)
        else
            anims[key] = {Base = "Idle", Fps = 30, Length = 0.30}
        end
    end
end

function ATTACHMENT:Stats(weapon)
    BaseClass.Stats(self, weapon)
    weapon.Primary.ClipSize = 30
    weapon.Primary.DefaultClip = 120
    weapon.Primary.MaxAmmo = 180
    apply30RndAnims(weapon.Animations, G36_RELOAD, G36_RELOAD_EMPTY)
    -- Use the foregrip-blended 30-round reload sequences and keep the -80ms ADS delta when Grip is equipped
    if weapon.GhostsAnimationSets and weapon.GhostsAnimationSets.grip then
        weapon.GhostsAnimationSets = table.Copy(weapon.GhostsAnimationSets)
        apply30RndAnims(weapon.GhostsAnimationSets.grip, G36_GRIP_RELOAD, G36_GRIP_RELOAD_EMPTY)
    end
end
