AddCSLuaFile()

-- MW3's Skorpion (iw5_skorpion_mp) animations (regular + native MW3 Akimbo).
local FRAMES = {
    ["viewmodel_skorpion_ads_fire"] = 6,
    ["viewmodel_skorpion_akimbo_l_fire"] = 6,
    ["viewmodel_skorpion_akimbo_l_idle"] = 1,
    ["viewmodel_skorpion_akimbo_l_pullout"] = 24,
    ["viewmodel_skorpion_akimbo_l_putaway"] = 7,
    ["viewmodel_skorpion_akimbo_l_reload"] = 86,
    ["viewmodel_skorpion_akimbo_l_sprint_in"] = 5,
    ["viewmodel_skorpion_akimbo_l_sprint_loop"] = 19,
    ["viewmodel_skorpion_akimbo_l_sprint_out"] = 6,
    ["viewmodel_skorpion_akimbo_r_fire"] = 6,
    ["viewmodel_skorpion_akimbo_r_idle"] = 1,
    ["viewmodel_skorpion_akimbo_r_pullout"] = 24,
    ["viewmodel_skorpion_akimbo_r_putaway"] = 7,
    ["viewmodel_skorpion_akimbo_r_reload"] = 86,
    ["viewmodel_skorpion_akimbo_r_sprint_in"] = 5,
    ["viewmodel_skorpion_akimbo_r_sprint_loop"] = 19,
    ["viewmodel_skorpion_akimbo_r_sprint_out"] = 6,
    ["viewmodel_skorpion_fire"] = 6,
    ["viewmodel_skorpion_idle"] = 1,
    ["viewmodel_skorpion_pullout"] = 23,
    ["viewmodel_skorpion_putaway"] = 9,
    ["viewmodel_skorpion_reflex_reload_empty"] = 104,
    ["viewmodel_skorpion_reload"] = 79,
    ["viewmodel_skorpion_reload_empty"] = 97,
    ["viewmodel_skorpion_sprint_in"] = 7,
    ["viewmodel_skorpion_sprint_loop"] = 19,
    ["viewmodel_skorpion_sprint_out"] = 6
}

local TIMERS = {
    pullout = 0.660, first_raise = 0.767, pullout_quick = 0.550,
    putaway = 0.420, putaway_quick = 0.350,
    reload = 2.430, reload_empty = 3.230, add = 1.833, add_empty = 1.833,
    sprint_in = 0.230, sprint_loop = 0.550, sprint_out = 0.300
}
local ADS_IN, ADS_OUT = 0.300, 0.200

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
    Idle = {Sequences = {"viewmodel_skorpion_idle"}, Fps = 30},
    Inspect = {Sequences = {"viewmodel_skorpion_idle"}, Fps = 30, Length = 1},
    Draw = clip("viewmodel_skorpion_pullout", TIMERS.pullout, RAISE),
    Equip = clip("viewmodel_skorpion_pullout", TIMERS.first_raise, RAISE),
    Draw_Quick = clip("viewmodel_skorpion_pullout", TIMERS.pullout_quick, RAISE),
    Holster = clip("viewmodel_skorpion_putaway", TIMERS.putaway),
    Holster_Quick = clip("viewmodel_skorpion_putaway", TIMERS.putaway_quick),
    Fire = clip("viewmodel_skorpion_fire", nil, {{0, muzzleFlash}, {0, eject}}),
    Fire_Ads = clip("viewmodel_skorpion_ads_fire", nil, {{0, muzzleFlash}, {0, eject}}),
    Reload = reload("viewmodel_skorpion_reload", TIMERS.reload, TIMERS.add, {{1, snd("mwc_iw5.nt.weap_skorpion_lift_plr")}, {10, snd("mwc_iw5.nt.weap_skorpion_clipout_plr")}, {52, snd("mwc_iw5.nt.weap_skorpion_clipin_plr")}}),
    Reload_Empty = reload("viewmodel_skorpion_reload_empty", TIMERS.reload_empty, TIMERS.add_empty, {{0, snd("mwc_iw5.nt.weap_skorpion_lift_plr")}, {10, snd("mwc_iw5.nt.weap_skorpion_clipout_plr")}, {51, snd("mwc_iw5.nt.weap_skorpion_clipin_plr")}, {75, snd("mwc_iw5.nt.weap_skorpion_chamber_close_plr")}}),
    Sprint_In = clip("viewmodel_skorpion_sprint_in", TIMERS.sprint_in),
    Sprint_Loop = clip("viewmodel_skorpion_sprint_loop", TIMERS.sprint_loop),
    Sprint_Out = clip("viewmodel_skorpion_sprint_out", TIMERS.sprint_out)
})

