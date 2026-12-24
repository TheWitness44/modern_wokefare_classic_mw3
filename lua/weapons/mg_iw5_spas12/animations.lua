AddCSLuaFile()

-- MW3's SPAS-12 (MW3) (iw5_spas12_mp) animations & authentic IW5 timers.
local FRAMES = {
    ["viewmodel_spas12_ads_fire"] = 12,
    ["viewmodel_spas12_ads_rechamber"] = 28,
    ["viewmodel_spas12_fire"] = 12,
    ["viewmodel_spas12_grip_ads_fire"] = 12,
    ["viewmodel_spas12_grip_ads_rechamber"] = 28,
    ["viewmodel_spas12_grip_fire"] = 12,
    ["viewmodel_spas12_grip_idle"] = 1,
    ["viewmodel_spas12_grip_pullout"] = 32,
    ["viewmodel_spas12_grip_pullout_quick"] = 18,
    ["viewmodel_spas12_grip_putaway"] = 26,
    ["viewmodel_spas12_grip_putaway_quick"] = 8,
    ["viewmodel_spas12_grip_rechamber"] = 28,
    ["viewmodel_spas12_grip_reload_in"] = 40,
    ["viewmodel_spas12_grip_reload_loop"] = 26,
    ["viewmodel_spas12_grip_reload_out"] = 30,
    ["viewmodel_spas12_grip_sprint_in"] = 6,
    ["viewmodel_spas12_grip_sprint_loop"] = 16,
    ["viewmodel_spas12_grip_sprint_out"] = 9,
    ["viewmodel_spas12_idle"] = 1,
    ["viewmodel_spas12_pullout"] = 32,
    ["viewmodel_spas12_pullout_quick"] = 23,
    ["viewmodel_spas12_putaway"] = 26,
    ["viewmodel_spas12_putaway_quick"] = 13,
    ["viewmodel_spas12_rechamber"] = 28,
    ["viewmodel_spas12_reload_in"] = 40,
    ["viewmodel_spas12_reload_loop"] = 26,
    ["viewmodel_spas12_reload_out"] = 30,
    ["viewmodel_spas12_sprint_in"] = 6,
    ["viewmodel_spas12_sprint_loop"] = 16,
    ["viewmodel_spas12_sprint_out"] = 9
}

