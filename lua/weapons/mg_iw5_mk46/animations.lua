AddCSLuaFile()

-- Authentic MW3 (IW5) animations for MK46 (MW3) (19 compiled sequences).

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
    Idle = still("viewmodel_mk46_idle", 1),
    Inspect = still("viewmodel_mk46_idle", 1),
    Equip = clip("viewmodel_mk46_pullout", 1.4, {{Time = 0, Callback = snd("raise")}, {Time = 0, Callback = snd("raise_layer")}}),
    Draw = clip("viewmodel_mk46_pullout", 1.25, {{Time = 0, Callback = snd("raise")}, {Time = 0, Callback = snd("raise_layer")}}),
    Draw_Quick = clip("viewmodel_mk46_pullout", 0.95, {{Time = 0, Callback = snd("raise")}, {Time = 0, Callback = snd("raise_layer")}}),
    Holster = clip("viewmodel_mk46_putaway", 0.6, nil),
    Holster_Quick = clip("viewmodel_mk46_putaway", 0.4, nil),
    Fire = fire("viewmodel_mk46_fire", 0.3333),
    Fire_Ads = fire("viewmodel_mk46_ads_fire", 0.3333),
    Fire_Last = fire("viewmodel_mk46_fire", 0.3333),
    Reload = reload("viewmodel_mk46_reload_empty", 8.67, {{Time = 0 / 30, Callback = nt("mwc_iw5.nt.weap_mk46_lift_plr")}, {Time = 30 / 30, Callback = nt("mwc_iw5.nt.weap_mk46_open_plr")}, {Time = 57 / 30, Callback = nt("mwc_iw5.nt.weap_mk46_clipout_plr")}, {Time = 125 / 30, Callback = nt("mwc_iw5.nt.weap_mk46_clipin_plr")}, {Time = 144 / 30, Callback = nt("mwc_iw5.nt.weap_mk46_bullets_plr")}, {Time = 179 / 30, Callback = nt("mwc_iw5.nt.weap_mk46_close_plr")}, {Time = 201 / 30, Callback = nt("mwc_iw5.nt.weap_mk46_chamber_plr")}}, 6.1),
    Reload_Empty = reload("viewmodel_mk46_reload_empty", 8.67, {{Time = 0 / 30, Callback = nt("mwc_iw5.nt.weap_mk46_lift_plr")}, {Time = 30 / 30, Callback = nt("mwc_iw5.nt.weap_mk46_open_plr")}, {Time = 57 / 30, Callback = nt("mwc_iw5.nt.weap_mk46_clipout_plr")}, {Time = 125 / 30, Callback = nt("mwc_iw5.nt.weap_mk46_clipin_plr")}, {Time = 144 / 30, Callback = nt("mwc_iw5.nt.weap_mk46_bullets_plr")}, {Time = 179 / 30, Callback = nt("mwc_iw5.nt.weap_mk46_close_plr")}, {Time = 201 / 30, Callback = nt("mwc_iw5.nt.weap_mk46_chamber_plr")}}, 6.1),
    Sprint_In = clip("viewmodel_mk46_sprint_in", 0.2333),
    Sprint_Loop = clip("viewmodel_mk46_sprint_loop", 0.5667),
    Sprint_Out = clip("viewmodel_mk46_sprint_out", 0.3333),
    Super_Sprint_In = {Base = "Sprint_In"},
    Super_Sprint_Loop = {Base = "Sprint_Loop"},
    Super_Sprint_Out = {Base = "Sprint_Out"},
    Ads_In = hold(0.4),
    Ads_Out = hold(0.4),
    Jog_Out = hold(1),
    Jump = hold(1),
    Land = hold(1),
    Firemode_Auto = hold(0.4),
    Firemode_Semi = hold(0.4),
    Hybrid_Scope_Up = clip("viewmodel_mk46_hybrid_scope_up", 1.4667, {{Time = 0 / 30, Callback = nt("mwc_iw5.nt.weap_hybrid_flip_scope_lift_plr")}, {Time = 20 / 30, Callback = nt("mwc_iw5.nt.weap_hybrid_flip_scope_on_plr")}}),
    Hybrid_Scope_Down = clip("viewmodel_mk46_hybrid_scope_down", 1.1, {{Time = 0 / 30, Callback = nt("mwc_iw5.nt.weap_hybrid_flip_scope_lift_plr")}, {Time = 11 / 30, Callback = nt("mwc_iw5.nt.weap_hybrid_flip_scope_off_plr")}}),
    Hamr_Switch_On = clip("viewmodel_mk46_hamr_reflex_switch_on", 1.3, {{Time = 0 / 30, Callback = nt("mwc_iw5.nt.weap_hybrid_scope_lift_plr")}, {Time = 12 / 30, Callback = nt("mwc_iw5.nt.weap_hybrid_scope_on_plr")}}),
    Hamr_Switch_Off = clip("viewmodel_mk46_hamr_reflex_switch_off", 1.3, {{Time = 0 / 30, Callback = nt("mwc_iw5.nt.weap_hybrid_scope_lift_plr")}, {Time = 12 / 30, Callback = nt("mwc_iw5.nt.weap_hybrid_scope_off_plr")}})

}

