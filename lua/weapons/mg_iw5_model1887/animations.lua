AddCSLuaFile()

-- MW3's Model 1887 (MW3) (iw5_1887_mp) animations & authentic IW5 timers.
local FRAMES = {
    ["viewmodel_model1887_ads_fire"] = 12,
    ["viewmodel_model1887_ads_rechamber"] = 35,
    ["viewmodel_model1887_fire"] = 12,
    ["viewmodel_model1887_first_time_pullout"] = 59,
    ["viewmodel_model1887_idle"] = 1,
    ["viewmodel_model1887_pullout"] = 37,
    ["viewmodel_model1887_pullout_empty"] = 28,
    ["viewmodel_model1887_pullout_quick"] = 24,
    ["viewmodel_model1887_putaway"] = 25,
    ["viewmodel_model1887_putaway_quick"] = 13,
    ["viewmodel_model1887_rechamber"] = 35,
    ["viewmodel_model1887_reload_end"] = 41,
    ["viewmodel_model1887_reload_loop"] = 33,
    ["viewmodel_model1887_reload_start"] = 59,
    ["viewmodel_model1887_sprint_in"] = 6,
    ["viewmodel_model1887_sprint_loop"] = 16,
    ["viewmodel_model1887_sprint_out"] = 9
}

local TIMERS = {
    pullout = 1.233, first_raise = 1.567, pullout_quick = 0.750, pullout_empty = 0.830,
    putaway = 0.750, putaway_quick = 0.250, putaway_empty = 0.750,
    rel_start = 1.500, rel_start_add = 1.450, rel_loop = 0.650, rel_loop_empty = 0.850, rel_loop_add = 0.600, rel_end = 1.250,
    sprint_in = 0.230, sprint_loop = 0.580, sprint_out = 0.300
}
local ADS_IN, ADS_OUT = 0.200, 0.200

local function secs(seq) return (FRAMES[seq] or 1) / 30 end
local function snd(name) return function(self) self:DoSound(Sound(name)) end end

local function clip(seq, length, marks)
    local natural = secs(seq)
    local events = {}
    for _, mark in ipairs(marks or {}) do
        table.insert(events, {Time = mark[1] / 30, Callback = mark[2]})
    end
    return {Sequences = {seq}, Fps = 30 * natural / (length or natural), Length = natural, Events = events}
end

local function reload(seq, length, addTime, marks)
    local animation = clip(seq, length, marks)
    animation.MagLength = math.min(length, addTime) * animation.Fps / 30
    return animation
end

local function segment(seq, length, addTime, marks)
    local animation = clip(seq, length, marks)
    if addTime ~= nil and addTime > 0 then animation.MagLength = math.min(length, addTime) * animation.Fps / 30 end
    return animation
end

local function rechamber(seq, gate, marks)
    local animation = clip(seq, nil, marks)
    animation.Length = gate
    return animation
end

local function muzzleFlash(self) self:DoParticle("MuzzleFlash", "muzzle") end
local function eject(self) self:DoEjection("eject") end
local function hold(length) return {Base = "Idle", Fps = 30, Length = length} end
local RAISE = {{0, snd("mwc_iw5.raise")}}

local function finish(set)
    if set.Sprint_Loop then set.Sprint_Loop.NextSequence = "Sprint_Loop" end
    for _, name in ipairs({"Draw", "Equip", "Draw_Quick", "Draw_Empty", "Fire", "Fire_Ads", "Rechamber", "Rechamber_Ads", "Reload", "Reload_Empty", "Sprint_Out"}) do
        if set[name] then set[name].NextSequence = "Idle" end
    end
    set.Super_Sprint_In = {Base = "Sprint_In"}
    set.Super_Sprint_Loop = {Base = "Sprint_Loop"}
    set.Super_Sprint_Out = {Base = "Sprint_Out"}
    set.Ads_In = hold(ADS_IN)
    set.Ads_Out = hold(ADS_OUT)
    set.Jog_Out = hold(1)
    set.Jump = hold(1)
    set.Land = hold(1)
    return set