local TIMERS = {
    pullout = 1.075, first_raise = 1.075, pullout_quick = 0.750, pullout_empty = 1.075,
    putaway = 0.830, putaway_quick = 0.250, putaway_empty = 0.830,
    rel_start = 1.000, rel_start_add = 0.600, rel_loop = 0.667, rel_loop_add = 0.667, rel_end = 1.000,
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
local function ejectSemi(self) if self.RoundsUntilRechamber == -1 then self:DoEjection("eject") end end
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
    Idle = {Sequences = {"viewmodel_spas12_idle"}, Fps = 30},
    Inspect = {Sequences = {"viewmodel_spas12_idle"}, Fps = 30, Length = 1},
    Draw = clip("viewmodel_spas12_pullout", TIMERS.pullout, RAISE),
    Equip = clip("viewmodel_spas12_pullout", TIMERS.first_raise, RAISE),
    Draw_Quick = clip("viewmodel_spas12_pullout_quick", TIMERS.pullout_quick, RAISE),
    Draw_Empty = clip("viewmodel_spas12_pullout", TIMERS.pullout_empty, RAISE),
    Holster = clip("viewmodel_spas12_putaway", TIMERS.putaway),
    Holster_Quick = clip("viewmodel_spas12_putaway_quick", TIMERS.putaway_quick),
    Holster_Empty = clip("viewmodel_spas12_putaway", TIMERS.putaway_empty),
    Holster_Quick_Empty = clip("viewmodel_spas12_putaway_quick", TIMERS.putaway_quick),
    Fire = clip("viewmodel_spas12_fire", nil, {{0, muzzleFlash}, {2, ejectSemi}}),
    Fire_Ads = clip("viewmodel_spas12_ads_fire", nil, {{0, muzzleFlash}, {2, ejectSemi}}),
    Rechamber = rechamber("viewmodel_spas12_rechamber", 0.467, {{4, snd("mwc_iw5.nt.weap_spas12_open_plr")}, {10, snd("mwc_iw5.nt.weap_spas12_close_plr")}, {4, eject}}),
    Rechamber_Ads = rechamber("viewmodel_spas12_ads_rechamber", 0.467, {{1, snd("mwc_iw5.nt.weap_spas12_open_plr")}, {7, snd("mwc_iw5.nt.weap_spas12_close_plr")}, {1, eject}}),
    Reload_Start = segment("viewmodel_spas12_reload_in", TIMERS.rel_start, TIMERS.rel_start_add, {{0, snd("mwc_iw5.nt.weap_spas12_lift_plr")}, {24, snd("mwc_iw5.nt.weap_spas12_loop_plr")}}),
    Reload_Loop = segment("viewmodel_spas12_reload_loop", TIMERS.rel_loop, TIMERS.rel_loop_add, {{10, snd("mwc_iw5.nt.weap_spas12_loop_plr")}}),
    Reload_End = segment("viewmodel_spas12_reload_out", TIMERS.rel_end, nil, {{6, snd("mwc_iw5.nt.weap_spas12_open_plr")}, {12, snd("mwc_iw5.nt.weap_spas12_close_plr")}}),
    Sprint_In = clip("viewmodel_spas12_sprint_in", TIMERS.sprint_in),
    Sprint_Loop = clip("viewmodel_spas12_sprint_loop", TIMERS.sprint_loop),
    Sprint_Out = clip("viewmodel_spas12_sprint_out", TIMERS.sprint_out),
    Hybrid_Scope_Up = {Sequences = {"viewmodel_spas12_hybrid_scope_up"}, Fps = 30, Length = 1.4667, Events = {{Time = 0 / 30, Callback = snd("mwc_iw5.nt.weap_hybrid_flip_scope_lift_plr")}, {Time = 20 / 30, Callback = snd("mwc_iw5.nt.weap_hybrid_flip_scope_on_plr")}}},
    Hybrid_Scope_Down = {Sequences = {"viewmodel_spas12_hybrid_scope_down"}, Fps = 30, Length = 1.1, Events = {{Time = 0 / 30, Callback = snd("mwc_iw5.nt.weap_hybrid_flip_scope_lift_plr")}, {Time = 11 / 30, Callback = snd("mwc_iw5.nt.weap_hybrid_flip_scope_off_plr")}}},
    Hamr_Switch_On = {Sequences = {"viewmodel_spas12_hamr_reflex_switch_on"}, Fps = 30, Length = 1.3, Events = {{Time = 0 / 30, Callback = snd("mwc_iw5.nt.weap_hybrid_scope_lift_plr")}, {Time = 12 / 30, Callback = snd("mwc_iw5.nt.weap_hybrid_scope_on_plr")}}},
    Hamr_Switch_Off = {Sequences = {"viewmodel_spas12_hamr_reflex_switch_off"}, Fps = 30, Length = 1.3, Events = {{Time = 0 / 30, Callback = snd("mwc_iw5.nt.weap_hybrid_scope_lift_plr")}, {Time = 12 / 30, Callback = snd("mwc_iw5.nt.weap_hybrid_scope_off_plr")}}},
})

SWEP.IW4SegmentedReload = {
    Start = {Time = 1.000, Add = 0.600},
    Loop = {Time = 0.667, Add = 0.667},
    End = {Time = 1.000}
}

