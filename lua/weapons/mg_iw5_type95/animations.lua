AddCSLuaFile()

-- Authentic MW3 (IW5) animations for Type 95 (MW3) (67 compiled sequences).
-- Every sound event sits on the exact frame from the Saluki .cast notetracks; timers come from IW5's WeaponDef.

local function snd(name)
    return function(self) self:DoSound(Sound("mwc_iw5." .. name)) end
end

local function nt(alias)
    return function(self) self:DoSound(Sound(alias)) end
end

local function clip(seq, length, events)
    return {Sequences = {seq}, Fps = 30, Length = length, Events = events}
end

local function scaledClip(seq, natural, target, events)
    return {Sequences = {seq}, Fps = 30 * natural / target, Length = natural, Events = events}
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

local function thenPlay(anim, nxt)
    anim.NextSequence = nxt
    return anim
end

local function sgPump(self)
    if self:HasFlag("UsingUnderbarrel") and self:Clip2() > 0 then
        self:PlayUnderbarrelAnimation("Underbarrel_Rechamber")
    end
end

SWEP.Animations = {
    Idle = still("viewmodel_type95_idle", 1),
    Inspect = still("viewmodel_type95_idle", 1),
    Equip = clip("viewmodel_type95_pullout", 1.0667, {{Time = 0, Callback = snd("raise")}, {Time = 0, Callback = snd("raise_layer")}}),
    Draw = clip("viewmodel_type95_pullout", 0.83, {{Time = 0, Callback = snd("raise")}, {Time = 0, Callback = snd("raise_layer")}}),
    Draw_Quick = clip("viewmodel_type95_pullout", 0.75, {{Time = 0, Callback = snd("raise")}, {Time = 0, Callback = snd("raise_layer")}}),
    Holster = clip("viewmodel_type95_putaway", 0.66, nil),
    Holster_Quick = clip("viewmodel_type95_putaway", 0.25, nil),
    Fire = fire("viewmodel_type95_fire", 0.5333),
    Fire_Ads = fire("viewmodel_type95_fire_ads", 0.2),
    Fire_Last = fire("viewmodel_type95_fire", 0.5333),
    Reload = reload("viewmodel_type95_reload", 2.76, {{Time = 63 / 30, Callback = nt("mwc_iw5.nt.weap_type95_clipin_plr")}, {Time = 22 / 30, Callback = nt("mwc_iw5.nt.weap_type95_clipout_plr")}, {Time = 0 / 30, Callback = nt("mwc_iw5.nt.weap_type95_lift_plr")}}, 2.06),
    Reload_Empty = reload("viewmodel_type95_reload_empty", 3.3, {{Time = 79 / 30, Callback = nt("mwc_iw5.nt.weap_type95_chamber_plr")}, {Time = 64 / 30, Callback = nt("mwc_iw5.nt.weap_type95_clipin_plr")}, {Time = 22 / 30, Callback = nt("mwc_iw5.nt.weap_type95_clipout_plr")}, {Time = 0 / 30, Callback = nt("mwc_iw5.nt.weap_type95_lift_plr")}}, 2.06),
    Sprint_In = clip("viewmodel_type95_sprint_in", 0.2333),
    Sprint_Loop = clip("viewmodel_type95_sprint_loop", 0.5667),
    Sprint_Out = clip("viewmodel_type95_sprint_out", 0.3333),
    Super_Sprint_In = {Base = "Sprint_In"},
    Super_Sprint_Loop = {Base = "Sprint_Loop"},
    Super_Sprint_Out = {Base = "Sprint_Out"},
    Ads_In = hold(0.24),
    Ads_Out = hold(0.24),
    Jog_Out = hold(1),
    Jump = hold(1),
    Land = hold(1),
    Firemode_Auto = hold(0.4),
    Firemode_Semi = hold(0.4)
}

