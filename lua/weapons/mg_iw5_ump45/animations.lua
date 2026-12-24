AddCSLuaFile()

-- Authentic MW3 (IW5) animations for UMP45 (MW3) (12 compiled sequences).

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
    Idle = still("viewmodel_ump45_idle", 1),
    Inspect = still("viewmodel_ump45_idle", 1),
    Equip = clip("viewmodel_ump45_pullout", 0.8667, {{Time = 0, Callback = snd("raise")}, {Time = 0, Callback = snd("raise_layer")}}),
    Draw = clip("viewmodel_ump45_pullout", 0.76, {{Time = 0, Callback = snd("raise")}, {Time = 0, Callback = snd("raise_layer")}}),
    Draw_Quick = clip("viewmodel_ump45_pullout", 0.55, {{Time = 0, Callback = snd("raise")}, {Time = 0, Callback = snd("raise_layer")}}),
    Holster = clip("viewmodel_ump45_putaway", 0.8, nil),
    Holster_Quick = clip("viewmodel_ump45_putaway", 0.25, nil),
    Fire = fire("viewmodel_ump45_fire", 0.5333),
    Fire_Ads = fire("viewmodel_ump45_fire_ads", 0.2),
    Fire_Last = fire("viewmodel_ump45_fire", 0.5333),
    Reload = reload("viewmodel_ump45_reload", 2.5, {{Time = 0 / 30, Callback = nt("mwc_iw5.nt.weap_ump45_lift_plr")}, {Time = 15 / 30, Callback = nt("mwc_iw5.nt.weap_ump45_clipout_plr")}, {Time = 54 / 30, Callback = nt("mwc_iw5.nt.weap_ump45_clipin_plr")}}, 1.8),
    Reload_Empty = reload("viewmodel_ump45_reload_empty", 3.03, {{Time = 0 / 30, Callback = nt("mwc_iw5.nt.weap_ump45_lift_plr")}, {Time = 20 / 30, Callback = nt("mwc_iw5.nt.weap_ump45_clipout_plr")}, {Time = 52 / 30, Callback = nt("mwc_iw5.nt.weap_ump45_clipin_plr")}, {Time = 68 / 30, Callback = nt("mwc_iw5.nt.weap_ump45_chamber_plr")}}, 1.8),
    Sprint_In = clip("viewmodel_ump45_sprint_in", 0.2333),
    Sprint_Loop = clip("viewmodel_ump45_sprint_loop", 0.5667),
    Sprint_Out = clip("viewmodel_ump45_sprint_out", 0.3333),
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
SWEP.Animations.Hamr_Switch_On = clip("viewmodel_ump45_hamr_switch_on", 1.3, {{Time = 0 / 30, Callback = nt("mwc_iw5.nt.weap_hybrid_scope_lift_plr")}, {Time = 14 / 30, Callback = nt("mwc_iw5.nt.weap_hybrid_scope_on_plr")}})
SWEP.Animations.Hamr_Switch_Off = clip("viewmodel_ump45_hamr_switch_off", 1.3, {{Time = 0 / 30, Callback = nt("mwc_iw5.nt.weap_hybrid_scope_lift_plr")}, {Time = 13 / 30, Callback = nt("mwc_iw5.nt.weap_hybrid_scope_off_plr")}})
SWEP.Animations.Hybrid_Scope_Up = clip("viewmodel_ump45_hybrid_scope_up", 1.4667, {{Time = 0 / 30, Callback = nt("mwc_iw5.nt.weap_hybrid_flip_scope_lift_plr")}, {Time = 20 / 30, Callback = nt("mwc_iw5.nt.weap_hybrid_flip_scope_on_plr")}})
SWEP.Animations.Hybrid_Scope_Down = clip("viewmodel_ump45_hybrid_scope_down", 1.1, {{Time = 0 / 30, Callback = nt("mwc_iw5.nt.weap_hybrid_flip_scope_lift_plr")}, {Time = 11 / 30, Callback = nt("mwc_iw5.nt.weap_hybrid_flip_scope_off_plr")}})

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
    Idle = still("viewmodel_ump45_akimbo_r_idle", 1),
    Inspect = still("viewmodel_ump45_akimbo_r_idle", 1),
    Equip = akClip("viewmodel_ump45_akimbo_r_pullout", 19, 0.75, {{Time = 0, Callback = snd("raise")}, {Time = 0, Callback = snd("raise_layer")}}),
    Draw = akClip("viewmodel_ump45_akimbo_r_pullout", 19, 0.75, {{Time = 0, Callback = snd("raise")}, {Time = 0, Callback = snd("raise_layer")}}),
    Draw_Quick = akClip("viewmodel_ump45_akimbo_r_pullout", 19, 0.55, {{Time = 0, Callback = snd("raise")}, {Time = 0, Callback = snd("raise_layer")}}),
    Holster = akClip("viewmodel_ump45_akimbo_r_putaway", 23, 0.55),
    Holster_Quick = akClip("viewmodel_ump45_akimbo_r_putaway", 23, 0.25),
    Fire = fire("viewmodel_ump45_akimbo_r_fire", 0.2),
    Fire_Ads = fire("viewmodel_ump45_akimbo_r_fire", 0.2),
    Fire_Last = fire("viewmodel_ump45_akimbo_r_fire", 0.2),
    Reload = akReload("viewmodel_ump45_akimbo_r_reload", 78, 2.5, {{Time = 0, Callback = nt("mwc_iw5.nt.weap_ump45_lift_plr")}, {Time = 18 / 30, Callback = nt("mwc_iw5.nt.weap_ump45_clipout_plr")}, {Time = 38 / 30, Callback = nt("mwc_iw5.nt.weap_ump45_clipin_plr")}}, 1.8),
    Reload_Empty = akReload("viewmodel_ump45_akimbo_r_reload_empty", 95, 3.03, {{Time = 0, Callback = nt("mwc_iw5.nt.weap_ump45_lift_plr")}, {Time = 18 / 30, Callback = nt("mwc_iw5.nt.weap_ump45_clipout_plr")}, {Time = 40 / 30, Callback = nt("mwc_iw5.nt.weap_ump45_clipin_plr")}, {Time = 64 / 30, Callback = nt("mwc_iw5.nt.weap_ump45_chamber_plr")}}, 1.8),
    Sprint_In = akClip("viewmodel_ump45_akimbo_r_sprint_in", 10, 0.3),
    Sprint_Loop = akClip("viewmodel_ump45_akimbo_r_sprint_loop", 30, 0.699),
    Sprint_Out = akClip("viewmodel_ump45_akimbo_r_sprint_out", 10, 0.3),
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
    Fire = "viewmodel_ump45_akimbo_l_fire",
    Idle = "viewmodel_ump45_akimbo_l_idle",
    Reloads = {
        {Clip = "viewmodel_ump45_akimbo_l_reload", Frames = 78, Add = 1.8, Time = 2.5, Anim = "Reload", Marks = {{0, "mwc_iw5.nt.weap_ump45_lift_plr"}, {18, "mwc_iw5.nt.weap_ump45_clipout_plr"}, {48, "mwc_iw5.nt.weap_ump45_clipin_plr"}}},
        {Clip = "viewmodel_ump45_akimbo_l_reload_empty", Frames = 95, Add = 1.8, Time = 3.03, Anim = "Reload_Empty", Marks = {{0, "mwc_iw5.nt.weap_ump45_lift_plr"}, {18, "mwc_iw5.nt.weap_ump45_clipout_plr"}, {40, "mwc_iw5.nt.weap_ump45_clipin_plr"}, {59, "mwc_iw5.nt.weap_ump45_chamber_plr"}}}
    },
    Shared = {
        viewmodel_ump45_akimbo_r_pullout = "viewmodel_ump45_akimbo_l_pullout",
        viewmodel_ump45_akimbo_r_putaway = "viewmodel_ump45_akimbo_l_putaway",
        viewmodel_ump45_akimbo_r_sprint_in = "viewmodel_ump45_akimbo_l_sprint_in",
        viewmodel_ump45_akimbo_r_sprint_loop = "viewmodel_ump45_akimbo_l_sprint_loop",
        viewmodel_ump45_akimbo_r_sprint_out = "viewmodel_ump45_akimbo_l_sprint_out"
    }
}
