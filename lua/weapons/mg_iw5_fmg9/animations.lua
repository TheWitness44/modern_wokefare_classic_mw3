AddCSLuaFile()

-- MW3's FMG9 (iw5_fmg9_mp) animations (regular + native MW3 Akimbo).
local FRAMES = {
    ["viewmodel_fmg_hybrid_scope_up"] = 44,
    ["viewmodel_fmg_hybrid_scope_down"] = 33,
    ["viewmodel_fmg_hamr_reflex_switch_on"] = 39,
    ["viewmodel_fmg_hamr_reflex_switch_off"] = 39,
    ["viewmodel_fmg_fire"] = 5,
    ["viewmodel_fmg_fire_ads"] = 5,
    ["viewmodel_fmg_fire_akimbo_l"] = 10,
    ["viewmodel_fmg_fire_akimbo_r"] = 10,
    ["viewmodel_fmg_idle"] = 1,
    ["viewmodel_fmg_idle_akimbo_l"] = 1,
    ["viewmodel_fmg_idle_akimbo_r"] = 1,
    ["viewmodel_fmg_pullout_akimbo_l"] = 50,
    ["viewmodel_fmg_pullout_akimbo_r"] = 50,
    ["viewmodel_fmg_pullout_alt"] = 38,
    ["viewmodel_fmg_pullout_fast"] = 20,
    ["viewmodel_fmg_pullout_fast_akimbo_l"] = 20,
    ["viewmodel_fmg_pullout_fast_akimbo_r"] = 20,
    ["viewmodel_fmg_pullout_scope"] = 38,
    ["viewmodel_fmg_putaway"] = 20,
    ["viewmodel_fmg_putaway_fast_akimbo_l"] = 15,
    ["viewmodel_fmg_putaway_fast_akimbo_r"] = 15,
    ["viewmodel_fmg_reload"] = 82,
    ["viewmodel_fmg_reload_akimbo_l"] = 57,
    ["viewmodel_fmg_reload_akimbo_r"] = 57,
    ["viewmodel_fmg_reload_empty"] = 99,
    ["viewmodel_fmg_reload_empty_akimbo_l"] = 68,
    ["viewmodel_fmg_reload_empty_akimbo_r"] = 68,
    ["viewmodel_fmg_sprint_in"] = 5,
    ["viewmodel_fmg_sprint_in_akimbo_l"] = 5,
    ["viewmodel_fmg_sprint_in_akimbo_r"] = 5,
    ["viewmodel_fmg_sprint_loop"] = 19,
    ["viewmodel_fmg_sprint_loop_akimbo_l"] = 19,
    ["viewmodel_fmg_sprint_loop_akimbo_r"] = 19,
    ["viewmodel_fmg_sprint_out"] = 6,
    ["viewmodel_fmg_sprint_out_akimbo_l"] = 7,
    ["viewmodel_fmg_sprint_out_akimbo_r"] = 7
}

