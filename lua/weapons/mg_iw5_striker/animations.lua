AddCSLuaFile()

-- MW3's Striker (MW3) (iw5_striker_mp) animations & authentic IW5 timers.
local FRAMES = {
    ["viewmodel_striker_fire"] = 15,
    ["viewmodel_striker_fire_ads"] = 10,
    ["viewmodel_striker_idle"] = 1,
    ["viewmodel_striker_pullout"] = 26,
    ["viewmodel_striker_pullout_quick"] = 14,
    ["viewmodel_striker_putaway"] = 25,
    ["viewmodel_striker_putaway_quick"] = 9,
    ["viewmodel_striker_reload_intro"] = 43,
    ["viewmodel_striker_reload_loop"] = 26,
    ["viewmodel_striker_reload_out"] = 13,
    ["viewmodel_striker_sprint_in"] = 6,
    ["viewmodel_striker_sprint_loop"] = 16,
    ["viewmodel_striker_sprint_out"] = 9
}

local TIMERS = {
    pullout = 1.000, first_raise = 1.000, pullout_quick = 0.250, pullout_empty = 0.750,
    putaway = 0.830, putaway_quick = 0.250, putaway_empty = 0.430,
    rel_start = 1.146, rel_start_add = 0.850, rel_loop = 0.666, rel_loop_add = 0.300, rel_end = 0.433,
    sprint_in = 0.300, sprint_loop = 0.580, sprint_out = 0.300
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
    Idle = {Sequences = {"viewmodel_striker_idle"}, Fps = 30},
    Inspect = {Sequences = {"viewmodel_striker_idle"}, Fps = 30, Length = 1},
    Draw = clip("viewmodel_striker_pullout", TIMERS.pullout, RAISE),
    Equip = clip("viewmodel_striker_pullout", TIMERS.first_raise, RAISE),
    Draw_Quick = clip("viewmodel_striker_pullout_quick", TIMERS.pullout_quick, RAISE),
    Draw_Empty = clip("viewmodel_striker_pullout", TIMERS.pullout_empty, RAISE),
    Holster = clip("viewmodel_striker_putaway", TIMERS.putaway),
    Holster_Quick = clip("viewmodel_striker_putaway_quick", TIMERS.putaway_quick),
    Holster_Empty = clip("viewmodel_striker_putaway", TIMERS.putaway_empty),
    Holster_Quick_Empty = clip("viewmodel_striker_putaway_quick", TIMERS.putaway_quick),
    Fire = clip("viewmodel_striker_fire", nil, {{0, muzzleFlash}, {0, eject}}),
    Fire_Ads = clip("viewmodel_striker_fire_ads", nil, {{0, muzzleFlash}, {0, eject}}),
    Reload_Start = segment("viewmodel_striker_reload_intro", TIMERS.rel_start, TIMERS.rel_start_add, {{0, snd("mwc_iw5.nt.weap_striker_lift_plr")}, {20, snd("mwc_iw5.nt.weap_striker_clipin_plr")}, {36, snd("mwc_iw5.nt.weap_striker_chamber_plr")}}),
    Reload_Loop = segment("viewmodel_striker_reload_loop", TIMERS.rel_loop, TIMERS.rel_loop_add, {{3, snd("mwc_iw5.nt.weap_striker_clipin_plr")}, {19, snd("mwc_iw5.nt.weap_striker_chamber_plr")}}),
    Reload_End = segment("viewmodel_striker_reload_out", TIMERS.rel_end, nil, {{0, snd("mwc_iw5.nt.weap_striker_end_plr")}}),
    Sprint_In = clip("viewmodel_striker_sprint_in", TIMERS.sprint_in),
    Sprint_Loop = clip("viewmodel_striker_sprint_loop", TIMERS.sprint_loop),
    Sprint_Out = clip("viewmodel_striker_sprint_out", TIMERS.sprint_out),
    Hybrid_Scope_Up = {Sequences = {"viewmodel_striker_hybrid_scope_up"}, Fps = 30, Length = 1.4667, Events = {{Time = 0 / 30, Callback = snd("mwc_iw5.nt.weap_hybrid_flip_scope_lift_plr")}, {Time = 20 / 30, Callback = snd("mwc_iw5.nt.weap_hybrid_flip_scope_on_plr")}}},
    Hybrid_Scope_Down = {Sequences = {"viewmodel_striker_hybrid_scope_down"}, Fps = 30, Length = 1.1, Events = {{Time = 0 / 30, Callback = snd("mwc_iw5.nt.weap_hybrid_flip_scope_lift_plr")}, {Time = 11 / 30, Callback = snd("mwc_iw5.nt.weap_hybrid_flip_scope_off_plr")}}},
    Hamr_Switch_On = {Sequences = {"viewmodel_striker_hamr_reflex_switch_on"}, Fps = 30, Length = 1.3, Events = {{Time = 0 / 30, Callback = snd("mwc_iw5.nt.weap_hybrid_scope_lift_plr")}, {Time = 12 / 30, Callback = snd("mwc_iw5.nt.weap_hybrid_scope_on_plr")}}},
    Hamr_Switch_Off = {Sequences = {"viewmodel_striker_hamr_reflex_switch_off"}, Fps = 30, Length = 1.3, Events = {{Time = 0 / 30, Callback = snd("mwc_iw5.nt.weap_hybrid_scope_lift_plr")}, {Time = 12 / 30, Callback = snd("mwc_iw5.nt.weap_hybrid_scope_off_plr")}}},
})

SWEP.IW4SegmentedReload = {
    Start = {Time = 1.146, Add = 0.850},
    Loop = {Time = 0.666, Add = 0.300},
    End = {Time = 0.433}
}
