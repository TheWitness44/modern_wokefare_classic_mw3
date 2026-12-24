AddCSLuaFile()

-- MW3's KSG 12 (iw5_ksg_mp) animations & authentic IW5 timers.
local FRAMES = {
    ["viewmodel_ksg_ads_fire"] = 10,
    ["viewmodel_ksg_ads_rechamber"] = 24,
    ["viewmodel_ksg_fire"] = 10,
    ["viewmodel_ksg_grip_ads_fire"] = 8,
    ["viewmodel_ksg_grip_ads_rechamber"] = 26,
    ["viewmodel_ksg_grip_fire"] = 10,
    ["viewmodel_ksg_grip_idle"] = 1,
    ["viewmodel_ksg_grip_pullout"] = 30,
    ["viewmodel_ksg_grip_pulloutquick"] = 18,
    ["viewmodel_ksg_grip_putaway"] = 26,
    ["viewmodel_ksg_grip_putaway_quick"] = 8,
    ["viewmodel_ksg_grip_rechamber"] = 19,
    ["viewmodel_ksg_grip_reloadin"] = 44,
    ["viewmodel_ksg_grip_reloadloop"] = 24,
    ["viewmodel_ksg_grip_reloadout"] = 26,
    ["viewmodel_ksg_grip_sprint_in"] = 6,
    ["viewmodel_ksg_grip_sprint_loop"] = 16,
    ["viewmodel_ksg_grip_sprint_out"] = 9,
    ["viewmodel_ksg_idle"] = 1,
    ["viewmodel_ksg_pullout"] = 28,
    ["viewmodel_ksg_pulloutquick"] = 18,
    ["viewmodel_ksg_putaway"] = 26,
    ["viewmodel_ksg_putaway_quick"] = 8,
    ["viewmodel_ksg_rechamber"] = 18,
    ["viewmodel_ksg_reddot_ads_fire"] = 10,
    ["viewmodel_ksg_reddot_ads_rechamber"] = 24,
    ["viewmodel_ksg_reloadin"] = 44,
    ["viewmodel_ksg_reloadloop"] = 24,
    ["viewmodel_ksg_reloadout"] = 26,
    ["viewmodel_ksg_sprintin"] = 6,
    ["viewmodel_ksg_sprintloop"] = 16,
    ["viewmodel_ksg_sprintout"] = 9
}

