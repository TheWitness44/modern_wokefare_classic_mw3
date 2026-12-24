AddCSLuaFile()

-- MW3's USAS-12 (iw5_usas12_mp) animations & authentic IW5 timers.
local FRAMES = {
    ["viewmodel_usas12_ads_fire"] = 12,
    ["viewmodel_usas12_ads_fire_eotech"] = 12,
    ["viewmodel_usas12_ads_fire_grip"] = 12,
    ["viewmodel_usas12_fire"] = 19,
    ["viewmodel_usas12_fire_grip"] = 19,
    ["viewmodel_usas12_idle"] = 1,
    ["viewmodel_usas12_idle_grip"] = 1,
    ["viewmodel_usas12_pullout"] = 34,
    ["viewmodel_usas12_pullout_first"] = 64,
    ["viewmodel_usas12_pullout_first_grip"] = 64,
    ["viewmodel_usas12_pullout_grip"] = 34,
    ["viewmodel_usas12_pullout_quick"] = 28,
    ["viewmodel_usas12_pullout_quick_grip"] = 28,
    ["viewmodel_usas12_putaway"] = 27,
    ["viewmodel_usas12_putaway_grip"] = 27,
    ["viewmodel_usas12_putaway_quick"] = 13,
    ["viewmodel_usas12_putaway_quick_grip"] = 13,
    ["viewmodel_usas12_reload"] = 96,
    ["viewmodel_usas12_reload_empty"] = 118,
    ["viewmodel_usas12_reload_empty_grip"] = 119,
    ["viewmodel_usas12_reload_grip"] = 96,
    ["viewmodel_usas12_sprint_in"] = 6,
    ["viewmodel_usas12_sprint_in_grip"] = 6,
    ["viewmodel_usas12_sprint_loop"] = 18,
    ["viewmodel_usas12_sprint_loop_grip"] = 18,
    ["viewmodel_usas12_sprint_out"] = 8,
    ["viewmodel_usas12_sprint_out_grip"] = 8
}

local TIMERS = {
    pullout = 1.160, first_raise = 2.133, pullout_quick = 0.933, pullout_empty = 1.075,
    putaway = 0.930, putaway_quick = 0.466, putaway_empty = 0.830,
    reload = 3.200, reload_empty = 3.930, add = 2.366, add_empty = 2.864,
    sprint_in = 0.233, sprint_loop = 0.580, sprint_out = 0.300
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
    Idle = {Sequences = {"viewmodel_usas12_idle"}, Fps = 30},
    Inspect = {Sequences = {"viewmodel_usas12_idle"}, Fps = 30, Length = 1},
    Draw = clip("viewmodel_usas12_pullout", TIMERS.pullout, RAISE),
    Equip = clip("viewmodel_usas12_pullout_first", TIMERS.first_raise, {{0, snd("mwc_iw5.nt.weap_usas12_lift_plr")}, {36, snd("mwc_iw5.nt.weap_usas12_chamber_plr")}}),
    Draw_Quick = clip("viewmodel_usas12_pullout_quick", TIMERS.pullout_quick, RAISE),
    Draw_Empty = clip("viewmodel_usas12_pullout", TIMERS.pullout_empty, RAISE),
    Holster = clip("viewmodel_usas12_putaway", TIMERS.putaway),
    Holster_Quick = clip("viewmodel_usas12_putaway_quick", TIMERS.putaway_quick),
    Holster_Empty = clip("viewmodel_usas12_putaway", TIMERS.putaway_empty),
    Holster_Quick_Empty = clip("viewmodel_usas12_putaway_quick", TIMERS.putaway_quick),
    Fire = clip("viewmodel_usas12_fire", nil, {{0, muzzleFlash}, {0, eject}}),
    Fire_Ads = clip("viewmodel_usas12_ads_fire", nil, {{0, muzzleFlash}, {0, eject}}),
    Reload = reload("viewmodel_usas12_reload", TIMERS.reload, TIMERS.add, {{0, snd("mwc_iw5.nt.weap_usas12_lift_plr")}, {21, snd("mwc_iw5.nt.weap_usas12_clipout_plr")}, {66, snd("mwc_iw5.nt.weap_usas12_clipin_plr")}}),
    Reload_Empty = reload("viewmodel_usas12_reload_empty", TIMERS.reload_empty, TIMERS.add_empty, {{0, snd("mwc_iw5.nt.weap_usas12_lift_plr")}, {21, snd("mwc_iw5.nt.weap_usas12_clipout_plr")}, {66, snd("mwc_iw5.nt.weap_usas12_clipin_plr")}, {80, snd("mwc_iw5.nt.weap_usas12_chamber_plr")}}),
    Sprint_In = clip("viewmodel_usas12_sprint_in", TIMERS.sprint_in),
    Sprint_Loop = clip("viewmodel_usas12_sprint_loop", TIMERS.sprint_loop),
    Sprint_Out = clip("viewmodel_usas12_sprint_out", TIMERS.sprint_out),
    Hamr_Switch_On = {Sequences = {"viewmodel_usas12_hamr_reflex_switch_on"}, Fps = 30, Length = 1.3, Events = {{Time = 0 / 30, Callback = snd("mwc_iw5.nt.weap_hybrid_scope_lift_plr")}, {Time = 12 / 30, Callback = snd("mwc_iw5.nt.weap_hybrid_scope_on_plr")}}},
    Hamr_Switch_Off = {Sequences = {"viewmodel_usas12_hamr_reflex_switch_off"}, Fps = 30, Length = 1.3, Events = {{Time = 0 / 30, Callback = snd("mwc_iw5.nt.weap_hybrid_scope_lift_plr")}, {Time = 12 / 30, Callback = snd("mwc_iw5.nt.weap_hybrid_scope_off_plr")}}},
})

