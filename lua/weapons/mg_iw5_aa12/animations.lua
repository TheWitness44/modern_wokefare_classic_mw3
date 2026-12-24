AddCSLuaFile()

-- MW3's AA-12 (MW3) (iw5_aa12_mp) animations & authentic IW5 timers.
local FRAMES = {
    ["viewmodel_aa12_fire"] = 14,
    ["viewmodel_aa12_fire_ads"] = 14,
    ["viewmodel_aa12_grip_fire"] = 14,
    ["viewmodel_aa12_grip_fire_ads"] = 14,
    ["viewmodel_aa12_grip_idle"] = 100,
    ["viewmodel_aa12_grip_pullout"] = 24,
    ["viewmodel_aa12_grip_putaway"] = 26,
    ["viewmodel_aa12_grip_putaway_quick"] = 7,
    ["viewmodel_aa12_grip_reload"] = 66,
    ["viewmodel_aa12_grip_reload_empty"] = 86,
    ["viewmodel_aa12_grip_sprint_in"] = 6,
    ["viewmodel_aa12_grip_sprint_loop"] = 16,
    ["viewmodel_aa12_grip_sprint_out"] = 9,
    ["viewmodel_aa12_idle"] = 1,
    ["viewmodel_aa12_pullout"] = 24,
    ["viewmodel_aa12_pullout_quick"] = 24,
    ["viewmodel_aa12_putaway"] = 26,
    ["viewmodel_aa12_putaway_quick"] = 6,
    ["viewmodel_aa12_reload"] = 66,
    ["viewmodel_aa12_reload_empty"] = 86,
    ["viewmodel_aa12_sprint_in"] = 6,
    ["viewmodel_aa12_sprint_loop"] = 16,
    ["viewmodel_aa12_sprint_out"] = 9
}

local TIMERS = {
    pullout = 1.000, first_raise = 1.000, pullout_quick = 0.750, pullout_empty = 0.650,
    putaway = 0.600, putaway_quick = 0.250, putaway_empty = 0.330,
    reload = 2.750, reload_empty = 3.583, add = 2.000, add_empty = 2.000,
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
    Idle = {Sequences = {"viewmodel_aa12_idle"}, Fps = 24},
    Inspect = {Sequences = {"viewmodel_aa12_idle"}, Fps = 24, Length = 1},
    Draw = clip("viewmodel_aa12_pullout", TIMERS.pullout, RAISE),
    Equip = clip("viewmodel_aa12_pullout", TIMERS.first_raise, RAISE),
    Draw_Quick = clip("viewmodel_aa12_pullout_quick", TIMERS.pullout_quick, RAISE),
    Draw_Empty = clip("viewmodel_aa12_pullout", TIMERS.pullout_empty, RAISE),
    Holster = clip("viewmodel_aa12_putaway", TIMERS.putaway),
    Holster_Quick = clip("viewmodel_aa12_putaway_quick", TIMERS.putaway_quick),
    Holster_Empty = clip("viewmodel_aa12_putaway", TIMERS.putaway_empty),
    Holster_Quick_Empty = clip("viewmodel_aa12_putaway_quick", TIMERS.putaway_quick),
    Fire = clip("viewmodel_aa12_fire", FRAMES["viewmodel_aa12_fire"] / 24, {{0, muzzleFlash}, {0, eject}}),
    Fire_Ads = clip("viewmodel_aa12_fire_ads", FRAMES["viewmodel_aa12_fire_ads"] / 24, {{0, muzzleFlash}, {0, eject}}),
    Reload = reload("viewmodel_aa12_reload", TIMERS.reload, TIMERS.add, {{0, snd("mwc_iw5.nt.weap_aa12_lift_plr")}, {15, snd("mwc_iw5.nt.weap_aa12_clipout_plr")}, {50, snd("mwc_iw5.nt.weap_aa12_clipin_plr")}}),
    Reload_Empty = reload("viewmodel_aa12_reload_empty", TIMERS.reload_empty, TIMERS.add_empty, {{0, snd("mwc_iw5.nt.weap_aa12_lift_plr")}, {14, snd("mwc_iw5.nt.weap_aa12_clipout_plr")}, {47, snd("mwc_iw5.nt.weap_aa12_clipin_plr")}, {64, snd("mwc_iw5.nt.weap_aa12_chamber_plr")}}),
    Sprint_In = clip("viewmodel_aa12_sprint_in", TIMERS.sprint_in),
    Sprint_Loop = clip("viewmodel_aa12_sprint_loop", TIMERS.sprint_loop),
    Sprint_Out = clip("viewmodel_aa12_sprint_out", TIMERS.sprint_out),
    Hybrid_Scope_Up = {Sequences = {"viewmodel_aa12_hybrid_scope_up"}, Fps = 30, Length = 1.4667, Events = {{Time = 0 / 30, Callback = snd("mwc_iw5.nt.weap_hybrid_flip_scope_lift_plr")}, {Time = 20 / 30, Callback = snd("mwc_iw5.nt.weap_hybrid_flip_scope_on_plr")}}},
    Hybrid_Scope_Down = {Sequences = {"viewmodel_aa12_hybrid_scope_down"}, Fps = 30, Length = 1.1, Events = {{Time = 0 / 30, Callback = snd("mwc_iw5.nt.weap_hybrid_flip_scope_lift_plr")}, {Time = 11 / 30, Callback = snd("mwc_iw5.nt.weap_hybrid_flip_scope_off_plr")}}},
    Hamr_Switch_On = {Sequences = {"viewmodel_aa12_hamr_reflex_switch_on"}, Fps = 30, Length = 1.3, Events = {{Time = 0 / 30, Callback = snd("mwc_iw5.nt.weap_hybrid_scope_lift_plr")}, {Time = 12 / 30, Callback = snd("mwc_iw5.nt.weap_hybrid_scope_on_plr")}}},
    Hamr_Switch_Off = {Sequences = {"viewmodel_aa12_hamr_reflex_switch_off"}, Fps = 30, Length = 1.3, Events = {{Time = 0 / 30, Callback = snd("mwc_iw5.nt.weap_hybrid_scope_lift_plr")}, {Time = 12 / 30, Callback = snd("mwc_iw5.nt.weap_hybrid_scope_off_plr")}}},
})