-- Native MW3 Akimbo (right-hand main layer + left-hand gesture layer via mwc_iw4/akimbo.lua)
SWEP.GhostsAnimationSets = {}
SWEP.GhostsAnimationSets.iw4_akimbo = finish({
    Idle = {Sequences = {"viewmodel_skorpion_akimbo_r_idle"}, Fps = 30},
    Inspect = {Sequences = {"viewmodel_skorpion_akimbo_r_idle"}, Fps = 30, Length = 1},
    Draw = clip("viewmodel_skorpion_akimbo_r_pullout", TIMERS.pullout, RAISE),
    Equip = clip("viewmodel_skorpion_akimbo_r_pullout", nil, RAISE),
    Draw_Quick = clip("viewmodel_skorpion_akimbo_r_pullout", TIMERS.pullout_quick, RAISE),
    Holster = clip("viewmodel_skorpion_akimbo_r_putaway", TIMERS.putaway),
    Holster_Quick = clip("viewmodel_skorpion_akimbo_r_putaway", TIMERS.putaway_quick),
    Fire = clip("viewmodel_skorpion_akimbo_r_fire", nil, {{0, muzzleFlash}, {0, eject}}),
    Fire_Ads = clip("viewmodel_skorpion_akimbo_r_fire", nil, {{0, muzzleFlash}, {0, eject}}),
    Reload = reload("viewmodel_skorpion_akimbo_r_reload", 2.867, 2.064, {{1, snd("mwc_iw5.nt.weap_skorpion_lift_plr")}, {8, snd("mwc_iw5.nt.weap_skorpion_clipout_plr")}, {50, snd("mwc_iw5.nt.weap_skorpion_clipin_plr")}}),
    Reload_Empty = reload("viewmodel_skorpion_akimbo_r_reload", 2.867, 2.064, {{1, snd("mwc_iw5.nt.weap_skorpion_lift_plr")}, {8, snd("mwc_iw5.nt.weap_skorpion_clipout_plr")}, {50, snd("mwc_iw5.nt.weap_skorpion_clipin_plr")}}),
    Sprint_In = clip("viewmodel_skorpion_akimbo_r_sprint_in", TIMERS.sprint_in),
    Sprint_Loop = clip("viewmodel_skorpion_akimbo_r_sprint_loop", TIMERS.sprint_loop),
    Sprint_Out = clip("viewmodel_skorpion_akimbo_r_sprint_out", TIMERS.sprint_out)
})

SWEP.AkimboLeft = {
    Fire = "viewmodel_skorpion_akimbo_l_fire",
    Idle = "viewmodel_skorpion_akimbo_l_idle",
    Reloads = {
        {Clip = "viewmodel_skorpion_akimbo_l_reload", Frames = 86, Add = 2.064, Time = 2.867, Anim = "Reload", Marks = {{1, "mwc_iw5.nt.weap_skorpion_lift_plr"}, {7, "mwc_iw5.nt.weap_skorpion_clipout_plr"}, {54, "mwc_iw5.nt.weap_skorpion_clipin_plr"}}},
        {Clip = "viewmodel_skorpion_akimbo_l_reload", Frames = 86, Add = 2.064, Time = 2.867, Anim = "Reload_Empty", Marks = {{1, "mwc_iw5.nt.weap_skorpion_lift_plr"}, {7, "mwc_iw5.nt.weap_skorpion_clipout_plr"}, {54, "mwc_iw5.nt.weap_skorpion_clipin_plr"}}}
    },
    Shared = {
        ["viewmodel_skorpion_akimbo_r_pullout"] = "viewmodel_skorpion_akimbo_l_pullout",
        ["viewmodel_skorpion_akimbo_r_putaway"] = "viewmodel_skorpion_akimbo_l_putaway",
        ["viewmodel_skorpion_akimbo_r_sprint_in"] = "viewmodel_skorpion_akimbo_l_sprint_in",
        ["viewmodel_skorpion_akimbo_r_sprint_loop"] = "viewmodel_skorpion_akimbo_l_sprint_loop",
        ["viewmodel_skorpion_akimbo_r_sprint_out"] = "viewmodel_skorpion_akimbo_l_sprint_out"
    }
}