local TIMERS = {
    pullout = 0.960, first_raise = 0.960, pullout_quick = 0.630, pullout_empty = 0.750,
    putaway = 0.830, putaway_quick = 0.250, putaway_empty = 0.430,
    rel_start = 1.500, rel_start_add = 0.833, rel_loop = 0.660, rel_loop_add = 0.360, rel_end = 0.900,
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
    Idle = {Sequences = {"viewmodel_ksg_idle"}, Fps = 30},
    Inspect = {Sequences = {"viewmodel_ksg_idle"}, Fps = 30, Length = 1},
    Draw = clip("viewmodel_ksg_pullout", TIMERS.pullout, RAISE),
    Equip = clip("viewmodel_ksg_pullout", TIMERS.first_raise, RAISE),
    Draw_Quick = clip("viewmodel_ksg_pulloutquick", TIMERS.pullout_quick, RAISE),
    Draw_Empty = clip("viewmodel_ksg_pullout", TIMERS.pullout_empty, RAISE),
    Holster = clip("viewmodel_ksg_putaway", TIMERS.putaway),
    Holster_Quick = clip("viewmodel_ksg_putaway_quick", TIMERS.putaway_quick),
    Holster_Empty = clip("viewmodel_ksg_putaway", TIMERS.putaway_empty),
    Holster_Quick_Empty = clip("viewmodel_ksg_putaway_quick", TIMERS.putaway_quick),
    Fire = clip("viewmodel_ksg_fire", nil, {{0, muzzleFlash}}),
    Fire_Ads = clip("viewmodel_ksg_ads_fire", nil, {{0, muzzleFlash}}),
    Rechamber = rechamber("viewmodel_ksg_rechamber", 0.630, {{0, snd("mwc_iw5.nt.weap_ksg_chamber_open_plr")}, {9, snd("mwc_iw5.nt.weap_ksg_chamber_close_plr")}, {0, eject}}),
    Rechamber_Ads = rechamber("viewmodel_ksg_ads_rechamber", 0.467, {{0, snd("mwc_iw5.nt.weap_ksg_chamber_open_plr")}, {8, snd("mwc_iw5.nt.weap_ksg_chamber_close_plr")}, {0, eject}}),
    Reload_Start = segment("viewmodel_ksg_reloadin", TIMERS.rel_start, TIMERS.rel_start_add, {{0, snd("mwc_iw5.nt.weap_ksg_lift_plr")}, {27, snd("mwc_iw5.nt.weap_ksg_loop_insert_plr")}, {44, snd("mwc_iw5.nt.weap_ksg_loop_lift_plr")}}),
    Reload_Loop = segment("viewmodel_ksg_reloadloop", TIMERS.rel_loop, TIMERS.rel_loop_add, {{0, snd("mwc_iw5.nt.weap_ksg_loop_lift_plr")}, {10, snd("mwc_iw5.nt.weap_ksg_loop_insert_plr")}}),
    Reload_End = segment("viewmodel_ksg_reloadout", TIMERS.rel_end, nil, {{10, snd("mwc_iw5.nt.weap_ksg_chamber_open_plr")}, {17, snd("mwc_iw5.nt.weap_ksg_chamber_close_plr")}}),
    Sprint_In = clip("viewmodel_ksg_sprintin", TIMERS.sprint_in),
    Sprint_Loop = clip("viewmodel_ksg_sprintloop", TIMERS.sprint_loop),
    Sprint_Out = clip("viewmodel_ksg_sprintout", TIMERS.sprint_out),
    Hybrid_Scope_Up = {Sequences = {"viewmodel_ksg_hybrid_scope_up"}, Fps = 30, Length = 1.4667, Events = {{Time = 0 / 30, Callback = snd("mwc_iw5.nt.weap_hybrid_flip_scope_lift_plr")}, {Time = 20 / 30, Callback = snd("mwc_iw5.nt.weap_hybrid_flip_scope_on_plr")}}},
    Hybrid_Scope_Down = {Sequences = {"viewmodel_ksg_hybrid_scope_down"}, Fps = 30, Length = 1.1, Events = {{Time = 0 / 30, Callback = snd("mwc_iw5.nt.weap_hybrid_flip_scope_lift_plr")}, {Time = 11 / 30, Callback = snd("mwc_iw5.nt.weap_hybrid_flip_scope_off_plr")}}},
    Hamr_Switch_On = {Sequences = {"viewmodel_ksg_hamr_reflex_switch_on"}, Fps = 30, Length = 1.3, Events = {{Time = 0 / 30, Callback = snd("mwc_iw5.nt.weap_hybrid_scope_lift_plr")}, {Time = 12 / 30, Callback = snd("mwc_iw5.nt.weap_hybrid_scope_on_plr")}}},
    Hamr_Switch_Off = {Sequences = {"viewmodel_ksg_hamr_reflex_switch_off"}, Fps = 30, Length = 1.3, Events = {{Time = 0 / 30, Callback = snd("mwc_iw5.nt.weap_hybrid_scope_lift_plr")}, {Time = 12 / 30, Callback = snd("mwc_iw5.nt.weap_hybrid_scope_off_plr")}}},
})

SWEP.IW4SegmentedReload = {
    Start = {Time = 1.500, Add = 0.833},
    Loop = {Time = 0.660, Add = 0.360},
    End = {Time = 0.900}
}

