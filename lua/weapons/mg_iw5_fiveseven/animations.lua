AddCSLuaFile()

-- MW3's Five-seveN (iw5_fnfiveseven_mp) animations (regular + native MW3 Akimbo).
local FRAMES = {
    ["tactical_fire"] = 8,
    ["tactical_fire_ads"] = 8,
    ["tactical_idle"] = 301,
    ["tactical_melee"] = 17,
    ["tactical_pullout"] = 29,
    ["tactical_putaway"] = 31,
    ["tactical_reload"] = 46,
    ["tactical_reload_empty"] = 50,
    ["tactical_sprint_in"] = 10,
    ["tactical_sprint_loop"] = 17,
    ["tactical_sprint_out"] = 11,
    ["viewmodel_fnfiveseven_ads_fire"] = 7,
    ["viewmodel_fnfiveseven_fire"] = 10,
    ["viewmodel_fnfiveseven_fire_l"] = 11,
    ["viewmodel_fnfiveseven_fire_r"] = 9,
    ["viewmodel_fnfiveseven_idle"] = 1,
    ["viewmodel_fnfiveseven_idle_l"] = 200,
    ["viewmodel_fnfiveseven_idle_r"] = 200,
    ["viewmodel_fnfiveseven_pullout"] = 18,
    ["viewmodel_fnfiveseven_pullout_l"] = 14,
    ["viewmodel_fnfiveseven_pullout_r"] = 14,
    ["viewmodel_fnfiveseven_putaway"] = 14,
    ["viewmodel_fnfiveseven_putaway_l"] = 14,
    ["viewmodel_fnfiveseven_putaway_r"] = 14,
    ["viewmodel_fnfiveseven_reload"] = 53,
    ["viewmodel_fnfiveseven_reload_empty"] = 74,
    ["viewmodel_fnfiveseven_reload_empty_l"] = 62,
    ["viewmodel_fnfiveseven_reload_empty_r"] = 62,
    ["viewmodel_fnfiveseven_reload_l"] = 50,
    ["viewmodel_fnfiveseven_reload_r"] = 50,
    ["viewmodel_fnfiveseven_sprint_in"] = 5,
    ["viewmodel_fnfiveseven_sprint_in_l"] = 5,
    ["viewmodel_fnfiveseven_sprint_in_r"] = 5,
    ["viewmodel_fnfiveseven_sprint_loop"] = 19,
    ["viewmodel_fnfiveseven_sprint_loop_l"] = 19,
    ["viewmodel_fnfiveseven_sprint_loop_r"] = 19,
    ["viewmodel_fnfiveseven_sprint_out"] = 6,
    ["viewmodel_fnfiveseven_sprint_out_l"] = 7,
    ["viewmodel_fnfiveseven_sprint_out_r"] = 7
}