SWEP.GhostsAnimationSets = {}
SWEP.GhostsAnimationSets.grip = finish({
    Idle = {Sequences = {"viewmodel_aa12_grip_idle"}, Fps = 24},
    Inspect = {Sequences = {"viewmodel_aa12_grip_idle"}, Fps = 24, Length = 1},
    Draw = clip("viewmodel_aa12_grip_pullout", TIMERS.pullout, RAISE),
    Equip = clip("viewmodel_aa12_grip_pullout", TIMERS.first_raise, RAISE),
    Draw_Quick = clip("viewmodel_aa12_grip_pullout", TIMERS.pullout_quick, RAISE),
    Draw_Empty = clip("viewmodel_aa12_grip_pullout", TIMERS.pullout_empty, RAISE),
    Holster = clip("viewmodel_aa12_grip_putaway", TIMERS.putaway),
    Holster_Quick = clip("viewmodel_aa12_grip_putaway_quick", TIMERS.putaway_quick),
    Holster_Empty = clip("viewmodel_aa12_grip_putaway", TIMERS.putaway_empty),
    Holster_Quick_Empty = clip("viewmodel_aa12_grip_putaway_quick", TIMERS.putaway_quick),
    Fire = clip("viewmodel_aa12_grip_fire", FRAMES["viewmodel_aa12_grip_fire"] / 24, {{0, muzzleFlash}, {0, eject}}),
    Fire_Ads = clip("viewmodel_aa12_grip_fire_ads", FRAMES["viewmodel_aa12_grip_fire_ads"] / 24, {{0, muzzleFlash}, {0, eject}}),
    Reload = reload("viewmodel_aa12_grip_reload", TIMERS.reload, TIMERS.add, {{0, snd("mwc_iw5.nt.weap_aa12_lift_plr")}, {14, snd("mwc_iw5.nt.weap_aa12_clipout_plr")}, {43, snd("mwc_iw5.nt.weap_aa12_clipin_plr")}}),
    Reload_Empty = reload("viewmodel_aa12_grip_reload_empty", TIMERS.reload_empty, TIMERS.add_empty, {{0, snd("mwc_iw5.nt.weap_aa12_lift_plr")}, {14, snd("mwc_iw5.nt.weap_aa12_clipout_plr")}, {43, snd("mwc_iw5.nt.weap_aa12_clipin_plr")}, {62, snd("mwc_iw5.nt.weap_aa12_chamber_plr")}}),
    Sprint_In = clip("viewmodel_aa12_grip_sprint_in", TIMERS.sprint_in),
    Sprint_Loop = clip("viewmodel_aa12_grip_sprint_loop", TIMERS.sprint_loop),
    Sprint_Out = clip("viewmodel_aa12_grip_sprint_out", TIMERS.sprint_out),
    Hybrid_Scope_Up = {Sequences = {"viewmodel_aa12_grip_hybrid_scope_up"}, Fps = 30, Length = 1.4667, Events = {{Time = 0 / 30, Callback = snd("mwc_iw5.nt.weap_hybrid_flip_scope_lift_plr")}, {Time = 20 / 30, Callback = snd("mwc_iw5.nt.weap_hybrid_flip_scope_on_plr")}}},
    Hybrid_Scope_Down = {Sequences = {"viewmodel_aa12_grip_hybrid_scope_down"}, Fps = 30, Length = 1.1, Events = {{Time = 0 / 30, Callback = snd("mwc_iw5.nt.weap_hybrid_flip_scope_lift_plr")}, {Time = 11 / 30, Callback = snd("mwc_iw5.nt.weap_hybrid_flip_scope_off_plr")}}},
    Hamr_Switch_On = {Sequences = {"viewmodel_aa12_grip_hamr_reflex_switch_on"}, Fps = 30, Length = 1.3, Events = {{Time = 0 / 30, Callback = snd("mwc_iw5.nt.weap_hybrid_scope_lift_plr")}, {Time = 12 / 30, Callback = snd("mwc_iw5.nt.weap_hybrid_scope_on_plr")}}},
    Hamr_Switch_Off = {Sequences = {"viewmodel_aa12_grip_hamr_reflex_switch_off"}, Fps = 30, Length = 1.3, Events = {{Time = 0 / 30, Callback = snd("mwc_iw5.nt.weap_hybrid_scope_lift_plr")}, {Time = 12 / 30, Callback = snd("mwc_iw5.nt.weap_hybrid_scope_off_plr")}}},
})
