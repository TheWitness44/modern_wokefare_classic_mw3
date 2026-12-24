AddCSLuaFile()

-- Authentic MW3 (IW5) animations for L86 LSW (MW3) (21 compiled sequences).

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
    Idle = still("viewmodel_sa80lmg_idle", 1),
    Inspect = still("viewmodel_sa80lmg_idle", 1),
    Equip = clip("viewmodel_sa80lmg_first_time_pullout", 1.4667, {{Time = 0, Callback = snd("raise")}, {Time = 0, Callback = snd("raise_layer")}, {Time = 0 / 30, Callback = nt("mwc_iw5.nt.weap_sa80_lift_plr")}, {Time = 18 / 30, Callback = nt("mwc_iw5.nt.weap_sa80_chamber_plr")}}),
    Draw = clip("viewmodel_sa80lmg_pullout", 1.03, {{Time = 0, Callback = snd("raise")}, {Time = 0, Callback = snd("raise_layer")}}),
    Draw_Quick = clip("viewmodel_sa80lmg_pullout", 0.75, {{Time = 0, Callback = snd("raise")}, {Time = 0, Callback = snd("raise_layer")}}),
    Holster = clip("viewmodel_sa80lmg_putaway", 0.75, nil),
    Holster_Quick = clip("viewmodel_sa80lmg_putaway", 0.25, nil),
    Fire = fire("viewmodel_sa80lmg_fire", 0.5333),
    Fire_Ads = fire("viewmodel_sa80lmg_fire_ads", 0.5333),
    Fire_Last = fire("viewmodel_sa80lmg_fire", 0.5333),
    Reload = reload("viewmodel_sa80lmg_reload_empty", 3.76, {{Time = 0 / 30, Callback = nt("mwc_iw5.nt.weap_sa80_lift_plr")}, {Time = 19 / 30, Callback = nt("mwc_iw5.nt.weap_sa80_clipout_plr")}, {Time = 66 / 30, Callback = nt("mwc_iw5.nt.weap_sa80_clipin_plr")}, {Time = 75 / 30, Callback = nt("mwc_iw5.nt.weap_sa80_hit_plr")}, {Time = 86 / 30, Callback = nt("mwc_iw5.nt.weap_sa80_chamber_plr")}}, 3.0),
    Reload_Empty = reload("viewmodel_sa80lmg_reload_empty", 3.76, {{Time = 0 / 30, Callback = nt("mwc_iw5.nt.weap_sa80_lift_plr")}, {Time = 19 / 30, Callback = nt("mwc_iw5.nt.weap_sa80_clipout_plr")}, {Time = 66 / 30, Callback = nt("mwc_iw5.nt.weap_sa80_clipin_plr")}, {Time = 75 / 30, Callback = nt("mwc_iw5.nt.weap_sa80_hit_plr")}, {Time = 86 / 30, Callback = nt("mwc_iw5.nt.weap_sa80_chamber_plr")}}, 3.0),
    Sprint_In = clip("viewmodel_sa80lmg_sprint_in", 0.2333),
    Sprint_Loop = clip("viewmodel_sa80lmg_sprint_loop", 0.5667),
    Sprint_Out = clip("viewmodel_sa80lmg_sprint_out", 0.3333),
    Super_Sprint_In = {Base = "Sprint_In"},
    Super_Sprint_Loop = {Base = "Sprint_Loop"},
    Super_Sprint_Out = {Base = "Sprint_Out"},
    Ads_In = hold(0.38),
    Ads_Out = hold(0.38),
    Jog_Out = hold(1),
    Jump = hold(1),
    Land = hold(1),
    Firemode_Auto = hold(0.4),
    Firemode_Semi = hold(0.4),
    Hybrid_Scope_Up = clip("viewmodel_sa80lmg_hybrid_scope_up", 1.4667, {{Time = 0 / 30, Callback = nt("mwc_iw5.nt.weap_hybrid_flip_scope_lift_plr")}, {Time = 20 / 30, Callback = nt("mwc_iw5.nt.weap_hybrid_flip_scope_on_plr")}}),
    Hybrid_Scope_Down = clip("viewmodel_sa80lmg_hybrid_scope_down", 1.1, {{Time = 0 / 30, Callback = nt("mwc_iw5.nt.weap_hybrid_flip_scope_lift_plr")}, {Time = 11 / 30, Callback = nt("mwc_iw5.nt.weap_hybrid_flip_scope_off_plr")}}),
    Hamr_Switch_On = clip("viewmodel_sa80lmg_hamr_reflex_switch_on", 1.3, {{Time = 0 / 30, Callback = nt("mwc_iw5.nt.weap_hybrid_scope_lift_plr")}, {Time = 12 / 30, Callback = nt("mwc_iw5.nt.weap_hybrid_scope_on_plr")}}),
    Hamr_Switch_Off = clip("viewmodel_sa80lmg_hamr_reflex_switch_off", 1.3, {{Time = 0 / 30, Callback = nt("mwc_iw5.nt.weap_hybrid_scope_lift_plr")}, {Time = 12 / 30, Callback = nt("mwc_iw5.nt.weap_hybrid_scope_off_plr")}})

}