SWEP.Animations.Hybrid_Idle = still("viewmodel_type95_hybrid_idle", 1)
SWEP.Animations.Hybrid_Fire_Ads = fire("viewmodel_type95_hybrid_ads_fire", 0.5333)
SWEP.Animations.Hybrid_Eotech_Fire_Ads = fire("viewmodel_type95_hybrid_eotech_ads_fire", 0.5333)
SWEP.Animations.Hybrid_Scope_Up = clip("viewmodel_type95_hybrid_scope_up", 1.4667, {{Time = 0 / 30, Callback = nt("mwc_iw5.nt.weap_hybrid_flip_scope_lift_plr")}, {Time = 20 / 30, Callback = nt("mwc_iw5.nt.weap_hybrid_flip_scope_on_plr")}})
SWEP.Animations.Hybrid_Scope_Down = clip("viewmodel_type95_hybrid_scope_down", 1.1, {{Time = 0 / 30, Callback = nt("mwc_iw5.nt.weap_hybrid_flip_scope_lift_plr")}, {Time = 12 / 30, Callback = nt("mwc_iw5.nt.weap_hybrid_flip_scope_off_plr")}})
SWEP.Animations.Hamr_Switch_On = clip("viewmodel_type95_hamr_reflex_switch_on", 1.3, {{Time = 0 / 30, Callback = nt("mwc_iw5.nt.weap_hybrid_scope_lift_plr")}, {Time = 12 / 30, Callback = nt("mwc_iw5.nt.weap_hybrid_scope_on_plr")}})
SWEP.Animations.Hamr_Switch_Off = clip("viewmodel_type95_hamr_reflex_switch_off", 1.3, {{Time = 0 / 30, Callback = nt("mwc_iw5.nt.weap_hybrid_scope_lift_plr")}, {Time = 12 / 30, Callback = nt("mwc_iw5.nt.weap_hybrid_scope_off_plr")}})
SWEP.Animations.Hybrid_Scope_Up_HB = clip("viewmodel_type95_hybrid_scope_up_hb", 1.4667, {{Time = 0 / 30, Callback = nt("mwc_iw5.nt.weap_hybrid_flip_scope_lift_plr")}, {Time = 20 / 30, Callback = nt("mwc_iw5.nt.weap_hybrid_flip_scope_on_plr")}})
SWEP.Animations.Hybrid_Scope_Down_HB = clip("viewmodel_type95_hybrid_scope_down_hb", 1.1, {{Time = 0 / 30, Callback = nt("mwc_iw5.nt.weap_hybrid_flip_scope_lift_plr")}, {Time = 12 / 30, Callback = nt("mwc_iw5.nt.weap_hybrid_flip_scope_off_plr")}})
SWEP.Animations.Reload_Empty_Heartbeat = reload("viewmodel_type95_hb_reload_empty", 3.3, {{Time = 79 / 30, Callback = nt("mwc_iw5.nt.weap_type95_chamber_plr")}, {Time = 64 / 30, Callback = nt("mwc_iw5.nt.weap_type95_clipin_plr")}, {Time = 22 / 30, Callback = nt("mwc_iw5.nt.weap_type95_clipout_plr")}, {Time = 0 / 30, Callback = nt("mwc_iw5.nt.weap_type95_lift_plr")}}, 2.06)