local TIMERS = {
    pullout = 0.460, pullout_quick = 0.460,
    putaway = 0.460, putaway_quick = 0.460,
    reload = 1.800, reload_empty = 2.500, add = 1.200, add_empty = 1.200,
    sprint_in = 0.250, sprint_loop = 0.550, sprint_out = 0.330
}
local ADS_IN, ADS_OUT = 0.100, 0.100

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
local function eject(self) self:DoEjection("eject") end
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
    Idle = {Sequences = {"viewmodel_fnfiveseven_idle"}, Fps = 30},
    Inspect = {Sequences = {"viewmodel_fnfiveseven_idle"}, Fps = 30, Length = 1},
    Draw = clip("viewmodel_fnfiveseven_pullout", TIMERS.pullout, RAISE),
    Equip = clip("viewmodel_fnfiveseven_pullout", TIMERS.pullout, RAISE),
    Draw_Quick = clip("viewmodel_fnfiveseven_pullout", TIMERS.pullout_quick, RAISE),
    Holster = clip("viewmodel_fnfiveseven_putaway", TIMERS.putaway),
    Holster_Quick = clip("viewmodel_fnfiveseven_putaway", TIMERS.putaway_quick),
    Fire = clip("viewmodel_fnfiveseven_fire", nil, {{0, muzzleFlash}, {0, eject}}),
    Fire_Ads = clip("viewmodel_fnfiveseven_ads_fire", nil, {{0, muzzleFlash}, {0, eject}}),
    Reload = reload("viewmodel_fnfiveseven_reload", TIMERS.reload, TIMERS.add, {{0, snd("mwc_iw5.nt.weap_fn57_lift_plr")}, {10, snd("mwc_iw5.nt.weap_fn57_clipout_plr")}, {33, snd("mwc_iw5.nt.weap_fn57_clipin_plr")}}),
    Reload_Empty = reload("viewmodel_fnfiveseven_reload_empty", TIMERS.reload_empty, TIMERS.add_empty, {{0, snd("mwc_iw5.nt.weap_fn57_lift_plr")}, {10, snd("mwc_iw5.nt.weap_fn57_clipout_plr")}, {30, snd("mwc_iw5.nt.weap_fn57_clipin_plr")}, {50, snd("mwc_iw5.nt.weap_fn57_chamber_open_plr")}, {55, snd("mwc_iw5.nt.weap_fn57_chamber_close_plr")}}),
    Sprint_In = clip("viewmodel_fnfiveseven_sprint_in", TIMERS.sprint_in),
    Sprint_Loop = clip("viewmodel_fnfiveseven_sprint_loop", TIMERS.sprint_loop),
    Sprint_Out = clip("viewmodel_fnfiveseven_sprint_out", TIMERS.sprint_out)
})

-- Native MW3 Akimbo (mwc_iw4/akimbo.lua)
SWEP.GhostsAnimationSets = {}

SWEP.GhostsAnimationSets.iw4_tactical = finish({
    Idle = {Sequences = {"tactical_idle"}, Fps = 30},
    Inspect = {Sequences = {"tactical_idle"}, Fps = 30, Length = 1},
    Draw = clip("tactical_pullout", TIMERS.pullout, RAISE),
    Equip = clip("tactical_pullout", TIMERS.pullout, RAISE),
    Draw_Quick = clip("tactical_pullout", TIMERS.pullout_quick, RAISE),
    Holster = clip("tactical_putaway", TIMERS.putaway),
    Holster_Quick = clip("tactical_putaway", TIMERS.putaway_quick),
    Fire = clip("tactical_fire", nil, {{0, muzzleFlash}, {0, eject}}),
    Fire_Ads = clip("tactical_fire_ads", nil, {{0, muzzleFlash}, {0, eject}}),
    Reload = reload("tactical_reload", TIMERS.reload, TIMERS.add, {{0, snd("mwc_iw5.nt.weap_fn57_lift_plr")}, {10, snd("mwc_iw5.nt.weap_fn57_clipout_plr")}, {33, snd("mwc_iw5.nt.weap_fn57_clipin_plr")}}),
    Reload_Empty = reload("tactical_reload_empty", TIMERS.reload_empty, TIMERS.add_empty, {{0, snd("mwc_iw5.nt.weap_fn57_lift_plr")}, {10, snd("mwc_iw5.nt.weap_fn57_clipout_plr")}, {30, snd("mwc_iw5.nt.weap_fn57_clipin_plr")}, {50, snd("mwc_iw5.nt.weap_fn57_chamber_open_plr")}, {55, snd("mwc_iw5.nt.weap_fn57_chamber_close_plr")}}),
    Sprint_In = clip("tactical_sprint_in", TIMERS.sprint_in),
    Sprint_Loop = clip("tactical_sprint_loop", TIMERS.sprint_loop),
    Sprint_Out = clip("tactical_sprint_out", TIMERS.sprint_out),
    Melee_Own = clip("tactical_melee", 0.529)
})

