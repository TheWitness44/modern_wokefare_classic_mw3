AddCSLuaFile()

-- MW3's G18 (MW3) (iw5_g18_mp) animations (regular + native MW3 Akimbo).
local FRAMES = {
    ["viewmodel_glock_ads_fire"] = 5,
    ["viewmodel_glock_akimbo_fire_l"] = 5,
    ["viewmodel_glock_akimbo_fire_r"] = 5,
    ["viewmodel_glock_akimbo_idle_l"] = 200,
    ["viewmodel_glock_akimbo_idle_r"] = 200,
    ["viewmodel_glock_akimbo_pullout_l"] = 25,
    ["viewmodel_glock_akimbo_pullout_r"] = 25,
    ["viewmodel_glock_akimbo_putaway_l"] = 25,
    ["viewmodel_glock_akimbo_putaway_r"] = 25,
    ["viewmodel_glock_akimbo_reload_empty_l"] = 88,
    ["viewmodel_glock_akimbo_reload_empty_r"] = 88,
    ["viewmodel_glock_akimbo_reload_l"] = 69,
    ["viewmodel_glock_akimbo_reload_r"] = 69,
    ["viewmodel_glock_akimbo_sprint_in_l"] = 5,
    ["viewmodel_glock_akimbo_sprint_in_r"] = 5,
    ["viewmodel_glock_akimbo_sprint_loop_l"] = 19,
    ["viewmodel_glock_akimbo_sprint_loop_r"] = 19,
    ["viewmodel_glock_akimbo_sprint_out_l"] = 6,
    ["viewmodel_glock_akimbo_sprint_out_r"] = 6,
    ["viewmodel_glock_fire"] = 5,
    ["viewmodel_glock_idle"] = 1,
    ["viewmodel_glock_pullout"] = 25,
    ["viewmodel_glock_putaway"] = 25,
    ["viewmodel_glock_reload"] = 69,
    ["viewmodel_glock_reload_empty"] = 88,
    ["viewmodel_glock_sprint_in"] = 5,
    ["viewmodel_glock_sprint_loop"] = 19,
    ["viewmodel_glock_sprint_out"] = 6
}

local TIMERS = {
    pullout = 0.550, first_raise = 0.833, pullout_quick = 0.250,
    putaway = 0.500, putaway_quick = 0.250,
    reload = 2.300, reload_empty = 2.760, add = 1.830, add_empty = 1.830,
    sprint_in = 0.230, sprint_loop = 0.550, sprint_out = 0.230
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
    Idle = {Sequences = {"viewmodel_glock_idle"}, Fps = 30},
    Inspect = {Sequences = {"viewmodel_glock_idle"}, Fps = 30, Length = 1},
    Draw = clip("viewmodel_glock_pullout", TIMERS.pullout, RAISE),
    Equip = clip("viewmodel_glock_pullout", TIMERS.first_raise, RAISE),
    Draw_Quick = clip("viewmodel_glock_pullout", TIMERS.pullout_quick, RAISE),
    Holster = clip("viewmodel_glock_putaway", TIMERS.putaway),
    Holster_Quick = clip("viewmodel_glock_putaway", TIMERS.putaway_quick),
    Fire = clip("viewmodel_glock_fire", nil, {{0, muzzleFlash}, {0, eject}}),
    Fire_Ads = clip("viewmodel_glock_ads_fire", nil, {{0, muzzleFlash}, {0, eject}}),
    Reload = reload("viewmodel_glock_reload", TIMERS.reload, TIMERS.add, {{0, snd("mwc_iw5.nt.weap_glock_lift_plr")}, {13, snd("mwc_iw5.nt.weap_glock_clipout_plr")}, {51, snd("mwc_iw5.nt.weap_glock_clipin_plr")}}),
    Reload_Empty = reload("viewmodel_glock_reload_empty", TIMERS.reload_empty, TIMERS.add_empty, {{0, snd("mwc_iw5.nt.weap_glock_lift_plr")}, {12, snd("mwc_iw5.nt.weap_glock_clipout_plr")}, {51, snd("mwc_iw5.nt.weap_glock_clipin_plr")}, {68, snd("mwc_iw5.nt.weap_glock_chamber_plr")}}),
    Sprint_In = clip("viewmodel_glock_sprint_in", TIMERS.sprint_in),
    Sprint_Loop = clip("viewmodel_glock_sprint_loop", TIMERS.sprint_loop),
    Sprint_Out = clip("viewmodel_glock_sprint_out", TIMERS.sprint_out)
})