local glSet = {
    Idle = still("viewmodel_type95_m320_idle", 1),
    Inspect = still("viewmodel_type95_m320_idle", 1),
    Equip = clip("viewmodel_type95_m320_pullout", 0.9, {{Time = 0, Callback = snd("raise")}, {Time = 0, Callback = snd("raise_layer")}}),
    Draw = clip("viewmodel_type95_m320_pullout", 0.83, {{Time = 0, Callback = snd("raise")}, {Time = 0, Callback = snd("raise_layer")}}),
    Draw_Quick = clip("viewmodel_type95_m320_pullout", 0.75, {{Time = 0, Callback = snd("raise")}, {Time = 0, Callback = snd("raise_layer")}}),
    Holster = clip("viewmodel_type95_m320_putaway", 0.66, nil),
    Holster_Quick = clip("viewmodel_type95_m320_putaway", 0.25, nil),
    Fire = fire("viewmodel_type95_m320_fire", 0.5333),
    Fire_Ads = fire("viewmodel_type95_m320_fire_ads", 0.3667),
    Fire_Last = fire("viewmodel_type95_m320_fire", 0.5333),
    Reload = reload("viewmodel_type95_m320_reload", 2.76, {{Time = 63 / 30, Callback = nt("mwc_iw5.nt.weap_type95_clipin_plr")}, {Time = 21 / 30, Callback = nt("mwc_iw5.nt.weap_type95_clipout_plr")}, {Time = 0 / 30, Callback = nt("mwc_iw5.nt.weap_type95_lift_plr")}}, 2.06),
    Reload_Empty = reload("viewmodel_type95_m320_reload_empty", 3.3, {{Time = 78 / 30, Callback = nt("mwc_iw5.nt.weap_type95_chamber_plr")}, {Time = 64 / 30, Callback = nt("mwc_iw5.nt.weap_type95_clipin_plr")}, {Time = 19 / 30, Callback = nt("mwc_iw5.nt.weap_type95_clipout_plr")}, {Time = 0 / 30, Callback = nt("mwc_iw5.nt.weap_type95_lift_plr")}}, 2.06),
    Sprint_In = clip("viewmodel_type95_m320_sprint_in", 0.2333),
    Sprint_Loop = clip("viewmodel_type95_m320_sprint_loop", 0.5667),
    Sprint_Out = clip("viewmodel_type95_m320_sprint_out", 0.3333),
    Underbarrel_On = thenPlay(clip("viewmodel_type95_to_m320", 0.5667, {{Time = 0, Callback = snd("switch")}}), "Underbarrel_Idle"),
    Underbarrel_Off = thenPlay(clip("viewmodel_type95_from_m320", 0.5667, {{Time = 0, Callback = snd("switch")}}), "Idle"),
    Underbarrel_Idle = still("viewmodel_type95_m320_grenade_idle", 1),
    Underbarrel_Fire = thenPlay(clip("viewmodel_type95_m320_grenade_fire", 0.3, nil), "Underbarrel_Idle"),
    Underbarrel_Reload = thenPlay(reload("viewmodel_type95_m320_grenade_reload", 3.1, {{Time = 56 / 30, Callback = nt("mwc_iw5.nt.weap_m320_chamber_close_plr")}, {Time = 12 / 30, Callback = nt("mwc_iw5.nt.weap_m320_chamber_open_plr")}, {Time = 17 / 30, Callback = nt("mwc_iw5.nt.weap_m320_eject_plr")}, {Time = 0 / 30, Callback = nt("mwc_iw5.nt.weap_m320_lift_plr")}, {Time = 43 / 30, Callback = nt("mwc_iw5.nt.weap_m320_load_plr")}}, 1.5), "Underbarrel_Idle"),
    Underbarrel_Draw = thenPlay(clip("viewmodel_type95_m320_pullout", 0.9, {{Time = 0, Callback = snd("raise")}, {Time = 0, Callback = snd("raise_layer")}}), "Underbarrel_Idle"),
    Underbarrel_Holster = clip("viewmodel_type95_m320_putaway", 0.8667, nil),
    Underbarrel_Sprint_In = clip("viewmodel_type95_m320_grenade_sprint_in", 0.2333),
    Underbarrel_Sprint_Loop = clip("viewmodel_type95_m320_grenade_sprint_loop", 0.5667),
    Underbarrel_Sprint_Out = thenPlay(clip("viewmodel_type95_m320_grenade_sprint_out", 0.3333), "Underbarrel_Idle"),
    Hybrid_Scope_Up = clip("gl_hybrid_scope_up", 1.4667, {{Time = 0 / 30, Callback = nt("mwc_iw5.nt.weap_hybrid_flip_scope_lift_plr")}, {Time = 20 / 30, Callback = nt("mwc_iw5.nt.weap_hybrid_flip_scope_on_plr")}}),
    Hybrid_Scope_Down = clip("gl_hybrid_scope_down", 1.1, {{Time = 0 / 30, Callback = nt("mwc_iw5.nt.weap_hybrid_flip_scope_lift_plr")}, {Time = 12 / 30, Callback = nt("mwc_iw5.nt.weap_hybrid_flip_scope_off_plr")}}),
    Hamr_Switch_On = clip("gl_hamr_reflex_switch_on", 1.3, {{Time = 0 / 30, Callback = nt("mwc_iw5.nt.weap_hybrid_scope_lift_plr")}, {Time = 12 / 30, Callback = nt("mwc_iw5.nt.weap_hybrid_scope_on_plr")}}),
    Hamr_Switch_Off = clip("gl_hamr_reflex_switch_off", 1.3, {{Time = 0 / 30, Callback = nt("mwc_iw5.nt.weap_hybrid_scope_lift_plr")}, {Time = 12 / 30, Callback = nt("mwc_iw5.nt.weap_hybrid_scope_off_plr")}})
}