SWEP.GhostsAnimationSets.iw4_akimbo = finish({
    Idle = {Sequences = {"viewmodel_fnfiveseven_idle_r"}, Fps = 30},
    Inspect = {Sequences = {"viewmodel_fnfiveseven_idle_r"}, Fps = 30, Length = 1},
    Draw = clip("viewmodel_fnfiveseven_pullout_r", TIMERS.pullout, RAISE),
    Equip = clip("viewmodel_fnfiveseven_pullout_r", TIMERS.pullout, RAISE),
    Draw_Quick = clip("viewmodel_fnfiveseven_pullout_r", TIMERS.pullout_quick, RAISE),
    Holster = clip("viewmodel_fnfiveseven_putaway_r", TIMERS.putaway),
    Holster_Quick = clip("viewmodel_fnfiveseven_putaway_r", TIMERS.putaway_quick),
    Fire = clip("viewmodel_fnfiveseven_fire_r", nil, {{0, muzzleFlash}, {0, eject}}),
    Fire_Ads = clip("viewmodel_fnfiveseven_fire_r", nil, {{0, muzzleFlash}, {0, eject}}),
    Reload = reload("viewmodel_fnfiveseven_reload_r", 1.667, 1.200, {{0, snd("mwc_iw5.nt.weap_fn57_lift_plr")}, {9, snd("mwc_iw5.nt.weap_fn57_clipout_plr")}, {30, snd("mwc_iw5.nt.weap_fn57_clipin_plr")}}),
    Reload_Empty = reload("viewmodel_fnfiveseven_reload_empty_r", 2.067, 1.200, {{0, snd("mwc_iw5.nt.weap_fn57_lift_plr")}, {9, snd("mwc_iw5.nt.weap_fn57_clipout_plr")}, {45, snd("mwc_iw5.nt.weap_fn57_clipin_plr")}, {49, snd("mwc_iw5.nt.weap_fn57_chamber_close_plr")}}),
    Sprint_In = clip("viewmodel_fnfiveseven_sprint_in_r", TIMERS.sprint_in),
    Sprint_Loop = clip("viewmodel_fnfiveseven_sprint_loop_r", TIMERS.sprint_loop),
    Sprint_Out = clip("viewmodel_fnfiveseven_sprint_out_r", TIMERS.sprint_out)
})

SWEP.AkimboLeft = {
    Fire = "viewmodel_fnfiveseven_fire_l",
    Idle = "viewmodel_fnfiveseven_idle_l",
    Reloads = {
        {Clip = "viewmodel_fnfiveseven_reload_l", Frames = 50, Add = 1.200, Time = 1.667, Anim = "Reload", Marks = {{6, "mwc_iw5.nt.weap_fn57_clipout_plr"}, {30, "mwc_iw5.nt.weap_fn57_clipin_plr"}}},
        {Clip = "viewmodel_fnfiveseven_reload_empty_l", Frames = 62, Add = 1.200, Time = 2.067, Anim = "Reload_Empty", Marks = {{0, "mwc_iw5.nt.weap_fn57_lift_plr"}, {10, "mwc_iw5.nt.weap_fn57_clipout_plr"}, {37, "mwc_iw5.nt.weap_fn57_clipin_plr"}, {50, "mwc_iw5.nt.weap_fn57_chamber_close_plr"}}}
    },
    Shared = {
        ["viewmodel_fnfiveseven_pullout_r"] = "viewmodel_fnfiveseven_pullout_l",
        ["viewmodel_fnfiveseven_putaway_r"] = "viewmodel_fnfiveseven_putaway_l",
        ["viewmodel_fnfiveseven_sprint_in_r"] = "viewmodel_fnfiveseven_sprint_in_l",
        ["viewmodel_fnfiveseven_sprint_loop_r"] = "viewmodel_fnfiveseven_sprint_loop_l",
        ["viewmodel_fnfiveseven_sprint_out_r"] = "viewmodel_fnfiveseven_sprint_out_l"
    }
}
