AddCSLuaFile()

-- Authentic MW3 (IW5) animations for P90 (MW3) (16 compiled sequences).

local function snd(name)
    return function(self) self:DoSound(Sound("mwc_iw5." .. name)) end
end

local function nt(alias)
    return function(self) self:DoSound(Sound(alias)) end
end

local function clip(seq, length, events)
    return {Sequences = {seq}, Fps = 30, Length = length, Events = events}
end

local function still(seq, length)
    return {Sequences = {seq}, Fps = 30, Length = length}
end

local function hold(length, events)
    return {Base = "Idle", Fps = 30, Length = length, Events = events}
end

local function fire(seq, length)
    return clip(seq, length, {{Time = 0, Callback = function(self)
        self:DoParticle("MuzzleFlash", "muzzle")
        self:DoEjection("eject")
    end}})
end

local function reload(seq, length, events, magTime)
    local anim = clip(seq, length, events)
    anim.MagLength = magTime
    return anim
end

SWEP.Animations = {
    Idle = still("viewmodel_p90_idle", 1),
    Inspect = still("viewmodel_p90_idle", 1),
    Equip = clip("viewmodel_p90_first_time_pullout", 1.1667, {{Time = 0, Callback = snd("raise")}, {Time = 0, Callback = snd("raise_layer")}, {Time = 0 / 30, Callback = nt("mwc_iw5.nt.weap_p90_first_lift_plr")}, {Time = 14 / 30, Callback = nt("mwc_iw5.nt.weap_p90_first_chamber_plr")}}),
    Draw = clip("viewmodel_p90_pullout", 0.76, {{Time = 0, Callback = snd("raise")}, {Time = 0, Callback = snd("raise_layer")}}),
    Draw_Quick = clip("viewmodel_p90_pullout", 0.75, {{Time = 0, Callback = snd("raise")}, {Time = 0, Callback = snd("raise_layer")}}),
    Holster = clip("viewmodel_p90_putaway", 0.8, nil),
    Holster_Quick = clip("viewmodel_p90_quick_putaway", 0.25, nil),
    Fire = fire("viewmodel_p90_fire", 0.2),
    Fire_Ads = fire("viewmodel_p90_ads_fire", 0.2),
    Fire_Last = fire("viewmodel_p90_fire", 0.2),
    Reload = reload("viewmodel_p90_reload", 2.76, {{Time = 0 / 30, Callback = nt("mwc_iw5.nt.weap_p90_lift_plr")}, {Time = 14 / 30, Callback = nt("mwc_iw5.nt.weap_p90_clipout_plr")}, {Time = 52 / 30, Callback = nt("mwc_iw5.nt.weap_p90_clipin_plr")}, {Time = 67 / 30, Callback = nt("mwc_iw5.nt.weap_p90_hit_plr")}}, 1.77),
    Reload_Empty = reload("viewmodel_p90_reload_empty", 3.5, {{Time = 0 / 30, Callback = nt("mwc_iw5.nt.weap_p90_lift_plr")}, {Time = 14 / 30, Callback = nt("mwc_iw5.nt.weap_p90_clipout_plr")}, {Time = 51 / 30, Callback = nt("mwc_iw5.nt.weap_p90_clipin_plr")}, {Time = 67 / 30, Callback = nt("mwc_iw5.nt.weap_p90_hit_plr")}, {Time = 90 / 30, Callback = nt("mwc_iw5.nt.weap_p90_chamber_plr")}}, 1.77),
    Sprint_In = clip("viewmodel_p90_sprint_in", 0.2333),
    Sprint_Loop = clip("viewmodel_p90_sprint_loop", 0.5667),
    Sprint_Out = clip("viewmodel_p90_sprint_out", 0.3333),
    Super_Sprint_In = {Base = "Sprint_In"},
    Super_Sprint_Loop = {Base = "Sprint_Loop"},
    Super_Sprint_Out = {Base = "Sprint_Out"},
    Ads_In = hold(0.2),
    Ads_Out = hold(0.2),
    Jog_Out = hold(1),
    Jump = hold(1),
    Land = hold(1),
    Firemode_Auto = hold(0.4),
    Firemode_Semi = hold(0.4)
}
SWEP.Animations.Hamr_Switch_On = clip("viewmodel_p90_hamr_reflex_switch_on", 1.3, {{Time = 0 / 30, Callback = nt("mwc_iw5.nt.weap_hybrid_scope_lift_plr")}, {Time = 13 / 30, Callback = nt("mwc_iw5.nt.weap_hybrid_scope_on_plr")}})
SWEP.Animations.Hamr_Switch_Off = clip("viewmodel_p90_hamr_reflex_switch_off", 1.3, {{Time = 0 / 30, Callback = nt("mwc_iw5.nt.weap_hybrid_scope_lift_plr")}, {Time = 13 / 30, Callback = nt("mwc_iw5.nt.weap_hybrid_scope_off_plr")}})
SWEP.Animations.Hybrid_Scope_Up = clip("viewmodel_p90_hybrid_scope_up", 1.4667, {{Time = 0 / 30, Callback = nt("mwc_iw5.nt.weap_hybrid_flip_scope_lift_plr")}, {Time = 20 / 30, Callback = nt("mwc_iw5.nt.weap_hybrid_flip_scope_on_plr")}})
SWEP.Animations.Hybrid_Scope_Down = clip("viewmodel_p90_hybrid_scope_down", 1.1, {{Time = 0 / 30, Callback = nt("mwc_iw5.nt.weap_hybrid_flip_scope_lift_plr")}, {Time = 11 / 30, Callback = nt("mwc_iw5.nt.weap_hybrid_flip_scope_off_plr")}})