local sgSet = {
    Idle = still("viewmodel_type95_shotgun_idle", 1),
    Inspect = still("viewmodel_type95_shotgun_idle", 1),
    Equip = clip("viewmodel_type95_shotgun_pullout", 0.9, {{Time = 0, Callback = snd("raise")}, {Time = 0, Callback = snd("raise_layer")}}),
    Draw = clip("viewmodel_type95_shotgun_pullout", 0.83, {{Time = 0, Callback = snd("raise")}, {Time = 0, Callback = snd("raise_layer")}}),
    Draw_Quick = clip("viewmodel_type95_shotgun_pullout", 0.75, {{Time = 0, Callback = snd("raise")}, {Time = 0, Callback = snd("raise_layer")}}),
    Holster = clip("viewmodel_type95_shotgun_putaway", 0.66, nil),
    Holster_Quick = clip("viewmodel_type95_shotgun_putaway", 0.25, nil),
    Fire = fire("viewmodel_type95_shotgun_fire", 0.5333),
    Fire_Ads = fire("viewmodel_type95_shotgun_fire", 0.5333),
    Fire_Last = fire("viewmodel_type95_shotgun_fire", 0.5333),
    Reload = reload("viewmodel_type95_shotgun_reload", 2.76, {{Time = 60 / 30, Callback = nt("mwc_iw5.nt.weap_type95_clipin_plr")}, {Time = 21 / 30, Callback = nt("mwc_iw5.nt.weap_type95_clipout_plr")}, {Time = 0 / 30, Callback = nt("mwc_iw5.nt.weap_type95_lift_plr")}}, 2.06),
    Reload_Empty = reload("viewmodel_type95_shotgun_reload_empty", 3.3, {{Time = 78 / 30, Callback = nt("mwc_iw5.nt.weap_type95_chamber_plr")}, {Time = 60 / 30, Callback = nt("mwc_iw5.nt.weap_type95_clipin_plr")}, {Time = 20 / 30, Callback = nt("mwc_iw5.nt.weap_type95_clipout_plr")}, {Time = 0 / 30, Callback = nt("mwc_iw5.nt.weap_type95_lift_plr")}}, 2.06),
    Sprint_In = clip("viewmodel_type95_shotgun_sprint_in", 0.2333),
    Sprint_Loop = clip("viewmodel_type95_shotgun_sprint_loop", 0.5667),
    Sprint_Out = clip("viewmodel_type95_shotgun_sprint_out", 0.3333),
    Underbarrel_On = thenPlay(scaledClip("viewmodel_type95_shotgun_to_shotty", 25 / 30, 0.73, {{Time = 0, Callback = snd("switch")}, {Time = 13 / 30, Callback = nt("mwc_iw5.nt.weap_shotattach_chamber_plr")}}), "Underbarrel_Idle"),
    Underbarrel_Off = thenPlay(scaledClip("viewmodel_type95_shotty_to_shotgun", 19 / 30, 0.73, {{Time = 0, Callback = snd("switch")}}), "Idle"),
    Underbarrel_Idle = still("viewmodel_type95_shotgun_shotty_idle", 1),
    Underbarrel_Fire = clip("viewmodel_type95_shotgun_shotty_fire", 0.33, {{Time = 0.32, Callback = sgPump}}),
    Underbarrel_Fire_Last = thenPlay(clip("viewmodel_type95_shotgun_shotty_fire", 0.33), "Underbarrel_Idle"),
    Underbarrel_Rechamber = thenPlay(scaledClip("viewmodel_type95_shotgun_shotty_rechamber", 15 / 30, 0.43, {{Time = 2 / 30, Callback = nt("mwc_iw5.nt.weap_shotattach_chamber_plr")}}), "Underbarrel_Idle"),
    Underbarrel_Reload_Start = scaledClip("viewmodel_type95_shotgun_shotty_reload_start", 35 / 30, 1.0, {{Time = 26 / 30, Callback = nt("mwc_iw5.nt.weap_shotattach_clipin_plr")}, {Time = 0 / 30, Callback = nt("mwc_iw5.nt.weap_shotattach_lift_plr")}}),
    Underbarrel_Reload_Loop = scaledClip("viewmodel_type95_shotgun_shotty_reload_loop", 33 / 30, 0.75, {{Time = 24 / 30, Callback = nt("mwc_iw5.nt.weap_shotattach_clipin_plr")}, {Time = 33 / 30, Callback = nt("mwc_iw5.nt.weap_shotattach_end_plr")}}),
    Underbarrel_Reload_End = thenPlay(scaledClip("viewmodel_type95_shotgun_shotty_reload_end", 50 / 30, 1.35, {{Time = 21 / 30, Callback = nt("mwc_iw5.nt.weap_shotattach_chamber_plr")}, {Time = 0 / 30, Callback = nt("mwc_iw5.nt.weap_shotattach_end_plr")}}), "Underbarrel_Idle"),
    Underbarrel_Draw = thenPlay(clip("viewmodel_type95_shotgun_shotty_pullout", 0.8667, {{Time = 0, Callback = snd("raise")}, {Time = 0, Callback = snd("raise_layer")}}), "Underbarrel_Idle"),
    Underbarrel_Holster = clip("viewmodel_type95_shotgun_shotty_putaway", 0.8667, nil),
    Underbarrel_Sprint_In = clip("viewmodel_type95_shotgun_shotty_sprint_in", 0.2333),
    Underbarrel_Sprint_Loop = thenPlay(clip("viewmodel_type95_shotgun_shotty_sprint_loop", 0.5667), "Underbarrel_Sprint_Loop"),
    Underbarrel_Sprint_Out = thenPlay(clip("viewmodel_type95_shotgun_shotty_sprint_out", 0.3333), "Underbarrel_Idle"),
    Hybrid_Scope_Up = clip("sg_hybrid_scope_up", 1.4667, {{Time = 0 / 30, Callback = nt("mwc_iw5.nt.weap_hybrid_flip_scope_lift_plr")}, {Time = 20 / 30, Callback = nt("mwc_iw5.nt.weap_hybrid_flip_scope_on_plr")}}),
    Hybrid_Scope_Down = clip("sg_hybrid_scope_down", 1.1, {{Time = 0 / 30, Callback = nt("mwc_iw5.nt.weap_hybrid_flip_scope_lift_plr")}, {Time = 12 / 30, Callback = nt("mwc_iw5.nt.weap_hybrid_flip_scope_off_plr")}}),
    Hamr_Switch_On = clip("sg_hamr_reflex_switch_on", 1.3, {{Time = 0 / 30, Callback = nt("mwc_iw5.nt.weap_hybrid_scope_lift_plr")}, {Time = 12 / 30, Callback = nt("mwc_iw5.nt.weap_hybrid_scope_on_plr")}}),
    Hamr_Switch_Off = clip("sg_hamr_reflex_switch_off", 1.3, {{Time = 0 / 30, Callback = nt("mwc_iw5.nt.weap_hybrid_scope_lift_plr")}, {Time = 12 / 30, Callback = nt("mwc_iw5.nt.weap_hybrid_scope_off_plr")}})
}

SWEP.GhostsAnimationSets = {m320 = glSet, shotgun = sgSet}
SWEP.GhostsUnderbarrelFireTime = {m320 = 0.3}