SWEP.GhostsAnimationSets = {}
SWEP.GhostsAnimationSets.grip = finish({
    Idle = {Sequences = {"viewmodel_ksg_grip_idle"}, Fps = 30},
    Inspect = {Sequences = {"viewmodel_ksg_grip_idle"}, Fps = 30, Length = 1},
    Draw = clip("viewmodel_ksg_grip_pullout", TIMERS.pullout, RAISE),
    Equip = clip("viewmodel_ksg_grip_pullout", TIMERS.first_raise, RAISE),
    Draw_Quick = clip("viewmodel_ksg_grip_pulloutquick", TIMERS.pullout_quick, RAISE),
    Draw_Empty = clip("viewmodel_ksg_grip_pullout", TIMERS.pullout_empty, RAISE),
    Holster = clip("viewmodel_ksg_grip_putaway", TIMERS.putaway),
    Holster_Quick = clip("viewmodel_ksg_grip_putaway_quick", TIMERS.putaway_quick),
    Holster_Empty = clip("viewmodel_ksg_grip_putaway", TIMERS.putaway_empty),
    Holster_Quick_Empty = clip("viewmodel_ksg_grip_putaway_quick", TIMERS.putaway_quick),
    Fire = clip("viewmodel_ksg_grip_fire", nil, {{0, muzzleFlash}}),
    Fire_Ads = clip("viewmodel_ksg_grip_ads_fire", nil, {{0, muzzleFlash}}),
    Rechamber = rechamber("viewmodel_ksg_grip_rechamber", 0.630, {{0, snd("mwc_iw5.nt.weap_ksg_chamber_open_plr")}, {10, snd("mwc_iw5.nt.weap_ksg_chamber_close_plr")}, {0, eject}}),
    Rechamber_Ads = rechamber("viewmodel_ksg_grip_ads_rechamber", 0.467, {{4, snd("mwc_iw5.nt.weap_ksg_chamber_open_plr")}, {10, snd("mwc_iw5.nt.weap_ksg_chamber_close_plr")}, {4, eject}}),
    Reload_Start = segment("viewmodel_ksg_grip_reloadin", TIMERS.rel_start, TIMERS.rel_start_add, {{0, snd("mwc_iw5.nt.weap_ksg_lift_plr")}, {25, snd("mwc_iw5.nt.weap_ksg_loop_insert_plr")}, {44, snd("mwc_iw5.nt.weap_ksg_loop_lift_plr")}}),
    Reload_Loop = segment("viewmodel_ksg_grip_reloadloop", TIMERS.rel_loop, TIMERS.rel_loop_add, {{0, snd("mwc_iw5.nt.weap_ksg_loop_lift_plr")}, {10, snd("mwc_iw5.nt.weap_ksg_loop_insert_plr")}}),
    Reload_End = segment("viewmodel_ksg_grip_reloadout", TIMERS.rel_end, nil, {{10, snd("mwc_iw5.nt.weap_ksg_chamber_open_plr")}, {18, snd("mwc_iw5.nt.weap_ksg_chamber_close_plr")}}),
    Sprint_In = clip("viewmodel_ksg_grip_sprint_in", TIMERS.sprint_in),
    Sprint_Loop = clip("viewmodel_ksg_grip_sprint_loop", TIMERS.sprint_loop),
    Sprint_Out = clip("viewmodel_ksg_grip_sprint_out", TIMERS.sprint_out),
    Hybrid_Scope_Up = {Sequences = {"viewmodel_ksg_grip_hybrid_scope_up"}, Fps = 30, Length = 1.4667, Events = {{Time = 0 / 30, Callback = snd("mwc_iw5.nt.weap_hybrid_flip_scope_lift_plr")}, {Time = 20 / 30, Callback = snd("mwc_iw5.nt.weap_hybrid_flip_scope_on_plr")}}},
    Hybrid_Scope_Down = {Sequences = {"viewmodel_ksg_grip_hybrid_scope_down"}, Fps = 30, Length = 1.1, Events = {{Time = 0 / 30, Callback = snd("mwc_iw5.nt.weap_hybrid_flip_scope_lift_plr")}, {Time = 11 / 30, Callback = snd("mwc_iw5.nt.weap_hybrid_flip_scope_off_plr")}}},
    Hamr_Switch_On = {Sequences = {"viewmodel_ksg_grip_hamr_reflex_switch_on"}, Fps = 30, Length = 1.3, Events = {{Time = 0 / 30, Callback = snd("mwc_iw5.nt.weap_hybrid_scope_lift_plr")}, {Time = 12 / 30, Callback = snd("mwc_iw5.nt.weap_hybrid_scope_on_plr")}}},
    Hamr_Switch_Off = {Sequences = {"viewmodel_ksg_grip_hamr_reflex_switch_off"}, Fps = 30, Length = 1.3, Events = {{Time = 0 / 30, Callback = snd("mwc_iw5.nt.weap_hybrid_scope_lift_plr")}, {Time = 12 / 30, Callback = snd("mwc_iw5.nt.weap_hybrid_scope_off_plr")}}},
})