-- === Akimbo Animation Set ===
local function akClip(seq, frames, length, events)
    local natural = frames / 30
    return {Sequences = {seq}, Fps = 30 * natural / (length or natural), Length = natural, Events = events}
end

local function akReload(seq, frames, length, events, magTime)
    local anim = akClip(seq, frames, length, events)
    anim.MagLength = math.min(length, magTime > 0 and magTime or length) * anim.Fps / 30
    return anim
end

local akimboSet = {
    Idle = still("akimbo_r_idle", 1),
    Inspect = still("akimbo_r_idle", 1),
    Equip = akClip("akimbo_r_pullout", 25, 0.75, {{Time = 0, Callback = snd("raise")}, {Time = 0, Callback = snd("raise_layer")}}),
    Draw = akClip("akimbo_r_pullout", 25, 0.75, {{Time = 0, Callback = snd("raise")}, {Time = 0, Callback = snd("raise_layer")}}),
    Draw_Quick = akClip("akimbo_r_pullout", 25, 0.55, {{Time = 0, Callback = snd("raise")}, {Time = 0, Callback = snd("raise_layer")}}),
    Holster = akClip("akimbo_r_putaway", 23, 0.55),
    Holster_Quick = akClip("akimbo_r_putaway", 23, 0.25),
    Fire = fire("akimbo_r_fire", 0.2),
    Fire_Ads = fire("akimbo_r_fire", 0.2),
    Fire_Last = fire("akimbo_r_fire", 0.2),
    Reload = akReload("akimbo_r_reload", 93, 2.76, {{Time = 0, Callback = nt("mwc_iw5.nt.weap_p90_lift_plr")}, {Time = 25 / 30, Callback = nt("mwc_iw5.nt.weap_p90_clipout_plr")}, {Time = 52 / 30, Callback = nt("mwc_iw5.nt.weap_p90_clipin_plr")}}, 1.77),
    Reload_Empty = akReload("akimbo_r_reload_empty", 109, 3.5, {{Time = 0, Callback = nt("mwc_iw5.nt.weap_p90_lift_plr")}, {Time = 35 / 30, Callback = nt("mwc_iw5.nt.weap_p90_clipout_plr")}, {Time = 51 / 30, Callback = nt("mwc_iw5.nt.weap_p90_clipin_plr")}, {Time = 80 / 30, Callback = nt("mwc_iw5.nt.weap_p90_chamber_plr")}}, 1.77),
    Sprint_In = akClip("akimbo_r_sprint_in", 10, 0.3),
    Sprint_Loop = akClip("akimbo_r_sprint_loop", 30, 0.699),
    Sprint_Out = akClip("akimbo_r_sprint_out", 10, 0.3),
    Super_Sprint_In = {Base = "Sprint_In"},
    Super_Sprint_Loop = {Base = "Sprint_Loop"},
    Super_Sprint_Out = {Base = "Sprint_Out"},
    Ads_In = hold(0.2),
    Ads_Out = hold(0.2),
    Jog_Out = hold(1),
    Jump = hold(1),
    Land = hold(1),
    Firemode_Auto = hold(0.4),
    Firemode_Semi = hold(0.4)
}
akimboSet.Sprint_Loop.NextSequence = "Sprint_Loop"
for _, k in ipairs({"Draw", "Equip", "Draw_Quick", "Fire", "Fire_Ads", "Fire_Last", "Reload", "Reload_Empty", "Sprint_Out"}) do
    if akimboSet[k] then akimboSet[k].NextSequence = "Idle" end
end

SWEP.GhostsAnimationSets = SWEP.GhostsAnimationSets or {}
SWEP.GhostsAnimationSets.iw4_akimbo = akimboSet

SWEP.AkimboLeft = {
    Fire = "akimbo_l_fire",
    Idle = "akimbo_l_idle",
    Reloads = {
        {Clip = "akimbo_l_reload", Frames = 93, Add = 1.77, Time = 2.76, Anim = "Reload", Marks = {{0, "mwc_iw5.nt.weap_p90_lift_plr"}, {25, "mwc_iw5.nt.weap_p90_clipout_plr"}, {52, "mwc_iw5.nt.weap_p90_clipin_plr"}}},
        {Clip = "akimbo_l_reload_empty", Frames = 109, Add = 1.77, Time = 3.5, Anim = "Reload_Empty", Marks = {{0, "mwc_iw5.nt.weap_p90_lift_plr"}, {35, "mwc_iw5.nt.weap_p90_clipout_plr"}, {51, "mwc_iw5.nt.weap_p90_clipin_plr"}, {80, "mwc_iw5.nt.weap_p90_chamber_plr"}}}
    },
    Shared = {
        akimbo_r_pullout = "akimbo_l_pullout",
        akimbo_r_putaway = "akimbo_l_putaway",
        akimbo_r_sprint_in = "akimbo_l_sprint_in",
        akimbo_r_sprint_loop = "akimbo_l_sprint_loop",
        akimbo_r_sprint_out = "akimbo_l_sprint_out"
    }
}