SWEP.GhostsAnimationSets = {}
SWEP.GhostsAnimationSets.grip = finish({
    Idle = {Sequences = {"viewmodel_spas12_grip_idle"}, Fps = 30},
    Inspect = {Sequences = {"viewmodel_spas12_grip_idle"}, Fps = 30, Length = 1},
    Draw = clip("viewmodel_spas12_grip_pullout", TIMERS.pullout, RAISE),
    Equip = clip("viewmodel_spas12_grip_pullout", TIMERS.first_raise, RAISE),
    Draw_Quick = clip("viewmodel_spas12_grip_pullout_quick", TIMERS.pullout_quick, RAISE),
    Draw_Empty = clip("viewmodel_spas12_grip_pullout", TIMERS.pullout_empty, RAISE),
    Holster = clip("viewmodel_spas12_grip_putaway", TIMERS.putaway),
    Holster_Quick = clip("viewmodel_spas12_grip_putaway_quick", TIMERS.putaway_quick),
    Holster_Empty = clip("viewmodel_spas12_grip_putaway", TIMERS.putaway_empty),
    Holster_Quick_Empty = clip("viewmodel_spas12_grip_putaway_quick", TIMERS.putaway_quick),
    Fire = clip("viewmodel_spas12_grip_fire", nil, {{0, muzzleFlash}, {2, ejectSemi}}),
    Fire_Ads = clip("viewmodel_spas12_grip_ads_fire", nil, {{0, muzzleFlash}, {2, ejectSemi}}),
    Rechamber = rechamber("viewmodel_spas12_grip_rechamber", 0.467, {{0, snd("mwc_iw5.nt.weap_spas12_lift_plr")}, {4, snd("mwc_iw5.nt.weap_spas12_open_plr")}, {10, snd("mwc_iw5.nt.weap_spas12_close_plr")}, {4, eject}}),
    Rechamber_Ads = rechamber("viewmodel_spas12_grip_ads_rechamber", 0.467, {{1, snd("mwc_iw5.nt.weap_spas12_open_plr")}, {7, snd("mwc_iw5.nt.weap_spas12_close_plr")}, {1, eject}}),
    Reload_Start = segment("viewmodel_spas12_grip_reload_in", TIMERS.rel_start, TIMERS.rel_start_add, {{0, snd("mwc_iw5.nt.weap_spas12_lift_plr")}, {24, snd("mwc_iw5.nt.weap_spas12_loop_plr")}}),
    Reload_Loop = segment("viewmodel_spas12_grip_reload_loop", TIMERS.rel_loop, TIMERS.rel_loop_add, {{10, snd("mwc_iw5.nt.weap_spas12_loop_plr")}}),
    Reload_End = segment("viewmodel_spas12_grip_reload_out", TIMERS.rel_end, nil, {{6, snd("mwc_iw5.nt.weap_spas12_open_plr")}, {12, snd("mwc_iw5.nt.weap_spas12_close_plr")}}),
    Sprint_In = clip("viewmodel_spas12_grip_sprint_in", TIMERS.sprint_in),
    Sprint_Loop = clip("viewmodel_spas12_grip_sprint_loop", TIMERS.sprint_loop),
    Sprint_Out = clip("viewmodel_spas12_grip_sprint_out", TIMERS.sprint_out),
    Hybrid_Scope_Up = {Sequences = {"viewmodel_spas12_grip_hybrid_scope_up"}, Fps = 30, Length = 1.4667, Events = {{Time = 0 / 30, Callback = snd("mwc_iw5.nt.weap_hybrid_flip_scope_lift_plr")}, {Time = 20 / 30, Callback = snd("mwc_iw5.nt.weap_hybrid_flip_scope_on_plr")}}},
    Hybrid_Scope_Down = {Sequences = {"viewmodel_spas12_grip_hybrid_scope_down"}, Fps = 30, Length = 1.1, Events = {{Time = 0 / 30, Callback = snd("mwc_iw5.nt.weap_hybrid_flip_scope_lift_plr")}, {Time = 11 / 30, Callback = snd("mwc_iw5.nt.weap_hybrid_flip_scope_off_plr")}}},
    Hamr_Switch_On = {Sequences = {"viewmodel_spas12_grip_hamr_reflex_switch_on"}, Fps = 30, Length = 1.3, Events = {{Time = 0 / 30, Callback = snd("mwc_iw5.nt.weap_hybrid_scope_lift_plr")}, {Time = 12 / 30, Callback = snd("mwc_iw5.nt.weap_hybrid_scope_on_plr")}}},
    Hamr_Switch_Off = {Sequences = {"viewmodel_spas12_grip_hamr_reflex_switch_off"}, Fps = 30, Length = 1.3, Events = {{Time = 0 / 30, Callback = snd("mwc_iw5.nt.weap_hybrid_scope_lift_plr")}, {Time = 12 / 30, Callback = snd("mwc_iw5.nt.weap_hybrid_scope_off_plr")}}},
})
