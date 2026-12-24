AddCSLuaFile()

-- MW3's MP412 (iw5_mp412_mp) animations (regular + native MW3 Akimbo).
local FRAMES = {
    ["tactical_fire"] = 13,
    ["tactical_fire_ads"] = 13,
    ["tactical_idle"] = 301,
    ["tactical_melee"] = 17,
    ["tactical_pullout"] = 30,
    ["tactical_putaway"] = 34,
    ["tactical_reload"] = 108,
    ["tactical_sprint_in"] = 11,
    ["tactical_sprint_loop"] = 31,
    ["tactical_sprint_out"] = 11,
    ["viewmodel_mp412_ads_fire"] = 12,
    ["viewmodel_mp412_fire"] = 12,
    ["viewmodel_mp412_fire_l"] = 12,
    ["viewmodel_mp412_fire_r"] = 12,
    ["viewmodel_mp412_idle"] = 1,
    ["viewmodel_mp412_idle_l"] = 200,
    ["viewmodel_mp412_idle_r"] = 200,
    ["viewmodel_mp412_pullout"] = 29,
    ["viewmodel_mp412_pullout_l"] = 29,
    ["viewmodel_mp412_pullout_r"] = 29,
    ["viewmodel_mp412_putaway"] = 33,
    ["viewmodel_mp412_putaway_l"] = 27,
    ["viewmodel_mp412_putaway_r"] = 27,
    ["viewmodel_mp412_reload"] = 125,
    ["viewmodel_mp412_reload_l"] = 100,
    ["viewmodel_mp412_reload_r"] = 100,
    ["viewmodel_mp412_sprint_in"] = 5,
    ["viewmodel_mp412_sprint_in_l"] = 5,
    ["viewmodel_mp412_sprint_in_r"] = 5,
    ["viewmodel_mp412_sprint_loop"] = 19,
    ["viewmodel_mp412_sprint_loop_l"] = 19,
    ["viewmodel_mp412_sprint_loop_r"] = 19,
    ["viewmodel_mp412_sprint_out"] = 6,
    ["viewmodel_mp412_sprint_out_l"] = 7,
    ["viewmodel_mp412_sprint_out_r"] = 7
}

local TIMERS = {
    pullout = 0.550, pullout_quick = 0.250,
    putaway = 0.450, putaway_quick = 0.250,
    reload = 4.160, reload_empty = 4.160, add = 3.200, add_empty = 3.200,
    sprint_in = 0.250, sprint_loop = 0.550, sprint_out = 0.330
}
local ADS_IN, ADS_OUT = 0.150, 0.150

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
    Idle = {Sequences = {"viewmodel_mp412_idle"}, Fps = 30},
    Inspect = {Sequences = {"viewmodel_mp412_idle"}, Fps = 30, Length = 1},
    Draw = clip("viewmodel_mp412_pullout", TIMERS.pullout, RAISE),
    Equip = clip("viewmodel_mp412_pullout", TIMERS.pullout, RAISE),
    Draw_Quick = clip("viewmodel_mp412_pullout", TIMERS.pullout_quick, RAISE),
    Holster = clip("viewmodel_mp412_putaway", TIMERS.putaway),
    Holster_Quick = clip("viewmodel_mp412_putaway", TIMERS.putaway_quick),
    Fire = clip("viewmodel_mp412_fire", nil, {{0, muzzleFlash}}),
    Fire_Ads = clip("viewmodel_mp412_ads_fire", nil, {{0, muzzleFlash}}),
    Reload = reload("viewmodel_mp412_reload", TIMERS.reload, TIMERS.add, {{17, snd("mwc_iw5.nt.weap_mp412_chamber_open_plr")}, {39, snd("mwc_iw5.nt.weap_coltanaconda_clipout_plr")}, {76, snd("mwc_iw5.nt.weap_mp412_clipin_plr")}, {94, snd("mwc_iw5.nt.weap_mp412_chamber_close_plr")}, {102, snd("mwc_iw5.nt.weap_mp412_hit_plr")}}),
    Reload_Empty = reload("viewmodel_mp412_reload", TIMERS.reload_empty, TIMERS.add_empty, {{17, snd("mwc_iw5.nt.weap_mp412_chamber_open_plr")}, {39, snd("mwc_iw5.nt.weap_coltanaconda_clipout_plr")}, {76, snd("mwc_iw5.nt.weap_mp412_clipin_plr")}, {94, snd("mwc_iw5.nt.weap_mp412_chamber_close_plr")}, {102, snd("mwc_iw5.nt.weap_mp412_hit_plr")}}),
    Sprint_In = clip("viewmodel_mp412_sprint_in", TIMERS.sprint_in),
    Sprint_Loop = clip("viewmodel_mp412_sprint_loop", TIMERS.sprint_loop),
    Sprint_Out = clip("viewmodel_mp412_sprint_out", TIMERS.sprint_out)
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
    Fire = clip("tactical_fire", nil, {{0, muzzleFlash}}),
    Fire_Ads = clip("tactical_fire_ads", nil, {{0, muzzleFlash}}),
    Reload = reload("tactical_reload", TIMERS.reload, TIMERS.add, {{17, snd("mwc_iw5.nt.weap_mp412_chamber_open_plr")}, {39, snd("mwc_iw5.nt.weap_coltanaconda_clipout_plr")}, {76, snd("mwc_iw5.nt.weap_mp412_clipin_plr")}, {94, snd("mwc_iw5.nt.weap_mp412_chamber_close_plr")}, {102, snd("mwc_iw5.nt.weap_mp412_hit_plr")}}),
    Reload_Empty = reload("tactical_reload", TIMERS.reload_empty, TIMERS.add_empty, {{17, snd("mwc_iw5.nt.weap_mp412_chamber_open_plr")}, {39, snd("mwc_iw5.nt.weap_coltanaconda_clipout_plr")}, {76, snd("mwc_iw5.nt.weap_mp412_clipin_plr")}, {94, snd("mwc_iw5.nt.weap_mp412_chamber_close_plr")}, {102, snd("mwc_iw5.nt.weap_mp412_hit_plr")}}),
    Sprint_In = clip("tactical_sprint_in", TIMERS.sprint_in),
    Sprint_Loop = clip("tactical_sprint_loop", TIMERS.sprint_loop),
    Sprint_Out = clip("tactical_sprint_out", TIMERS.sprint_out),
    Melee_Own = clip("tactical_melee", 0.529)
})