SWEP.GhostsAnimationSets = {}
SWEP.GhostsAnimationSets.grip = finish({
    Idle = {Sequences = {"viewmodel_usas12_idle_grip"}, Fps = 30},
    Inspect = {Sequences = {"viewmodel_usas12_idle_grip"}, Fps = 30, Length = 1},
    Draw = clip("viewmodel_usas12_pullout_grip", TIMERS.pullout, RAISE),
    Equip = clip("viewmodel_usas12_pullout_first_grip", TIMERS.first_raise, {{0, snd("mwc_iw5.nt.weap_usas12_lift_plr")}, {36, snd("mwc_iw5.nt.weap_usas12_chamber_plr")}}),
    Draw_Quick = clip("viewmodel_usas12_pullout_quick_grip", TIMERS.pullout_quick, RAISE),
    Draw_Empty = clip("viewmodel_usas12_pullout_grip", TIMERS.pullout_empty, RAISE),
    Holster = clip("viewmodel_usas12_putaway_grip", TIMERS.putaway),
    Holster_Quick = clip("viewmodel_usas12_putaway_quick_grip", TIMERS.putaway_quick),
    Holster_Empty = clip("viewmodel_usas12_putaway_grip", TIMERS.putaway_empty),
    Holster_Quick_Empty = clip("viewmodel_usas12_putaway_quick_grip", TIMERS.putaway_quick),
    Fire = clip("viewmodel_usas12_fire_grip", nil, {{0, muzzleFlash}, {0, eject}}),
    Fire_Ads = clip("viewmodel_usas12_ads_fire_grip", nil, {{0, muzzleFlash}, {0, eject}}),
    Reload = reload("viewmodel_usas12_reload_grip", TIMERS.reload, TIMERS.add, {{0, snd("mwc_iw5.nt.weap_usas12_lift_plr")}, {21, snd("mwc_iw5.nt.weap_usas12_clipout_plr")}, {66, snd("mwc_iw5.nt.weap_usas12_clipin_plr")}}),
    Reload_Empty = reload("viewmodel_usas12_reload_empty_grip", TIMERS.reload_empty, TIMERS.add_empty, {{0, snd("mwc_iw5.nt.weap_usas12_lift_plr")}, {22, snd("mwc_iw5.nt.weap_usas12_clipout_plr")}, {67, snd("mwc_iw5.nt.weap_usas12_clipin_plr")}, {84, snd("mwc_iw5.nt.weap_usas12_chamber_plr")}}),
    Sprint_In = clip("viewmodel_usas12_sprint_in_grip", TIMERS.sprint_in),
    Sprint_Loop = clip("viewmodel_usas12_sprint_loop_grip", TIMERS.sprint_loop),
    Sprint_Out = clip("viewmodel_usas12_sprint_out_grip", TIMERS.sprint_out),
    Hamr_Switch_On = {Sequences = {"viewmodel_usas12_grip_hamr_reflex_switch_on"}, Fps = 30, Length = 1.3, Events = {{Time = 0 / 30, Callback = snd("mwc_iw5.nt.weap_hybrid_scope_lift_plr")}, {Time = 12 / 30, Callback = snd("mwc_iw5.nt.weap_hybrid_scope_on_plr")}}},
    Hamr_Switch_Off = {Sequences = {"viewmodel_usas12_grip_hamr_reflex_switch_off"}, Fps = 30, Length = 1.3, Events = {{Time = 0 / 30, Callback = snd("mwc_iw5.nt.weap_hybrid_scope_lift_plr")}, {Time = 12 / 30, Callback = snd("mwc_iw5.nt.weap_hybrid_scope_off_plr")}}},
})