end

SWEP.Animations = finish({
    Idle = {Sequences = {"viewmodel_model1887_idle"}, Fps = 30},
    Inspect = {Sequences = {"viewmodel_model1887_idle"}, Fps = 30, Length = 1},
    Draw = clip("viewmodel_model1887_pullout", TIMERS.pullout, RAISE),
    Equip = clip("viewmodel_model1887_first_time_pullout", TIMERS.first_raise, {{0, snd("mwc_iw5.nt.weap_m1887_lift_plr")}, {12, snd("mwc_iw5.nt.weap_m1887_open_plr")}, {24, snd("mwc_iw5.nt.weap_m1887_close_plr")}}),
    Draw_Quick = clip("viewmodel_model1887_pullout_quick", TIMERS.pullout_quick, RAISE),
    Draw_Empty = clip("viewmodel_model1887_pullout_empty", TIMERS.pullout_empty, RAISE),
    Holster = clip("viewmodel_model1887_putaway", TIMERS.putaway),
    Holster_Quick = clip("viewmodel_model1887_putaway_quick", TIMERS.putaway_quick),
    Holster_Empty = clip("viewmodel_model1887_putaway", TIMERS.putaway_empty),
    Holster_Quick_Empty = clip("viewmodel_model1887_putaway_quick", TIMERS.putaway_quick),
    Fire = clip("viewmodel_model1887_fire", nil, {{0, muzzleFlash}}),
    Fire_Ads = clip("viewmodel_model1887_ads_fire", nil, {{0, muzzleFlash}}),
    Rechamber = rechamber("viewmodel_model1887_rechamber", 0.750, {{0, snd("mwc_iw5.nt.weap_m1887_lift_plr")}, {6, snd("mwc_iw5.nt.weap_m1887_open_plr")}, {16, snd("mwc_iw5.nt.weap_m1887_close_plr")}, {6, eject}}),
    Rechamber_Ads = rechamber("viewmodel_model1887_ads_rechamber", 0.750, {{0, snd("mwc_iw5.nt.weap_m1887_lift_plr")}, {6, snd("mwc_iw5.nt.weap_m1887_open_plr")}, {16, snd("mwc_iw5.nt.weap_m1887_close_plr")}, {6, eject}}),
    Reload_Start = segment("viewmodel_model1887_reload_start", TIMERS.rel_start, TIMERS.rel_start_add, {{0, snd("mwc_iw5.nt.weap_m1887_lift_plr")}, {8, snd("mwc_iw5.nt.weap_m1887_open_plr")}, {53, snd("mwc_iw5.nt.weap_m1887_loop_plr")}}),
    Reload_Loop = segment("viewmodel_model1887_reload_loop", TIMERS.rel_loop, TIMERS.rel_loop_add, {{27, snd("mwc_iw5.nt.weap_m1887_loop_plr")}}),
    Reload_Loop_Empty = segment("viewmodel_model1887_reload_loop", TIMERS.rel_loop_empty, TIMERS.rel_loop_add, {{27, snd("mwc_iw5.nt.weap_m1887_loop_plr")}}),
    Reload_End = segment("viewmodel_model1887_reload_end", TIMERS.rel_end, nil, {{15, snd("mwc_iw5.nt.weap_m1887_close_plr")}}),
    Sprint_In = clip("viewmodel_model1887_sprint_in", TIMERS.sprint_in),
    Sprint_Loop = clip("viewmodel_model1887_sprint_loop", TIMERS.sprint_loop),
    Sprint_Out = clip("viewmodel_model1887_sprint_out", TIMERS.sprint_out),
})

SWEP.IW4SegmentedReload = {
    Start = {Time = 1.500, Add = 1.450},
    Loop = {Time = 0.650, Add = 0.600},
    End = {Time = 1.250}
}