local gripSet = {
    Idle = still("viewmodel_sa80lmg_grip_idle", 1),
    Inspect = still("viewmodel_sa80lmg_grip_idle", 1),
    Equip = clip("viewmodel_sa80lmg_grip_first_time_pullout", 1.4667, {{Time = 0, Callback = snd("raise")}, {Time = 0, Callback = snd("raise_layer")}, {Time = 0 / 30, Callback = nt("mwc_iw5.nt.weap_sa80_lift_plr")}, {Time = 18 / 30, Callback = nt("mwc_iw5.nt.weap_sa80_chamber_plr")}}),
    Draw = clip("viewmodel_sa80lmg_grip_pullout", 1.03, {{Time = 0, Callback = snd("raise")}, {Time = 0, Callback = snd("raise_layer")}}),
    Draw_Quick = clip("viewmodel_sa80lmg_grip_pullout", 0.75, {{Time = 0, Callback = snd("raise")}, {Time = 0, Callback = snd("raise_layer")}}),
    Holster = clip("viewmodel_sa80lmg_grip_putaway", 0.75, nil),
    Holster_Quick = clip("viewmodel_sa80lmg_grip_putaway", 0.25, nil),
    Fire = fire("viewmodel_sa80lmg_grip_fire", 0.5333),
    Fire_Ads = fire("viewmodel_sa80lmg_grip_scope_ads_fire", 0.5333),
    Fire_Last = fire("viewmodel_sa80lmg_grip_fire", 0.5333),
    Reload = reload("viewmodel_sa80lmg_grip_reload_empty", 3.76, {{Time = 0 / 30, Callback = nt("mwc_iw5.nt.weap_sa80_lift_plr")}, {Time = 19 / 30, Callback = nt("mwc_iw5.nt.weap_sa80_clipout_plr")}, {Time = 66 / 30, Callback = nt("mwc_iw5.nt.weap_sa80_clipin_plr")}, {Time = 75 / 30, Callback = nt("mwc_iw5.nt.weap_sa80_hit_plr")}, {Time = 86 / 30, Callback = nt("mwc_iw5.nt.weap_sa80_chamber_plr")}}, 3.0),
    Reload_Empty = reload("viewmodel_sa80lmg_grip_reload_empty", 3.76, {{Time = 0 / 30, Callback = nt("mwc_iw5.nt.weap_sa80_lift_plr")}, {Time = 19 / 30, Callback = nt("mwc_iw5.nt.weap_sa80_clipout_plr")}, {Time = 66 / 30, Callback = nt("mwc_iw5.nt.weap_sa80_clipin_plr")}, {Time = 75 / 30, Callback = nt("mwc_iw5.nt.weap_sa80_hit_plr")}, {Time = 86 / 30, Callback = nt("mwc_iw5.nt.weap_sa80_chamber_plr")}}, 3.0),
    Sprint_In = clip("viewmodel_sa80lmg_grip_sprint_in", 0.2333),
    Sprint_Loop = clip("viewmodel_sa80lmg_grip_sprint_loop", 0.5667),
    Sprint_Out = clip("viewmodel_sa80lmg_grip_sprint_out", 0.3333),
    Super_Sprint_In = {Base = "Sprint_In"},
    Super_Sprint_Loop = {Base = "Sprint_Loop"},
    Super_Sprint_Out = {Base = "Sprint_Out"},
    Ads_In = hold(0.38),
    Ads_Out = hold(0.38),
    Jog_Out = hold(1),
    Jump = hold(1),
    Land = hold(1),
    Firemode_Auto = hold(0.4),
    Firemode_Semi = hold(0.4),
    Hybrid_Scope_Up = clip("viewmodel_sa80lmg_grip_hybrid_scope_up", 1.4667, {{Time = 0 / 30, Callback = nt("mwc_iw5.nt.weap_hybrid_flip_scope_lift_plr")}, {Time = 20 / 30, Callback = nt("mwc_iw5.nt.weap_hybrid_flip_scope_on_plr")}}),
    Hybrid_Scope_Down = clip("viewmodel_sa80lmg_grip_hybrid_scope_down", 1.1, {{Time = 0 / 30, Callback = nt("mwc_iw5.nt.weap_hybrid_flip_scope_lift_plr")}, {Time = 11 / 30, Callback = nt("mwc_iw5.nt.weap_hybrid_flip_scope_off_plr")}}),
    Hamr_Switch_On = clip("viewmodel_sa80lmg_grip_hamr_reflex_switch_on", 1.3, {{Time = 0 / 30, Callback = nt("mwc_iw5.nt.weap_hybrid_scope_lift_plr")}, {Time = 12 / 30, Callback = nt("mwc_iw5.nt.weap_hybrid_scope_on_plr")}}),
    Hamr_Switch_Off = clip("viewmodel_sa80lmg_grip_hamr_reflex_switch_off", 1.3, {{Time = 0 / 30, Callback = nt("mwc_iw5.nt.weap_hybrid_scope_lift_plr")}, {Time = 12 / 30, Callback = nt("mwc_iw5.nt.weap_hybrid_scope_off_plr")}})

}

SWEP.GhostsAnimationSets = {grip = gripSet}
