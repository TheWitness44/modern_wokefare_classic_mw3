AddCSLuaFile()

-- MW3's MSR (iw5_msr_mp) animations & authentic IW5 timers.
local FRAMES = {
    ["viewmodel_msr_fire"] = 7,
    ["viewmodel_msr_idle"] = 1,
    ["viewmodel_msr_pullout"] = 39,
    ["viewmodel_msr_pullout_quick"] = 20,
    ["viewmodel_msr_putaway"] = 27,
    ["viewmodel_msr_putaway_quick"] = 10,
    ["viewmodel_msr_rechamber"] = 28,
    ["viewmodel_msr_rechamber_ads"] = 28,
    ["viewmodel_msr_reload"] = 87,
    ["viewmodel_msr_reload_empty"] = 122,
    ["viewmodel_msr_sprint_in"] = 6,
    ["viewmodel_msr_sprint_loop"] = 16,
    ["viewmodel_msr_sprint_out"] = 9
}

local TIMERS = {
    pullout = 1.000, first_raise = 1.000, pullout_quick = 0.750,
    putaway = 0.800, putaway_quick = 0.250,
    reload = 2.268, reload_empty = 3.867, add = 2.800, add_empty = 2.800,
    sprint_in = 0.230, sprint_loop = 0.600, sprint_out = 0.300
}
local ADS_IN, ADS_OUT = 0.400, 0.600

local function secs(seq)
    return (FRAMES[seq] or 1) / 30
end

local function snd(name)
    return function(self) self:DoSound(Sound(name)) end
end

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

local function muzzleFlash(self)
    self:DoParticle("MuzzleFlash", "muzzle")
end

local function eject(self)
    self:DoEjection("eject")
end

local function hold(length)
    return {Base = "Idle", Fps = 30, Length = length}
end

local RAISE = {{0, snd("mwc_iw5.raise")}}

SWEP.Animations = {
    Idle = {Sequences = {"viewmodel_msr_idle"}, Fps = 30},
    Inspect = {Sequences = {"viewmodel_msr_idle"}, Fps = 30, Length = 1},
    Draw = clip("viewmodel_msr_pullout", TIMERS.pullout, RAISE),
    Equip = clip("viewmodel_msr_pullout", TIMERS.first_raise, RAISE),
    Draw_Quick = clip("viewmodel_msr_pullout_quick", TIMERS.pullout_quick, RAISE),
    Holster = clip("viewmodel_msr_putaway", TIMERS.putaway),
    Holster_Quick = clip("viewmodel_msr_putaway_quick", TIMERS.putaway_quick),
    Fire = clip("viewmodel_msr_fire", nil, {{0, muzzleFlash}}),
    Fire_Ads = clip("viewmodel_msr_fire", nil, {{0, muzzleFlash}}),
    Rechamber = clip("viewmodel_msr_rechamber", nil, {{3, snd("mwc_iw5.nt.weap_msr_chamber_open_plr")}, {16, snd("mwc_iw5.nt.weap_msr_chamber_close_plr")}, {3, eject}}),
    Rechamber_Ads = clip("viewmodel_msr_rechamber_ads", nil, {{3, snd("mwc_iw5.nt.weap_msr_chamber_open_plr")}, {17, snd("mwc_iw5.nt.weap_msr_chamber_close_plr")}, {3, eject}}),
    Reload = reload("viewmodel_msr_reload", TIMERS.reload, TIMERS.add, {{0, snd("mwc_iw5.nt.weap_msr_lift_plr")}, {29, snd("mwc_iw5.nt.weap_msr_clipout_plr")}, {60, snd("mwc_iw5.nt.weap_msr_clipin_plr")}}),
    Reload_Empty = reload("viewmodel_msr_reload_empty", TIMERS.reload_empty, TIMERS.add_empty, {{0, snd("mwc_iw5.nt.weap_msr_lift_plr")}, {11, snd("mwc_iw5.nt.weap_msr_chamber_open_plr")}, {52, snd("mwc_iw5.nt.weap_msr_clipout_plr")}, {86, snd("mwc_iw5.nt.weap_msr_clipin_plr")}, {106, snd("mwc_iw5.nt.weap_msr_chamber_close_plr")}}),
    Sprint_In = clip("viewmodel_msr_sprint_in", TIMERS.sprint_in),
    Sprint_Loop = clip("viewmodel_msr_sprint_loop", TIMERS.sprint_loop),
    Sprint_Out = clip("viewmodel_msr_sprint_out", TIMERS.sprint_out),
    Super_Sprint_In = {Base = "Sprint_In"},
    Super_Sprint_Loop = {Base = "Sprint_Loop"},
    Super_Sprint_Out = {Base = "Sprint_Out"},
    Ads_In = hold(ADS_IN),
    Ads_Out = hold(ADS_OUT),
    Jog_Out = hold(1),
    Jump = hold(1),
    Land = hold(1),
    Hybrid_Scope_Up = {Sequences = {"viewmodel_msr_hybrid_scope_up"}, Fps = 30, Length = 1.4667, Events = {{Time = 0 / 30, Callback = snd("mwc_iw5.nt.weap_hybrid_flip_scope_lift_plr")}, {Time = 20 / 30, Callback = snd("mwc_iw5.nt.weap_hybrid_flip_scope_on_plr")}}},
    Hybrid_Scope_Down = {Sequences = {"viewmodel_msr_hybrid_scope_down"}, Fps = 30, Length = 1.1, Events = {{Time = 0 / 30, Callback = snd("mwc_iw5.nt.weap_hybrid_flip_scope_lift_plr")}, {Time = 11 / 30, Callback = snd("mwc_iw5.nt.weap_hybrid_flip_scope_off_plr")}}},
    Hamr_Switch_On = {Sequences = {"viewmodel_msr_hamr_reflex_switch_on"}, Fps = 30, Length = 1.3, Events = {{Time = 0 / 30, Callback = snd("mwc_iw5.nt.weap_hybrid_scope_lift_plr")}, {Time = 12 / 30, Callback = snd("mwc_iw5.nt.weap_hybrid_scope_on_plr")}}},
    Hamr_Switch_Off = {Sequences = {"viewmodel_msr_hamr_reflex_switch_off"}, Fps = 30, Length = 1.3, Events = {{Time = 0 / 30, Callback = snd("mwc_iw5.nt.weap_hybrid_scope_lift_plr")}, {Time = 12 / 30, Callback = snd("mwc_iw5.nt.weap_hybrid_scope_off_plr")}}},
}
SWEP.Animations.Sprint_Loop.NextSequence = "Sprint_Loop"
for _, name in ipairs({"Draw", "Equip", "Draw_Quick", "Fire", "Fire_Ads", "Reload", "Reload_Empty", "Sprint_Out", "Rechamber", "Rechamber_Ads"}) do
    SWEP.Animations[name].NextSequence = "Idle"
end
