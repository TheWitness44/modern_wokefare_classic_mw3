AddCSLuaFile()

-- MW3's Desert Eagle (MW3) (iw5_deserteagle_mp) animations (regular + native MW3 Akimbo).
local FRAMES = {
    ["tactical_fire"] = 16,
    ["tactical_fire_ads"] = 16,
    ["tactical_idle"] = 301,
    ["tactical_melee"] = 17,
    ["tactical_pullout"] = 30,
    ["tactical_putaway"] = 34,
    ["tactical_reload"] = 59,
    ["tactical_reload_empty"] = 63,
    ["tactical_sprint_in"] = 11,
    ["tactical_sprint_loop"] = 31,
    ["tactical_sprint_out"] = 11,
    ["viewmodel_desert_eagle_ads_fire"] = 15,
    ["viewmodel_desert_eagle_fire"] = 15,
    ["viewmodel_desert_eagle_fire_l"] = 15,
    ["viewmodel_desert_eagle_fire_r"] = 15,
    ["viewmodel_desert_eagle_idle"] = 200,
    ["viewmodel_desert_eagle_idle_l"] = 200,
    ["viewmodel_desert_eagle_idle_r"] = 200,
    ["viewmodel_desert_eagle_pullout"] = 29,
    ["viewmodel_desert_eagle_pullout_l"] = 29,
    ["viewmodel_desert_eagle_pullout_r"] = 29,
    ["viewmodel_desert_eagle_putaway"] = 33,
    ["viewmodel_desert_eagle_putaway_l"] = 33,
    ["viewmodel_desert_eagle_putaway_r"] = 33,
    ["viewmodel_desert_eagle_reload"] = 58,
    ["viewmodel_desert_eagle_reload_empty"] = 62,
    ["viewmodel_desert_eagle_reload_empty_l"] = 62,
    ["viewmodel_desert_eagle_reload_empty_r"] = 62,
    ["viewmodel_desert_eagle_reload_l"] = 58,
    ["viewmodel_desert_eagle_reload_r"] = 58,
    ["viewmodel_desert_eagle_sprint_in"] = 10,
    ["viewmodel_desert_eagle_sprint_in_l"] = 5,
    ["viewmodel_desert_eagle_sprint_in_r"] = 5,
    ["viewmodel_desert_eagle_sprint_loop"] = 30,
    ["viewmodel_desert_eagle_sprint_loop_l"] = 19,
    ["viewmodel_desert_eagle_sprint_loop_r"] = 19,
    ["viewmodel_desert_eagle_sprint_out"] = 10,
    ["viewmodel_desert_eagle_sprint_out_l"] = 7,
    ["viewmodel_desert_eagle_sprint_out_r"] = 7
}

local TIMERS = {
    pullout = 0.550, pullout_quick = 0.250,
    putaway = 0.450, putaway_quick = 0.250,
    reload = 1.960, reload_empty = 2.100, add = 1.430, add_empty = 1.430,
    sprint_in = 0.250, sprint_loop = 0.550, sprint_out = 0.300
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
    Idle = {Sequences = {"viewmodel_desert_eagle_idle"}, Fps = 30},
    Inspect = {Sequences = {"viewmodel_desert_eagle_idle"}, Fps = 30, Length = 1},
    Draw = clip("viewmodel_desert_eagle_pullout", TIMERS.pullout, RAISE),
    Equip = clip("viewmodel_desert_eagle_pullout", TIMERS.pullout, RAISE),
    Draw_Quick = clip("viewmodel_desert_eagle_pullout", TIMERS.pullout_quick, RAISE),
    Holster = clip("viewmodel_desert_eagle_putaway", TIMERS.putaway),
    Holster_Quick = clip("viewmodel_desert_eagle_putaway", TIMERS.putaway_quick),
    Fire = clip("viewmodel_desert_eagle_fire", nil, {{0, muzzleFlash}, {0, eject}}),
    Fire_Ads = clip("viewmodel_desert_eagle_ads_fire", nil, {{0, muzzleFlash}, {0, eject}}),
    Reload = reload("viewmodel_desert_eagle_reload", TIMERS.reload, TIMERS.add, {{0, snd("mwc_iw5.nt.weap_de50_clift_plr")}, {10, snd("mwc_iw5.nt.weap_de50_clipout_plr")}, {39, snd("mwc_iw5.nt.weap_de50_clipin_plr")}}),
    Reload_Empty = reload("viewmodel_desert_eagle_reload_empty", TIMERS.reload_empty, TIMERS.add_empty, {{0, snd("mwc_iw5.nt.weap_de50_clift_plr")}, {10, snd("mwc_iw5.nt.weap_de50_clipout_plr")}, {39, snd("mwc_iw5.nt.weap_de50_clipin_plr")}, {47, snd("mwc_iw5.nt.weap_de50_chamber_plr")}}),
    Sprint_In = clip("viewmodel_desert_eagle_sprint_in", TIMERS.sprint_in),
    Sprint_Loop = clip("viewmodel_desert_eagle_sprint_loop", TIMERS.sprint_loop),
    Sprint_Out = clip("viewmodel_desert_eagle_sprint_out", TIMERS.sprint_out)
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
    Reload = reload("tactical_reload", TIMERS.reload, TIMERS.add, {{0, snd("mwc_iw5.nt.weap_de50_clift_plr")}, {10, snd("mwc_iw5.nt.weap_de50_clipout_plr")}, {39, snd("mwc_iw5.nt.weap_de50_clipin_plr")}}),
    Reload_Empty = reload("tactical_reload_empty", TIMERS.reload_empty, TIMERS.add_empty, {{0, snd("mwc_iw5.nt.weap_de50_clift_plr")}, {10, snd("mwc_iw5.nt.weap_de50_clipout_plr")}, {39, snd("mwc_iw5.nt.weap_de50_clipin_plr")}, {47, snd("mwc_iw5.nt.weap_de50_chamber_plr")}}),
    Sprint_In = clip("tactical_sprint_in", TIMERS.sprint_in),
    Sprint_Loop = clip("tactical_sprint_loop", TIMERS.sprint_loop),
    Sprint_Out = clip("tactical_sprint_out", TIMERS.sprint_out),
    Melee_Own = clip("tactical_melee", 0.529)
})