SWEP.GhostsAnimationSets.iw4_akimbo = finish({
    Idle = {Sequences = {"viewmodel_mp412_idle_r"}, Fps = 30},
    Inspect = {Sequences = {"viewmodel_mp412_idle_r"}, Fps = 30, Length = 1},
    Draw = clip("viewmodel_mp412_pullout_r", TIMERS.pullout, RAISE),
    Equip = clip("viewmodel_mp412_pullout_r", TIMERS.pullout, RAISE),
    Draw_Quick = clip("viewmodel_mp412_pullout_r", TIMERS.pullout_quick, RAISE),
    Holster = clip("viewmodel_mp412_putaway_r", TIMERS.putaway),
    Holster_Quick = clip("viewmodel_mp412_putaway_r", TIMERS.putaway_quick),
    Fire = clip("viewmodel_mp412_fire_r", nil, {{0, muzzleFlash}}),
    Fire_Ads = clip("viewmodel_mp412_fire_r", nil, {{0, muzzleFlash}}),
    Reload = reload("viewmodel_mp412_reload_r", 3.333, 2.400, {{0, snd("mwc_iw5.nt.weap_mp412_lift_plr")}, {13, snd("mwc_iw5.nt.weap_mp412_chamber_open_plr")}, {29, snd("mwc_iw5.nt.weap_coltanaconda_clipout_plr")}, {58, snd("mwc_iw5.nt.weap_mp412_clipin_plr")}, {83, snd("mwc_iw5.nt.weap_mp412_chamber_close_plr")}}),
    Reload_Empty = reload("viewmodel_mp412_reload_r", 3.333, 2.400, {{0, snd("mwc_iw5.nt.weap_mp412_lift_plr")}, {13, snd("mwc_iw5.nt.weap_mp412_chamber_open_plr")}, {29, snd("mwc_iw5.nt.weap_coltanaconda_clipout_plr")}, {58, snd("mwc_iw5.nt.weap_mp412_clipin_plr")}, {83, snd("mwc_iw5.nt.weap_mp412_chamber_close_plr")}}),
    Sprint_In = clip("viewmodel_mp412_sprint_in_r", TIMERS.sprint_in),
    Sprint_Loop = clip("viewmodel_mp412_sprint_loop_r", TIMERS.sprint_loop),
    Sprint_Out = clip("viewmodel_mp412_sprint_out_r", TIMERS.sprint_out)
})

SWEP.AkimboLeft = {
    Fire = "viewmodel_mp412_fire_l",
    Idle = "viewmodel_mp412_idle_l",
    Reloads = {
        {Clip = "viewmodel_mp412_reload_l", Frames = 100, Add = 2.400, Time = 3.333, Anim = "Reload", Marks = {{0, "mwc_iw5.nt.weap_mp412_lift_plr"}, {18, "mwc_iw5.nt.weap_mp412_chamber_open_plr"}, {31, "mwc_iw5.nt.weap_coltanaconda_clipout_plr"}, {58, "mwc_iw5.nt.weap_mp412_clipin_plr"}, {85, "mwc_iw5.nt.weap_mp412_chamber_close_plr"}}},
        {Clip = "viewmodel_mp412_reload_l", Frames = 100, Add = 2.400, Time = 3.333, Anim = "Reload_Empty", Marks = {{0, "mwc_iw5.nt.weap_mp412_lift_plr"}, {18, "mwc_iw5.nt.weap_mp412_chamber_open_plr"}, {31, "mwc_iw5.nt.weap_coltanaconda_clipout_plr"}, {58, "mwc_iw5.nt.weap_mp412_clipin_plr"}, {85, "mwc_iw5.nt.weap_mp412_chamber_close_plr"}}}
    },
    Shared = {
        ["viewmodel_mp412_pullout_r"] = "viewmodel_mp412_pullout_l",
        ["viewmodel_mp412_putaway_r"] = "viewmodel_mp412_putaway_l",
        ["viewmodel_mp412_sprint_in_r"] = "viewmodel_mp412_sprint_in_l",
        ["viewmodel_mp412_sprint_loop_r"] = "viewmodel_mp412_sprint_loop_l",
        ["viewmodel_mp412_sprint_out_r"] = "viewmodel_mp412_sprint_out_l"
    }
}
