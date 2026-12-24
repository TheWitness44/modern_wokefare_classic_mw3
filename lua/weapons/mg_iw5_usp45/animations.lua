AddCSLuaFile()

-- MW3's USP .45 (MW3) (iw5_usp45_mp) animations (regular + native MW3 Akimbo).
local FRAMES = {
    ["tactical_fire"] = 8,
    ["tactical_fire_ads"] = 8,
    ["tactical_idle"] = 301,
    ["tactical_melee"] = 17,
    ["tactical_pullout"] = 29,
    ["tactical_putaway"] = 31,
    ["tactical_reload"] = 45,
    ["tactical_reload_empty"] = 47,
    ["tactical_sprint_in"] = 10,
    ["tactical_sprint_loop"] = 17,
    ["tactical_sprint_out"] = 11,
    ["viewmodel_akimbo_usp_fire_l"] = 7,
    ["viewmodel_akimbo_usp_fire_r"] = 7,
    ["viewmodel_akimbo_usp_idle_l"] = 1,
    ["viewmodel_akimbo_usp_idle_r"] = 1,
    ["viewmodel_akimbo_usp_pullout_l"] = 28,
    ["viewmodel_akimbo_usp_pullout_r"] = 28,
    ["viewmodel_akimbo_usp_putaway_l"] = 30,
    ["viewmodel_akimbo_usp_putaway_r"] = 30,
    ["viewmodel_akimbo_usp_reload_empty_l"] = 46,
    ["viewmodel_akimbo_usp_reload_empty_r"] = 46,
    ["viewmodel_akimbo_usp_reload_l"] = 39,
    ["viewmodel_akimbo_usp_reload_r"] = 39,
    ["viewmodel_akimbo_usp_sprint_in_l"] = 5,
    ["viewmodel_akimbo_usp_sprint_in_r"] = 5,
    ["viewmodel_akimbo_usp_sprint_loop_l"] = 19,
    ["viewmodel_akimbo_usp_sprint_loop_r"] = 19,
    ["viewmodel_akimbo_usp_sprint_out_l"] = 7,
    ["viewmodel_akimbo_usp_sprint_out_r"] = 7,
    ["viewmodel_usp_fire"] = 7,
    ["viewmodel_usp_fire_ads"] = 7,
    ["viewmodel_usp_idle"] = 1,
    ["viewmodel_usp_lastfire"] = 7,
    ["viewmodel_usp_pullout1"] = 28,
    ["viewmodel_usp_putaway"] = 30,
    ["viewmodel_usp_reload"] = 39,
    ["viewmodel_usp_reload_empty"] = 46,
    ["viewmodel_usp_sprint_in"] = 10,
    ["viewmodel_usp_sprint_loop"] = 30,
    ["viewmodel_usp_sprint_out"] = 10
}

local TIMERS = {
    pullout = 0.550, pullout_quick = 0.250,
    putaway = 0.450, putaway_quick = 0.250,
    reload = 1.625, reload_empty = 1.917, add = 1.200, add_empty = 1.200,
    sprint_in = 0.250, sprint_loop = 0.550, sprint_out = 0.330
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
    Idle = {Sequences = {"viewmodel_usp_idle"}, Fps = 30},
    Inspect = {Sequences = {"viewmodel_usp_idle"}, Fps = 30, Length = 1},
    Draw = clip("viewmodel_usp_pullout1", TIMERS.pullout, RAISE),
    Equip = clip("viewmodel_usp_pullout1", TIMERS.pullout, RAISE),
    Draw_Quick = clip("viewmodel_usp_pullout1", TIMERS.pullout_quick, RAISE),
    Holster = clip("viewmodel_usp_putaway", TIMERS.putaway),
    Holster_Quick = clip("viewmodel_usp_putaway", TIMERS.putaway_quick),
    Fire = clip("viewmodel_usp_fire", nil, {{0, muzzleFlash}, {0, eject}}),
    Fire_Ads = clip("viewmodel_usp_fire_ads", nil, {{0, muzzleFlash}, {0, eject}}),
    Reload = reload("viewmodel_usp_reload", TIMERS.reload, TIMERS.add, {{0, snd("mwc_iw5.nt.weap_usp45_lift_plr")}, {9, snd("mwc_iw5.nt.weap_usp45_clipout_plr")}, {27, snd("mwc_iw5.nt.weap_usp45_clipin_plr")}}),
    Reload_Empty = reload("viewmodel_usp_reload_empty", TIMERS.reload_empty, TIMERS.add_empty, {{0, snd("mwc_iw5.nt.weap_usp45_lift_plr")}, {9, snd("mwc_iw5.nt.weap_usp45_clipout_plr")}, {27, snd("mwc_iw5.nt.weap_usp45_clipin_plr")}, {35, snd("mwc_iw5.nt.weap_usp45_chamber_plr")}}),
    Sprint_In = clip("viewmodel_usp_sprint_in", TIMERS.sprint_in),
    Sprint_Loop = clip("viewmodel_usp_sprint_loop", TIMERS.sprint_loop),
    Sprint_Out = clip("viewmodel_usp_sprint_out", TIMERS.sprint_out)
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
    Reload = reload("tactical_reload", TIMERS.reload, TIMERS.add, {{0, snd("mwc_iw5.nt.weap_usp45_lift_plr")}, {9, snd("mwc_iw5.nt.weap_usp45_clipout_plr")}, {27, snd("mwc_iw5.nt.weap_usp45_clipin_plr")}}),
    Reload_Empty = reload("tactical_reload_empty", TIMERS.reload_empty, TIMERS.add_empty, {{0, snd("mwc_iw5.nt.weap_usp45_lift_plr")}, {9, snd("mwc_iw5.nt.weap_usp45_clipout_plr")}, {27, snd("mwc_iw5.nt.weap_usp45_clipin_plr")}, {35, snd("mwc_iw5.nt.weap_usp45_chamber_plr")}}),
    Sprint_In = clip("tactical_sprint_in", TIMERS.sprint_in),
    Sprint_Loop = clip("tactical_sprint_loop", TIMERS.sprint_loop),
    Sprint_Out = clip("tactical_sprint_out", TIMERS.sprint_out),
    Melee_Own = clip("tactical_melee", 0.529)
})