SWEP.GhostsAnimationSets.iw4_akimbo = finish({
    Idle = {Sequences = {"viewmodel_desert_eagle_idle_r"}, Fps = 30},
    Inspect = {Sequences = {"viewmodel_desert_eagle_idle_r"}, Fps = 30, Length = 1},
    Draw = clip("viewmodel_desert_eagle_pullout_r", TIMERS.pullout, RAISE),
    Equip = clip("viewmodel_desert_eagle_pullout_r", TIMERS.pullout, RAISE),
    Draw_Quick = clip("viewmodel_desert_eagle_pullout_r", TIMERS.pullout_quick, RAISE),
    Holster = clip("viewmodel_desert_eagle_putaway_r", TIMERS.putaway),
    Holster_Quick = clip("viewmodel_desert_eagle_putaway_r", TIMERS.putaway_quick),
    Fire = clip("viewmodel_desert_eagle_fire_r", nil, {{0, muzzleFlash}, {0, eject}}),
    Fire_Ads = clip("viewmodel_desert_eagle_fire_r", nil, {{0, muzzleFlash}, {0, eject}}),
    Reload = reload("viewmodel_desert_eagle_reload_r", 1.933, 1.392, {{0, snd("mwc_iw5.nt.weap_de50_clift_plr")}, {10, snd("mwc_iw5.nt.weap_de50_clipout_plr")}, {39, snd("mwc_iw5.nt.weap_de50_clipin_plr")}}),
    Reload_Empty = reload("viewmodel_desert_eagle_reload_empty_r", 2.067, 1.392, {{0, snd("mwc_iw5.nt.weap_de50_clift_plr")}, {10, snd("mwc_iw5.nt.weap_de50_clipout_plr")}, {39, snd("mwc_iw5.nt.weap_de50_clipin_plr")}, {48, snd("mwc_iw5.nt.weap_de50_chamber_plr")}}),
    Sprint_In = clip("viewmodel_desert_eagle_sprint_in_r", TIMERS.sprint_in),
    Sprint_Loop = clip("viewmodel_desert_eagle_sprint_loop_r", TIMERS.sprint_loop),
    Sprint_Out = clip("viewmodel_desert_eagle_sprint_out_r", TIMERS.sprint_out)
})

SWEP.AkimboLeft = {
    Fire = "viewmodel_desert_eagle_fire_l",
    Idle = "viewmodel_desert_eagle_idle_l",
    Reloads = {
        {Clip = "viewmodel_desert_eagle_reload_l", Frames = 58, Add = 1.392, Time = 1.933, Anim = "Reload", Marks = {{0, "mwc_iw5.nt.weap_de50_clift_plr"}, {10, "mwc_iw5.nt.weap_de50_clipout_plr"}, {39, "mwc_iw5.nt.weap_de50_clipin_plr"}}},
        {Clip = "viewmodel_desert_eagle_reload_empty_l", Frames = 62, Add = 1.392, Time = 2.067, Anim = "Reload_Empty", Marks = {{0, "mwc_iw5.nt.weap_de50_clift_plr"}, {10, "mwc_iw5.nt.weap_de50_clipout_plr"}, {39, "mwc_iw5.nt.weap_de50_clipin_plr"}, {48, "mwc_iw5.nt.weap_de50_chamber_plr"}}}
    },
    Shared = {
        ["viewmodel_desert_eagle_pullout_r"] = "viewmodel_desert_eagle_pullout_l",
        ["viewmodel_desert_eagle_putaway_r"] = "viewmodel_desert_eagle_putaway_l",
        ["viewmodel_desert_eagle_sprint_in_r"] = "viewmodel_desert_eagle_sprint_in_l",
        ["viewmodel_desert_eagle_sprint_loop_r"] = "viewmodel_desert_eagle_sprint_loop_l",
        ["viewmodel_desert_eagle_sprint_out_r"] = "viewmodel_desert_eagle_sprint_out_l"
    }
}
