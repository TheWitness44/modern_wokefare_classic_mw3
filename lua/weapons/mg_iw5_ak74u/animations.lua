AddCSLuaFile()

-- Authentic MW3 Campaign (IW5) animations for AKS-74u (15 compiled sequences).
-- Sound events sit on the exact frames from the Saluki .cast notetracks.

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
    Idle = still("viewmodel_ak74u_idle", 1),
    Inspect = still("viewmodel_ak74u_idle", 1),
    Equip = clip("viewmodel_ak74u_pullout_first", 1.5, {
        {Time = 0, Callback = snd("raise")},
        {Time = 0, Callback = snd("raise_layer")},
        {Time = 16 / 30, Callback = nt("mwc_iw5.nt.weap_ak74u_chamber_plr")}
    }),
    Draw = clip("viewmodel_ak74u_pullout", 0.9667, {
        {Time = 0, Callback = snd("raise")},
        {Time = 0, Callback = snd("raise_layer")},
        {Time = 0, Callback = nt("mwc_iw5.nt.weap_ak74u_lift_plr")}
    }),
    Draw_Quick = clip("viewmodel_ak74u_pullout_quick", 0.8, {
        {Time = 0, Callback = snd("raise")},
        {Time = 0, Callback = snd("raise_layer")}
    }),
    Holster = clip("viewmodel_ak74u_putaway", 0.8333),
    Holster_Quick = clip("viewmodel_ak74u_putaway_quick", 0.2667),
    Fire = fire("viewmodel_ak74u_fire", 0.1667),
    Fire_Ads = fire("viewmodel_ak74u_ads_fire", 0.1667),
    Fire_Last = fire("viewmodel_ak74u_fire", 0.1667),
    Reload = reload("viewmodel_ak74u_reload", 2.7667, {
        {Time = 0, Callback = nt("mwc_iw5.nt.weap_ak74u_lift_plr")},
        {Time = 19 / 30, Callback = nt("mwc_iw5.nt.weap_ak74u_clipout_plr")},
        {Time = 57 / 30, Callback = nt("mwc_iw5.nt.weap_ak74u_clipin_plr")}
    }, 1.9),
    Reload_Empty = reload("viewmodel_ak74u_reload_empty", 3.5333, {
        {Time = 0, Callback = nt("mwc_iw5.nt.weap_ak74u_lift_plr")},
        {Time = 20 / 30, Callback = nt("mwc_iw5.nt.weap_ak74u_clipout_plr")},
        {Time = 56 / 30, Callback = nt("mwc_iw5.nt.weap_ak74u_clipin_plr")},
        {Time = 77 / 30, Callback = nt("mwc_iw5.nt.weap_ak74u_chamber_plr")}
    }, 1.8667),
    Sprint_In = clip("viewmodel_ak74u_sprint_in", 0.2),
    Sprint_Loop = clip("viewmodel_ak74u_sprint_loop", 0.5333),
    Sprint_Out = clip("viewmodel_ak74u_sprint_out", 0.3),
    Super_Sprint_In = {Base = "Sprint_In"},
    Super_Sprint_Loop = {Base = "Sprint_Loop"},
    Super_Sprint_Out = {Base = "Sprint_Out"},
    Ads_In = hold(0.25),
    Ads_Out = hold(0.25),
    Jog_Out = hold(1),
    Jump = hold(1),
    Land = hold(1),
    Firemode_Auto = hold(0.4),
    Firemode_Semi = hold(0.4)
}

SWEP.Animations.Hamr_Switch_On = clip("viewmodel_ak74u_hamr_reflex_switch_on", 1.3, {
    {Time = 0 / 30, Callback = nt("mwc_iw5.nt.weap_hybrid_scope_lift_plr")},
    {Time = 12 / 30, Callback = nt("mwc_iw5.nt.weap_hybrid_scope_on_plr")}
})
SWEP.Animations.Hamr_Switch_Off = clip("viewmodel_ak74u_hamr_reflex_switch_off", 1.3, {
    {Time = 0 / 30, Callback = nt("mwc_iw5.nt.weap_hybrid_scope_lift_plr")},
    {Time = 12 / 30, Callback = nt("mwc_iw5.nt.weap_hybrid_scope_off_plr")}
})

SWEP.Animations.Hybrid_Scope_Up = clip("viewmodel_ak74u_hybrid_scope_up", 1.4667, {
    {Time = 0 / 30, Callback = nt("mwc_iw5.nt.weap_hybrid_flip_scope_lift_plr")},
    {Time = 20 / 30, Callback = nt("mwc_iw5.nt.weap_hybrid_flip_scope_on_plr")}
})
SWEP.Animations.Hybrid_Scope_Down = clip("viewmodel_ak74u_hybrid_scope_down", 1.1, {
    {Time = 0 / 30, Callback = nt("mwc_iw5.nt.weap_hybrid_flip_scope_lift_plr")},
    {Time = 10 / 30, Callback = nt("mwc_iw5.nt.weap_hybrid_flip_scope_off_plr")}
})