local gripSet = {
    Idle = still("viewmodel_mk46_grip_idle", 1),
    Inspect = still("viewmodel_mk46_grip_idle", 1),
    Equip = clip("viewmodel_mk46_grip_pullout", 1.4, {{Time = 0, Callback = snd("raise")}, {Time = 0, Callback = snd("raise_layer")}}),
    Draw = clip("viewmodel_mk46_grip_pullout", 1.25, {{Time = 0, Callback = snd("raise")}, {Time = 0, Callback = snd("raise_layer")}}),
    Draw_Quick = clip("viewmodel_mk46_grip_pullout", 0.95, {{Time = 0, Callback = snd("raise")}, {Time = 0, Callback = snd("raise_layer")}}),
    Holster = clip("viewmodel_mk46_grip_putaway", 0.6, nil),
    Holster_Quick = clip("viewmodel_mk46_grip_putaway", 0.4, nil),
    Fire = fire("viewmodel_mk46_grip_fire", 0.3333),
    Fire_Ads = fire("viewmodel_mk46_grip_ads_fire", 0.3333),
    Fire_Last = fire("viewmodel_mk46_grip_fire", 0.3333),
    Reload = reload("viewmodel_mk46_grip_reload_empty", 8.67, {{Time = 0 / 30, Callback = nt("mwc_iw5.nt.weap_mk46_lift_plr")}, {Time = 30 / 30, Callback = nt("mwc_iw5.nt.weap_mk46_open_plr")}, {Time = 57 / 30, Callback = nt("mwc_iw5.nt.weap_mk46_clipout_plr")}, {Time = 125 / 30, Callback = nt("mwc_iw5.nt.weap_mk46_clipin_plr")}, {Time = 144 / 30, Callback = nt("mwc_iw5.nt.weap_mk46_bullets_plr")}, {Time = 181 / 30, Callback = nt("mwc_iw5.nt.weap_mk46_close_plr")}, {Time = 201 / 30, Callback = nt("mwc_iw5.nt.weap_mk46_chamber_plr")}}, 6.1),
    Reload_Empty = reload("viewmodel_mk46_grip_reload_empty", 8.67, {{Time = 0 / 30, Callback = nt("mwc_iw5.nt.weap_mk46_lift_plr")}, {Time = 30 / 30, Callback = nt("mwc_iw5.nt.weap_mk46_open_plr")}, {Time = 57 / 30, Callback = nt("mwc_iw5.nt.weap_mk46_clipout_plr")}, {Time = 125 / 30, Callback = nt("mwc_iw5.nt.weap_mk46_clipin_plr")}, {Time = 144 / 30, Callback = nt("mwc_iw5.nt.weap_mk46_bullets_plr")}, {Time = 181 / 30, Callback = nt("mwc_iw5.nt.weap_mk46_close_plr")}, {Time = 201 / 30, Callback = nt("mwc_iw5.nt.weap_mk46_chamber_plr")}}, 6.1),
    Sprint_In = clip("viewmodel_mk46_grip_sprint_in", 0.2333),
    Sprint_Loop = clip("viewmodel_mk46_grip_sprint_loop", 0.5667),
    Sprint_Out = clip("viewmodel_mk46_grip_sprint_out", 0.3333),
    Super_Sprint_In = {Base = "Sprint_In"},
    Super_Sprint_Loop = {Base = "Sprint_Loop"},
    Super_Sprint_Out = {Base = "Sprint_Out"},
    Ads_In = hold(0.4),
    Ads_Out = hold(0.4),
    Jog_Out = hold(1),
    Jump = hold(1),
    Land = hold(1),
    Firemode_Auto = hold(0.4),
    Firemode_Semi = hold(0.4),
    Hybrid_Scope_Up = clip("viewmodel_mk46_grip_hybrid_scope_up", 1.4667, {{Time = 0 / 30, Callback = nt("mwc_iw5.nt.weap_hybrid_flip_scope_lift_plr")}, {Time = 20 / 30, Callback = nt("mwc_iw5.nt.weap_hybrid_flip_scope_on_plr")}}),
    Hybrid_Scope_Down = clip("viewmodel_mk46_grip_hybrid_scope_down", 1.1, {{Time = 0 / 30, Callback = nt("mwc_iw5.nt.weap_hybrid_flip_scope_lift_plr")}, {Time = 11 / 30, Callback = nt("mwc_iw5.nt.weap_hybrid_flip_scope_off_plr")}}),
    Hamr_Switch_On = clip("viewmodel_mk46_grip_hamr_reflex_switch_on", 1.3, {{Time = 0 / 30, Callback = nt("mwc_iw5.nt.weap_hybrid_scope_lift_plr")}, {Time = 12 / 30, Callback = nt("mwc_iw5.nt.weap_hybrid_scope_on_plr")}}),
    Hamr_Switch_Off = clip("viewmodel_mk46_grip_hamr_reflex_switch_off", 1.3, {{Time = 0 / 30, Callback = nt("mwc_iw5.nt.weap_hybrid_scope_lift_plr")}, {Time = 12 / 30, Callback = nt("mwc_iw5.nt.weap_hybrid_scope_off_plr")}})

}

SWEP.GhostsAnimationSets = {grip = gripSet}
