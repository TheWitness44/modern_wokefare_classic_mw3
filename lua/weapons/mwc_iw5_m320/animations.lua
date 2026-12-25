AddCSLuaFile()

local function snd(name)
    return function(self) self:DoSound(Sound(name)) end
end

local FRAMES = {
    viewmodel_m320_ads_fire = 14, viewmodel_m320_fire = 14, viewmodel_m320_idle = 1, viewmodel_m320_pullout = 25, viewmodel_m320_putaway = 17, viewmodel_m320_reload = 78, viewmodel_m320_sprint_in = 10, viewmodel_m320_sprint_loop = 16, viewmodel_m320_sprint_out = 9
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
    Idle = still("viewmodel_m320_idle"),
    Inspect = still("viewmodel_m320_idle"),
    Draw = clip("viewmodel_m320_pullout", nil, nil),
    Equip = clip("viewmodel_m320_pullout", nil, nil),
    Draw_Quick = clip("viewmodel_m320_pullout", nil, nil),
    Draw_Empty = clip("viewmodel_m320_pullout", nil, nil),
    Holster = clip("viewmodel_m320_putaway", nil, nil),
    Holster_Quick = clip("viewmodel_m320_putaway", nil, nil),
    Holster_Empty = clip("viewmodel_m320_putaway", nil, nil),
    Fire = clip("viewmodel_m320_fire", nil, {{0, flash}}),
    Fire_Last = clip("viewmodel_m320_fire", nil, {{0, flash}}),
    Fire_Ads = clip("viewmodel_m320_ads_fire", nil, {{0, flash}}),
    Fire_Last_Ads = clip("viewmodel_m320_ads_fire", nil, {{0, flash}}),
    Reload = reload("viewmodel_m320_reload", 2.6, 1.872, {{2, snd("mwc_iw5.nt.weap_m320_lift_plr")}, {5, snd("mwc_iw5.nt.weap_m320_chamber_open_plr")}, {18, snd("mwc_iw5.nt.weap_m320_eject_plr")}, {42, snd("mwc_iw5.nt.weap_m320_load_plr")}, {56, snd("mwc_iw5.nt.weap_m320_chamber_close_plr")}}),
    Reload_Empty = reload("viewmodel_m320_reload", 2.6, 1.872, {{2, snd("mwc_iw5.nt.weap_m320_lift_plr")}, {5, snd("mwc_iw5.nt.weap_m320_chamber_open_plr")}, {18, snd("mwc_iw5.nt.weap_m320_eject_plr")}, {42, snd("mwc_iw5.nt.weap_m320_load_plr")}, {56, snd("mwc_iw5.nt.weap_m320_chamber_close_plr")}}),
    Sprint_In = thenPlay(clip("viewmodel_m320_sprint_in"), "Sprint_Loop"),
    Sprint_Loop = loop("viewmodel_m320_sprint_loop"),
    Sprint_Out = clip("viewmodel_m320_sprint_out"),
})