SWEP.GhostsAnimationSets.iw4_akimbo = finish({
    Idle = {Sequences = {"viewmodel_akimbo_usp_idle_r"}, Fps = 30},
    Inspect = {Sequences = {"viewmodel_akimbo_usp_idle_r"}, Fps = 30, Length = 1},
    Draw = clip("viewmodel_akimbo_usp_pullout_r", TIMERS.pullout, RAISE),
    Equip = clip("viewmodel_akimbo_usp_pullout_r", TIMERS.pullout, RAISE),
    Draw_Quick = clip("viewmodel_akimbo_usp_pullout_r", TIMERS.pullout_quick, RAISE),
    Holster = clip("viewmodel_akimbo_usp_putaway_r", TIMERS.putaway),
    Holster_Quick = clip("viewmodel_akimbo_usp_putaway_r", TIMERS.putaway_quick),
    Fire = clip("viewmodel_akimbo_usp_fire_r", nil, {{0, muzzleFlash}, {0, eject}}),
    Fire_Ads = clip("viewmodel_akimbo_usp_fire_r", nil, {{0, muzzleFlash}, {0, eject}}),
    Reload = reload("viewmodel_akimbo_usp_reload_r", 1.400, 1.008, {{7, snd("mwc_iw5.nt.weap_usp45_clipout_plr")}, {26, snd("mwc_iw5.nt.weap_usp45_clipin_plr")}}),
    Reload_Empty = reload("viewmodel_akimbo_usp_reload_empty_r", 1.533, 1.008, {{6, snd("mwc_iw5.nt.weap_usp45_clipout_plr")}, {26, snd("mwc_iw5.nt.weap_usp45_clipin_plr")}, {40, snd("mwc_iw5.nt.weap_usp45_chamber_plr")}}),
    Sprint_In = clip("viewmodel_akimbo_usp_sprint_in_r", TIMERS.sprint_in),
    Sprint_Loop = clip("viewmodel_akimbo_usp_sprint_loop_r", TIMERS.sprint_loop),
    Sprint_Out = clip("viewmodel_akimbo_usp_sprint_out_r", TIMERS.sprint_out)
})

SWEP.AkimboLeft = {
    Fire = "viewmodel_akimbo_usp_fire_l",
    Idle = "viewmodel_akimbo_usp_idle_l",
    Reloads = {
        {Clip = "viewmodel_akimbo_usp_reload_l", Frames = 39, Add = 1.008, Time = 1.400, Anim = "Reload", Marks = {{7, "mwc_iw5.nt.weap_usp45_clipout_plr"}, {26, "mwc_iw5.nt.weap_usp45_clipin_plr"}}},
        {Clip = "viewmodel_akimbo_usp_reload_empty_l", Frames = 46, Add = 1.008, Time = 1.533, Anim = "Reload_Empty", Marks = {{6, "mwc_iw5.nt.weap_usp45_clipout_plr"}, {26, "mwc_iw5.nt.weap_usp45_clipin_plr"}, {40, "mwc_iw5.nt.weap_usp45_chamber_plr"}}}
    },
    Shared = {
        ["viewmodel_akimbo_usp_pullout_r"] = "viewmodel_akimbo_usp_pullout_l",
        ["viewmodel_akimbo_usp_putaway_r"] = "viewmodel_akimbo_usp_putaway_l",
        ["viewmodel_akimbo_usp_sprint_in_r"] = "viewmodel_akimbo_usp_sprint_in_l",
        ["viewmodel_akimbo_usp_sprint_loop_r"] = "viewmodel_akimbo_usp_sprint_loop_l",
        ["viewmodel_akimbo_usp_sprint_out_r"] = "viewmodel_akimbo_usp_sprint_out_l"
    }
}