local TIMERS = {
    pullout = 0.660, first_raise = 1.267, pullout_quick = 0.350,
    putaway = 0.660, putaway_quick = 0.250,
    reload = 2.730, reload_empty = 3.300, add = 1.830, add_empty = 1.830,
    sprint_in = 0.200, sprint_loop = 0.550, sprint_out = 0.260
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

local function muzzleFlash(self) self:DoParticle("MuzzleFlash", "muzzle") end
local function muzzleFlashLeft(self) self:DoParticle("MuzzleFlash", "muzzle_le") end
local function eject(self) self:DoEjection("eject") end
local function ejectLeft(self) self:DoEjection("eject_le") end
local function hold(length) return {Base = "Idle", Fps = 30, Length = length} end
local RAISE = {{0, snd("mwc_iw5.raise")}}

local function finish(set)
    if set.Sprint_Loop then set.Sprint_Loop.NextSequence = "Sprint_Loop" end
    for _, name in ipairs({"Draw", "Equip", "Draw_Quick", "Fire", "Fire_Ads", "Reload", "Reload_Empty", "Sprint_Out"}) do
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
    Idle = {Sequences = {"viewmodel_fmg_idle"}, Fps = 30},
    Inspect = {Sequences = {"viewmodel_fmg_idle"}, Fps = 30, Length = 1},
    Draw = clip("viewmodel_fmg_pullout_fast", TIMERS.pullout, RAISE),
    Equip = clip("viewmodel_fmg_pullout_alt", TIMERS.first_raise, {{0, snd("mwc_iw5.nt.weap_fmg9_lift_firstpull_plr")}, {9, snd("mwc_iw5.nt.weap_fmg9_flip_firstpull_plr")}}),
    Draw_Quick = clip("viewmodel_fmg_pullout_fast", TIMERS.pullout_quick, RAISE),
    Holster = clip("viewmodel_fmg_putaway", TIMERS.putaway),
    Holster_Quick = clip("viewmodel_fmg_putaway", TIMERS.putaway_quick),
    Fire = clip("viewmodel_fmg_fire", nil, {{0, muzzleFlash}, {0, eject}}),
    Fire_Ads = clip("viewmodel_fmg_fire_ads", nil, {{0, muzzleFlash}, {0, eject}}),
    Reload = reload("viewmodel_fmg_reload", TIMERS.reload, TIMERS.add, {{0, snd("mwc_iw5.nt.weap_fmg9_lift_plr")}, {15, snd("mwc_iw5.nt.weap_fmg9_clipout_plr")}, {58, snd("mwc_iw5.nt.weap_fmg9_clipin_plr")}}),
    Reload_Empty = reload("viewmodel_fmg_reload_empty", TIMERS.reload_empty, TIMERS.add_empty, {{0, snd("mwc_iw5.nt.weap_fmg9_lift_plr")}, {16, snd("mwc_iw5.nt.weap_fmg9_clipout_plr")}, {58, snd("mwc_iw5.nt.weap_fmg9_clipin_plr")}, {77, snd("mwc_iw5.nt.weap_fmg9_chamber_close_plr")}}),
    Sprint_In = clip("viewmodel_fmg_sprint_in", TIMERS.sprint_in),
    Sprint_Loop = clip("viewmodel_fmg_sprint_loop", TIMERS.sprint_loop),
    Sprint_Out = clip("viewmodel_fmg_sprint_out", TIMERS.sprint_out),
    Hybrid_Scope_Up = clip("viewmodel_fmg_hybrid_scope_up", 1.4667, {{0, snd("mwc_iw5.nt.weap_hybrid_flip_scope_lift_plr")}, {20, snd("mwc_iw5.nt.weap_hybrid_flip_scope_on_plr")}}),
    Hybrid_Scope_Down = clip("viewmodel_fmg_hybrid_scope_down", 1.1, {{0, snd("mwc_iw5.nt.weap_hybrid_flip_scope_lift_plr")}, {11, snd("mwc_iw5.nt.weap_hybrid_flip_scope_off_plr")}}),
    Hamr_Switch_On = clip("viewmodel_fmg_hamr_reflex_switch_on", 1.3, {{0, snd("mwc_iw5.nt.weap_hybrid_scope_lift_plr")}, {12, snd("mwc_iw5.nt.weap_hybrid_scope_on_plr")}}),
    Hamr_Switch_Off = clip("viewmodel_fmg_hamr_reflex_switch_off", 1.3, {{0, snd("mwc_iw5.nt.weap_hybrid_scope_lift_plr")}, {12, snd("mwc_iw5.nt.weap_hybrid_scope_off_plr")}})
})

