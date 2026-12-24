AddCSLuaFile()

-- MW3's MP9 (iw5_mp9_mp) animations (regular + native MW3 Akimbo).
local FRAMES = {
    ["viewmodel_tmp_hybrid_scope_up"] = 44,
    ["viewmodel_tmp_hybrid_scope_down"] = 33,
    ["viewmodel_tmp_hamr_reflex_switch_on"] = 39,
    ["viewmodel_tmp_hamr_reflex_switch_off"] = 39,
    ["viewmodel_tmp_akimbo_l_fire"] = 6,
    ["viewmodel_tmp_akimbo_l_idle"] = 1,
    ["viewmodel_tmp_akimbo_l_pullout"] = 25,
    ["viewmodel_tmp_akimbo_l_putaway"] = 13,
    ["viewmodel_tmp_akimbo_l_reload"] = 78,
    ["viewmodel_tmp_akimbo_l_reload_empty"] = 100,
    ["viewmodel_tmp_akimbo_l_sprint_in"] = 5,
    ["viewmodel_tmp_akimbo_l_sprint_loop"] = 19,
    ["viewmodel_tmp_akimbo_l_sprint_out"] = 7,
    ["viewmodel_tmp_akimbo_r_fire"] = 6,
    ["viewmodel_tmp_akimbo_r_idle"] = 1,
    ["viewmodel_tmp_akimbo_r_pullout"] = 25,
    ["viewmodel_tmp_akimbo_r_putaway"] = 13,
    ["viewmodel_tmp_akimbo_r_reload"] = 100,
    ["viewmodel_tmp_akimbo_r_reload_empty"] = 78,
    ["viewmodel_tmp_akimbo_r_sprint_in"] = 5,
    ["viewmodel_tmp_akimbo_r_sprint_loop"] = 19,
    ["viewmodel_tmp_akimbo_r_sprint_out"] = 7,
    ["viewmodel_tmp_fire"] = 6,
    ["viewmodel_tmp_fire_ads"] = 6,
    ["viewmodel_tmp_idle"] = 1,
    ["viewmodel_tmp_pullout"] = 25,
    ["viewmodel_tmp_putaway"] = 13,
    ["viewmodel_tmp_reload"] = 78,
    ["viewmodel_tmp_reload_empty"] = 100,
    ["viewmodel_tmp_sprint_in"] = 5,
    ["viewmodel_tmp_sprint_loop"] = 19,
    ["viewmodel_tmp_sprint_out"] = 6
}

local TIMERS = {
    pullout = 0.800, first_raise = 0.833, pullout_quick = 0.550,
    putaway = 0.420, putaway_quick = 0.350,
    reload = 2.100, reload_empty = 2.933, add = 1.330, add_empty = 1.330,
    sprint_in = 0.230, sprint_loop = 0.550, sprint_out = 0.300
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
    Idle = {Sequences = {"viewmodel_tmp_idle"}, Fps = 30},
    Inspect = {Sequences = {"viewmodel_tmp_idle"}, Fps = 30, Length = 1},
    Draw = clip("viewmodel_tmp_pullout", TIMERS.pullout, RAISE),
    Equip = clip("viewmodel_tmp_pullout", TIMERS.first_raise, RAISE),
    Draw_Quick = clip("viewmodel_tmp_pullout", TIMERS.pullout_quick, RAISE),
    Holster = clip("viewmodel_tmp_putaway", TIMERS.putaway),
    Holster_Quick = clip("viewmodel_tmp_putaway", TIMERS.putaway_quick),
    Fire = clip("viewmodel_tmp_fire", nil, {{0, muzzleFlash}, {0, eject}}),
    Fire_Ads = clip("viewmodel_tmp_fire_ads", nil, {{0, muzzleFlash}, {0, eject}}),
    Reload = reload("viewmodel_tmp_reload", TIMERS.reload, TIMERS.add, {{0, snd("mwc_iw5.nt.weap_mp9_lift_plr")}, {10, snd("mwc_iw5.nt.weap_mp9_clipout_plr")}, {32, snd("mwc_iw5.nt.weap_mp9_clipin_plr")}, {53, snd("mwc_iw5.nt.weap_mp9_hit_plr")}}),
    Reload_Empty = reload("viewmodel_tmp_reload_empty", TIMERS.reload_empty, TIMERS.add_empty, {{0, snd("mwc_iw5.nt.weap_miniuzi_lift_plr")}, {9, snd("mwc_iw5.nt.weap_mp9_clipout_plr")}, {32, snd("mwc_iw5.nt.weap_mp9_clipin_plr")}, {52, snd("mwc_iw5.nt.weap_mp9_hit_plr")}, {68, snd("mwc_iw5.nt.weap_mp9_chamber_plr")}, {100, snd("mwc_iw5.nt.weap_mp9_lift_plr")}}),
    Sprint_In = clip("viewmodel_tmp_sprint_in", TIMERS.sprint_in),
    Sprint_Loop = clip("viewmodel_tmp_sprint_loop", TIMERS.sprint_loop),
    Sprint_Out = clip("viewmodel_tmp_sprint_out", TIMERS.sprint_out),
    Hybrid_Scope_Up = clip("viewmodel_tmp_hybrid_scope_up", 1.4667, {{0, snd("mwc_iw5.nt.weap_hybrid_flip_scope_lift_plr")}, {20, snd("mwc_iw5.nt.weap_hybrid_flip_scope_on_plr")}}),
    Hybrid_Scope_Down = clip("viewmodel_tmp_hybrid_scope_down", 1.1, {{0, snd("mwc_iw5.nt.weap_hybrid_flip_scope_lift_plr")}, {11, snd("mwc_iw5.nt.weap_hybrid_flip_scope_off_plr")}}),
    Hamr_Switch_On = clip("viewmodel_tmp_hamr_reflex_switch_on", 1.3, {{0, snd("mwc_iw5.nt.weap_hybrid_scope_lift_plr")}, {12, snd("mwc_iw5.nt.weap_hybrid_scope_on_plr")}}),
    Hamr_Switch_Off = clip("viewmodel_tmp_hamr_reflex_switch_off", 1.3, {{0, snd("mwc_iw5.nt.weap_hybrid_scope_lift_plr")}, {12, snd("mwc_iw5.nt.weap_hybrid_scope_off_plr")}})
})