-- Native MW3 Akimbo (right-hand main layer + left-hand gesture layer via mwc_iw4/akimbo.lua)
SWEP.GhostsAnimationSets = {}
SWEP.GhostsAnimationSets.iw4_akimbo = finish({
    Idle = {Sequences = {"viewmodel_glock_akimbo_idle_r"}, Fps = 30},
    Inspect = {Sequences = {"viewmodel_glock_akimbo_idle_r"}, Fps = 30, Length = 1},
    Draw = clip("viewmodel_glock_akimbo_pullout_r", TIMERS.pullout, RAISE),
    Equip = clip("viewmodel_glock_akimbo_pullout_r", nil, RAISE),
    Draw_Quick = clip("viewmodel_glock_akimbo_pullout_r", TIMERS.pullout_quick, RAISE),
    Holster = clip("viewmodel_glock_akimbo_putaway_r", TIMERS.putaway),
    Holster_Quick = clip("viewmodel_glock_akimbo_putaway_r", TIMERS.putaway_quick),
    Fire = clip("viewmodel_glock_akimbo_fire_r", nil, {{0, muzzleFlash}, {0, eject}}),
    Fire_Ads = clip("viewmodel_glock_akimbo_fire_r", nil, {{0, muzzleFlash}, {0, eject}}),
    Reload = reload("viewmodel_glock_akimbo_reload_r", 2.300, 1.656, {{0, snd("mwc_iw5.nt.weap_glock_lift_plr")}, {13, snd("mwc_iw5.nt.weap_glock_clipout_plr")}, {49, snd("mwc_iw5.nt.weap_glock_clipin_plr")}}),
    Reload_Empty = reload("viewmodel_glock_akimbo_reload_empty_r", 2.933, 1.656, {{0, snd("mwc_iw5.nt.weap_glock_lift_plr")}, {12, snd("mwc_iw5.nt.weap_glock_clipout_plr")}, {49, snd("mwc_iw5.nt.weap_glock_clipin_plr")}, {68, snd("mwc_iw5.nt.weap_glock_chamber_plr")}}),
    Sprint_In = clip("viewmodel_glock_akimbo_sprint_in_r", TIMERS.sprint_in),
    Sprint_Loop = clip("viewmodel_glock_akimbo_sprint_loop_r", TIMERS.sprint_loop),
    Sprint_Out = clip("viewmodel_glock_akimbo_sprint_out_r", TIMERS.sprint_out)
})

SWEP.AkimboLeft = {
    Fire = "viewmodel_glock_akimbo_fire_l",
    Idle = "viewmodel_glock_akimbo_idle_l",
    Reloads = {
        {Clip = "viewmodel_glock_akimbo_reload_l", Frames = 69, Add = 1.656, Time = 2.300, Anim = "Reload", Marks = {{0, "mwc_iw5.nt.weap_glock_lift_plr"}, {13, "mwc_iw5.nt.weap_glock_clipout_plr"}, {49, "mwc_iw5.nt.weap_glock_clipin_plr"}}},
        {Clip = "viewmodel_glock_akimbo_reload_empty_l", Frames = 88, Add = 1.656, Time = 2.933, Anim = "Reload_Empty", Marks = {{0, "mwc_iw5.nt.weap_glock_lift_plr"}, {12, "mwc_iw5.nt.weap_glock_clipout_plr"}, {49, "mwc_iw5.nt.weap_glock_clipin_plr"}, {68, "mwc_iw5.nt.weap_glock_chamber_plr"}}}
    },
    Shared = {
        ["viewmodel_glock_akimbo_pullout_r"] = "viewmodel_glock_akimbo_pullout_l",
        ["viewmodel_glock_akimbo_putaway_r"] = "viewmodel_glock_akimbo_putaway_l",
        ["viewmodel_glock_akimbo_sprint_in_r"] = "viewmodel_glock_akimbo_sprint_in_l",
        ["viewmodel_glock_akimbo_sprint_loop_r"] = "viewmodel_glock_akimbo_sprint_loop_l",
        ["viewmodel_glock_akimbo_sprint_out_r"] = "viewmodel_glock_akimbo_sprint_out_l"
    }
}