-- Native MW3 Akimbo (right-hand main layer + left-hand gesture layer via mwc_iw4/akimbo.lua)
SWEP.GhostsAnimationSets = {}
SWEP.GhostsAnimationSets.iw4_akimbo = finish({
    Idle = {Sequences = {"viewmodel_fmg_idle_akimbo_r"}, Fps = 30},
    Inspect = {Sequences = {"viewmodel_fmg_idle_akimbo_r"}, Fps = 30, Length = 1},
    Draw = clip("viewmodel_fmg_pullout_fast_akimbo_r", TIMERS.pullout, RAISE),
    Equip = clip("viewmodel_fmg_pullout_akimbo_r", nil, {{0, snd("mwc_iw5.nt.weap_fmg9_akimbo_lift_plr")}, {7, snd("mwc_iw5.nt.weap_fmg9_akimbo_unfold_plr")}, {18, snd("mwc_iw5.nt.weap_fmg9_akimbo_flipup_plr")}, {32, snd("mwc_iw5.nt.weap_fmg9_akimbo_catch_plr")}}),
    Draw_Quick = clip("viewmodel_fmg_pullout_fast_akimbo_r", TIMERS.pullout_quick, RAISE),
    Holster = clip("viewmodel_fmg_putaway_fast_akimbo_r", TIMERS.putaway),
    Holster_Quick = clip("viewmodel_fmg_putaway_fast_akimbo_r", TIMERS.putaway_quick),
    Fire = clip("viewmodel_fmg_fire_akimbo_r", nil, {{0, muzzleFlash}, {0, eject}}),
    Fire_Ads = clip("viewmodel_fmg_fire_akimbo_r", nil, {{0, muzzleFlash}, {0, eject}}),
    Reload = reload("viewmodel_fmg_reload_akimbo_r", 1.900, 1.368, {{13, snd("mwc_iw5.nt.weap_fmg9_clipout_plr")}, {32, snd("mwc_iw5.nt.weap_fmg9_clipin_plr")}}),
    Reload_Empty = reload("viewmodel_fmg_reload_empty_akimbo_r", 2.267, 1.368, {{0, snd("mwc_iw5.nt.weap_fmg9_akimbo_lift_plr")}, {14, snd("mwc_iw5.nt.weap_fmg9_clipout_plr")}, {36, snd("mwc_iw5.nt.weap_fmg9_clipin_plr")}, {53, snd("mwc_iw5.nt.weap_fmg9_chamber_close_plr")}}),
    Sprint_In = clip("viewmodel_fmg_sprint_in_akimbo_r", TIMERS.sprint_in),
    Sprint_Loop = clip("viewmodel_fmg_sprint_loop_akimbo_r", TIMERS.sprint_loop),
    Sprint_Out = clip("viewmodel_fmg_sprint_out_akimbo_r", TIMERS.sprint_out)
})

SWEP.AkimboLeft = {
    Fire = "viewmodel_fmg_fire_akimbo_l",
    Idle = "viewmodel_fmg_idle_akimbo_l",
    Reloads = {
        {Clip = "viewmodel_fmg_reload_akimbo_l", Frames = 57, Add = 1.368, Time = 1.900, Anim = "Reload", Marks = {{17, "mwc_iw5.nt.weap_fmg9_clipout_plr"}, {36, "mwc_iw5.nt.weap_fmg9_clipin_plr"}}},
        {Clip = "viewmodel_fmg_reload_empty_akimbo_l", Frames = 68, Add = 1.368, Time = 2.267, Anim = "Reload_Empty", Marks = {{0, "mwc_iw5.nt.weap_fmg9_akimbo_lift_plr"}, {17, "mwc_iw5.nt.weap_fmg9_clipout_plr"}, {39, "mwc_iw5.nt.weap_fmg9_clipin_plr"}, {56, "mwc_iw5.nt.weap_fmg9_chamber_close_plr"}}}
    },
    Shared = {
        ["viewmodel_fmg_pullout_fast_akimbo_r"] = "viewmodel_fmg_pullout_fast_akimbo_l",
        ["viewmodel_fmg_pullout_akimbo_r"] = "viewmodel_fmg_pullout_akimbo_l",
        ["viewmodel_fmg_putaway_fast_akimbo_r"] = "viewmodel_fmg_putaway_fast_akimbo_l",
        ["viewmodel_fmg_sprint_in_akimbo_r"] = "viewmodel_fmg_sprint_in_akimbo_l",
        ["viewmodel_fmg_sprint_loop_akimbo_r"] = "viewmodel_fmg_sprint_loop_akimbo_l",
        ["viewmodel_fmg_sprint_out_akimbo_r"] = "viewmodel_fmg_sprint_out_akimbo_l"
    }
}