-- Akimbo animation set (Skorpion donor with mag flip-out reload)
local akimboRaise = {
    {Time = 0, Callback = snd("raise")},
    {Time = 0, Callback = snd("raise_layer")}
}

SWEP.GhostsAnimationSets = SWEP.GhostsAnimationSets or {}
SWEP.GhostsAnimationSets.iw4_akimbo = {
    Idle = still("viewmodel_ak74u_akimbo_r_idle", 1),
    Inspect = still("viewmodel_ak74u_akimbo_r_idle", 1),
    Equip = clip("viewmodel_ak74u_akimbo_r_pullout", 0.8, akimboRaise),
    Draw = clip("viewmodel_ak74u_akimbo_r_pullout", 0.8, akimboRaise),
    Draw_Quick = clip("viewmodel_ak74u_akimbo_r_pullout", 0.6, akimboRaise),
    Holster = clip("viewmodel_ak74u_akimbo_r_putaway", 0.42),
    Holster_Quick = clip("viewmodel_ak74u_akimbo_r_putaway", 0.35),
    Fire = fire("viewmodel_ak74u_akimbo_r_fire", 0.2),
    Fire_Ads = fire("viewmodel_ak74u_akimbo_r_fire", 0.2),
    Fire_Last = fire("viewmodel_ak74u_akimbo_r_fire", 0.2),
    Reload = reload("viewmodel_ak74u_akimbo_r_reload", 2.867, {
        {Time = 1 / 30, Callback = nt("mwc_iw5.nt.weap_ak74u_lift_plr")},
        {Time = 8 / 30, Callback = nt("mwc_iw5.nt.weap_ak74u_clipout_plr")},
        {Time = 50 / 30, Callback = nt("mwc_iw5.nt.weap_ak74u_clipin_plr")}
    }, 2.064),
    Reload_Empty = reload("viewmodel_ak74u_akimbo_r_reload", 2.867, {
        {Time = 1 / 30, Callback = nt("mwc_iw5.nt.weap_ak74u_lift_plr")},
        {Time = 8 / 30, Callback = nt("mwc_iw5.nt.weap_ak74u_clipout_plr")},
        {Time = 50 / 30, Callback = nt("mwc_iw5.nt.weap_ak74u_clipin_plr")}
    }, 2.064),
    Sprint_In = clip("viewmodel_ak74u_akimbo_r_sprint_in", 0.2),
    Sprint_Loop = clip("viewmodel_ak74u_akimbo_r_sprint_loop", 0.55),
    Sprint_Out = clip("viewmodel_ak74u_akimbo_r_sprint_out", 0.3),
    Super_Sprint_In = {Base = "Sprint_In"},
    Super_Sprint_Loop = {Base = "Sprint_Loop"},
    Super_Sprint_Out = {Base = "Sprint_Out"},
    Ads_In = hold(0.25),
    Ads_Out = hold(0.25),
    Jog_Out = hold(1),
    Jump = hold(1),
    Land = hold(1),
    Firemode_Auto = hold(0.4),
    Firemode_Semi = hold(0.4)
}

SWEP.AkimboLeft = {
    Fire = "viewmodel_ak74u_akimbo_l_fire",
    Idle = "viewmodel_ak74u_akimbo_l_idle",
    Reloads = {
        {Clip = "viewmodel_ak74u_akimbo_l_reload", Frames = 86, Add = 2.064, Time = 2.867, Anim = "Reload", Marks = {{1, "mwc_iw5.nt.weap_ak74u_lift_plr"}, {7, "mwc_iw5.nt.weap_ak74u_clipout_plr"}, {54, "mwc_iw5.nt.weap_ak74u_clipin_plr"}}},
        {Clip = "viewmodel_ak74u_akimbo_l_reload", Frames = 86, Add = 2.064, Time = 2.867, Anim = "Reload_Empty", Marks = {{1, "mwc_iw5.nt.weap_ak74u_lift_plr"}, {7, "mwc_iw5.nt.weap_ak74u_clipout_plr"}, {54, "mwc_iw5.nt.weap_ak74u_clipin_plr"}}}
    },
    Shared = {
        ["viewmodel_ak74u_akimbo_r_pullout"] = "viewmodel_ak74u_akimbo_l_pullout",
        ["viewmodel_ak74u_akimbo_r_putaway"] = "viewmodel_ak74u_akimbo_l_putaway",
        ["viewmodel_ak74u_akimbo_r_sprint_in"] = "viewmodel_ak74u_akimbo_l_sprint_in",
        ["viewmodel_ak74u_akimbo_r_sprint_loop"] = "viewmodel_ak74u_akimbo_l_sprint_loop",
        ["viewmodel_ak74u_akimbo_r_sprint_out"] = "viewmodel_ak74u_akimbo_l_sprint_out"
    }
}
