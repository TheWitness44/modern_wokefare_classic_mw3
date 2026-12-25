AddCSLuaFile()

local function snd(name)
    return function(self) self:DoSound(Sound(name)) end
end

local FRAMES = {
    viewmodel_rpg_fire = 10, viewmodel_rpg_idle = 1, viewmodel_rpg_idle_empty = 1, viewmodel_rpg_pullout = 21, viewmodel_rpg_putaway = 14, viewmodel_rpg_reload = 79, viewmodel_rpg_sprint_in = 10, viewmodel_rpg_sprint_loop = 30, viewmodel_rpg_sprint_out = 10
}

local function secs(seq)
    return (FRAMES[seq] or 1) / 30
end

local function clip(seq, length, marks)
    local natural = secs(seq)
    local events = {}
    for _, mark in ipairs(marks or {}) do
        table.insert(events, {Time = mark[1] / 30, Callback = mark[2]})
    end
    return {Sequences = {seq}, Fps = 30 * natural / (length or natural), Length = natural, Events = events}
end

local function reload(seq, length, add, marks)
    local animation = clip(seq, length, marks)
    animation.MagLength = math.min(length, add > 0 and add or length) * animation.Fps / 30
    return animation
end

local function still(seq)
    return {Sequences = {seq}, Fps = 30, Length = 1}
end

local function loop(seq)
    local animation = clip(seq)
    animation.Continue = true
    return animation
end

local function hold(length, base)
    return {Base = base or "Idle", Fps = 30, Length = length}
end

local function thenPlay(anim, name)
    anim.NextSequence = name
    return anim
end

local function flash(self)
    self:DoParticle("MuzzleFlash", "muzzle")
end

local function finish(set)
    if set.Sprint_Loop then set.Sprint_Loop.NextSequence = "Sprint_Loop" end
    for _, name in ipairs({"Draw", "Equip", "Draw_Quick", "Draw_Empty", "Fire", "Fire_Last", "Fire_Ads", "Fire_Last_Ads", "Reload", "Reload_Empty", "Sprint_Out"}) do
        if set[name] then set[name].NextSequence = "Idle" end
    end
    set.Ads_In = hold(0.5)
    set.Ads_Out = hold(0.5)
    set.Jog_Out = hold(1)
    set.Jump = hold(1)
    set.Land = hold(1)
    set.Super_Sprint_In = {Base = "Sprint_In"}
    set.Super_Sprint_Loop = {Base = "Sprint_Loop"}
    set.Super_Sprint_Out = {Base = "Sprint_Out"}
    return set
end

SWEP.Animations = finish({
    Idle = still("viewmodel_rpg_idle"),
    Inspect = still("viewmodel_rpg_idle"),
    Idle_Empty = still("viewmodel_rpg_idle_empty"),
    Draw = clip("viewmodel_rpg_pullout", nil, {{0, snd("mwc_iw5.nt.weap_rpg_drop_plr")}}),
    Equip = clip("viewmodel_rpg_pullout", nil, {{0, snd("mwc_iw5.nt.weap_rpg_drop_plr")}}),
    Draw_Quick = clip("viewmodel_rpg_pullout", nil, {{0, snd("mwc_iw5.nt.weap_rpg_drop_plr")}}),
    Draw_Empty = clip("viewmodel_rpg_pullout", nil, {{0, snd("mwc_iw5.nt.weap_rpg_drop_plr")}}),
    Holster = clip("viewmodel_rpg_putaway", nil, nil),
    Holster_Quick = clip("viewmodel_rpg_putaway", nil, nil),
    Holster_Empty = clip("viewmodel_rpg_putaway", nil, nil),
    Fire = clip("viewmodel_rpg_fire", nil, {{0, flash}}),
    Fire_Last = clip("viewmodel_rpg_fire", nil, {{0, flash}}),
    Fire_Ads = clip("viewmodel_rpg_fire", nil, {{0, flash}}),
    Fire_Last_Ads = clip("viewmodel_rpg_fire", nil, {{0, flash}}),
    Reload = reload("viewmodel_rpg_reload", 2.633, 1.896, {{0, snd("mwc_iw5.nt.weap_rpg_lift_plr")}, {20, snd("mwc_iw5.nt.weap_rpg_insert_plr")}, {34, snd("mwc_iw5.nt.weap_rpg_twist_plr")}}),
    Reload_Empty = reload("viewmodel_rpg_reload", 2.633, 1.896, {{0, snd("mwc_iw5.nt.weap_rpg_lift_plr")}, {20, snd("mwc_iw5.nt.weap_rpg_insert_plr")}, {34, snd("mwc_iw5.nt.weap_rpg_twist_plr")}}),
    Sprint_In = thenPlay(clip("viewmodel_rpg_sprint_in"), "Sprint_Loop"),
    Sprint_Loop = loop("viewmodel_rpg_sprint_loop"),
    Sprint_Out = clip("viewmodel_rpg_sprint_out"),
})