-- Native MW3 Akimbo (right-hand main layer + left-hand gesture layer via mwc_iw4/akimbo.lua)
SWEP.GhostsAnimationSets = {}
SWEP.GhostsAnimationSets.iw4_akimbo = finish({
    Idle = {Sequences = {"viewmodel_tmp_akimbo_r_idle"}, Fps = 30},
    Inspect = {Sequences = {"viewmodel_tmp_akimbo_r_idle"}, Fps = 30, Length = 1},
    Draw = clip("viewmodel_tmp_akimbo_r_pullout", TIMERS.pullout, RAISE),
    Equip = clip("viewmodel_tmp_akimbo_r_pullout", nil, RAISE),
    Draw_Quick = clip("viewmodel_tmp_akimbo_r_pullout", TIMERS.pullout_quick, RAISE),
    Holster = clip("viewmodel_tmp_akimbo_r_putaway", TIMERS.putaway),
    Holster_Quick = clip("viewmodel_tmp_akimbo_r_putaway", TIMERS.putaway_quick),
    Fire = clip("viewmodel_tmp_akimbo_r_fire", nil, {{0, muzzleFlash}, {0, eject}}),
    Fire_Ads = clip("viewmodel_tmp_akimbo_r_fire", nil, {{0, muzzleFlash}, {0, eject}}),
    -- Note: IW5's raw right-hand MP9 akimbo xanims have reversed names (_r_reload is 100f empty with chamber,
    -- _r_reload_empty is 78f tactical non-empty). Map them to the actual animations they contain.
    Reload = reload("viewmodel_tmp_akimbo_r_reload_empty", 2.600, 1.872, {{0, snd("mwc_iw5.nt.weap_mp9_lift_plr")}, {13, snd("mwc_iw5.nt.weap_mp9_clipout_plr")}, {40, snd("mwc_iw5.nt.weap_mp9_clipin_plr")}, {55, snd("mwc_iw5.nt.weap_mp9_lift_plr")}}),
    Reload_Empty = reload("viewmodel_tmp_akimbo_r_reload", 3.333, 1.872, {{0, snd("mwc_iw5.nt.weap_mp9_lift_plr")}, {7, snd("mwc_iw5.nt.weap_mp9_clipout_plr")}, {40, snd("mwc_iw5.nt.weap_mp9_clipin_plr")}, {65, snd("mwc_iw5.nt.weap_mp9_chamber_plr")}, {79, snd("mwc_iw5.nt.weap_mp9_lift_plr")}, {100, snd("mwc_iw5.nt.weap_mp9_lift_plr")}}),
    Sprint_In = clip("viewmodel_tmp_akimbo_r_sprint_in", TIMERS.sprint_in),
    Sprint_Loop = clip("viewmodel_tmp_akimbo_r_sprint_loop", TIMERS.sprint_loop),
    Sprint_Out = clip("viewmodel_tmp_akimbo_r_sprint_out", TIMERS.sprint_out)
})

SWEP.AkimboLeft = {
    Fire = "viewmodel_tmp_akimbo_l_fire",
    Idle = "viewmodel_tmp_akimbo_l_idle",
    Reloads = {
        {Clip = "viewmodel_tmp_akimbo_l_reload", Frames = 78, Add = 1.872, Time = 2.600, Anim = "Reload", Marks = {{0, "mwc_iw5.nt.weap_mp9_lift_plr"}, {20, "mwc_iw5.nt.weap_mp9_clipout_plr"}, {52, "mwc_iw5.nt.weap_mp9_clipin_plr"}, {61, "mwc_iw5.nt.weap_mp9_lift_plr"}}},
        {Clip = "viewmodel_tmp_akimbo_l_reload_empty", Frames = 100, Add = 1.872, Time = 3.333, Anim = "Reload_Empty", Marks = {{0, "mwc_iw5.nt.weap_mp9_lift_plr"}, {12, "mwc_iw5.nt.weap_mp9_clipout_plr"}, {42, "mwc_iw5.nt.weap_miniuzi_clipin_plr"}, {61, "mwc_iw5.nt.weap_mp9_chamber_plr"}, {80, "mwc_iw5.nt.weap_mp9_lift_plr"}, {100, "mwc_iw5.nt.weap_mp9_lift_plr"}}}
    },
    Shared = {
        ["viewmodel_tmp_akimbo_r_pullout"] = "viewmodel_tmp_akimbo_l_pullout",
        ["viewmodel_tmp_akimbo_r_putaway"] = "viewmodel_tmp_akimbo_l_putaway",
        ["viewmodel_tmp_akimbo_r_sprint_in"] = "viewmodel_tmp_akimbo_l_sprint_in",
        ["viewmodel_tmp_akimbo_r_sprint_loop"] = "viewmodel_tmp_akimbo_l_sprint_loop",
        ["viewmodel_tmp_akimbo_r_sprint_out"] = "viewmodel_tmp_akimbo_l_sprint_out"
    }
}
