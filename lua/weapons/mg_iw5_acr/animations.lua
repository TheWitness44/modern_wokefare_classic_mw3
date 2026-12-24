AddCSLuaFile()

-- Authentic MW3 (IW5) animations for ACR 6.8 (MW3) (71 compiled sequences).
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
    Idle = still("viewmodel_acr_idle", 1),
    Inspect = still("viewmodel_acr_idle", 1),
    Equip = clip("viewmodel_acr_first_time_pullout", 1.2333, {{Time = 0, Callback = snd("raise")}, {Time = 0, Callback = snd("raise_layer")}, {Time = 14 / 30, Callback = nt("mwc_iw5.nt.weap_acr_first_chamber_plr")}, {Time = 0 / 30, Callback = nt("mwc_iw5.nt.weap_acr_lift_plr")}}),
    Draw = clip("viewmodel_acr_pullout", 0.75, {{Time = 0, Callback = snd("raise")}, {Time = 0, Callback = snd("raise_layer")}}),
    Draw_Quick = clip("viewmodel_acr_pullout", 0.75, {{Time = 0, Callback = snd("raise")}, {Time = 0, Callback = snd("raise_layer")}}),
    Holster = clip("viewmodel_acr_putaway", 0.6, nil),
    Holster_Quick = clip("viewmodel_acr_putaway", 0.25, nil),
    Fire = fire("viewmodel_acr_fire", 0.5333),
    Fire_Ads = fire("viewmodel_acr_ads_fire", 0.2667),
    Fire_Last = fire("viewmodel_acr_fire", 0.5333),
    Reload = reload("viewmodel_acr_reload", 1.9, {{Time = 32 / 30, Callback = nt("mwc_iw5.nt.weap_acr_clipin_plr")}, {Time = 10 / 30, Callback = nt("mwc_iw5.nt.weap_acr_clipout_plr")}, {Time = 0 / 30, Callback = nt("mwc_iw5.nt.weap_acr_lift_plr")}}, 1.1),
    Reload_Empty = reload("viewmodel_acr_reload_empty", 2.5, {{Time = 32 / 30, Callback = nt("mwc_iw5.nt.weap_acr_clipin_plr")}, {Time = 10 / 30, Callback = nt("mwc_iw5.nt.weap_acr_clipout_plr")}, {Time = 52 / 30, Callback = nt("mwc_iw5.nt.weap_acr_first_chamber_plr")}, {Time = 0 / 30, Callback = nt("mwc_iw5.nt.weap_acr_lift_plr")}}, 1.1),
    Sprint_In = clip("viewmodel_acr_sprint_in", 0.2333),
    Sprint_Loop = clip("viewmodel_acr_sprint_loop", 0.5667),
    Sprint_Out = clip("viewmodel_acr_sprint_out", 0.3333),
    Super_Sprint_In = {Base = "Sprint_In"},
    Super_Sprint_Loop = {Base = "Sprint_Loop"},
    Super_Sprint_Out = {Base = "Sprint_Out"},
    Ads_In = hold(0.3),
    Ads_Out = hold(0.3),
    Jog_Out = hold(1),
    Jump = hold(1),
    Land = hold(1),
    Firemode_Auto = hold(0.4),
    Firemode_Semi = hold(0.4)
}

SWEP.Animations.Hybrid_Idle = still("viewmodel_acr_hybrid_idle", 1)
SWEP.Animations.Hybrid_Eotech_Fire_Ads = fire("viewmodel_acr_hybrid_eotech_ads_fire", 0.2667)
SWEP.Animations.Hybrid_Scope_Up = clip("viewmodel_acr_hybrid_scope_up", 1.5, {{Time = 0 / 30, Callback = nt("mwc_iw5.nt.weap_hybrid_flip_scope_lift_plr")}, {Time = 20 / 30, Callback = nt("mwc_iw5.nt.weap_hybrid_flip_scope_on_plr")}})
SWEP.Animations.Hybrid_Scope_Down = clip("viewmodel_acr_hybrid_scope_down", 1.1, {{Time = 0 / 30, Callback = nt("mwc_iw5.nt.weap_hybrid_flip_scope_lift_plr")}, {Time = 11 / 30, Callback = nt("mwc_iw5.nt.weap_hybrid_flip_scope_off_plr")}})
SWEP.Animations.Hamr_Switch_On = clip("viewmodel_acr_hamr_reflex_switch_on", 1.3, {{Time = 0 / 30, Callback = nt("mwc_iw5.nt.weap_hybrid_scope_lift_plr")}, {Time = 12 / 30, Callback = nt("mwc_iw5.nt.weap_hybrid_scope_on_plr")}})
SWEP.Animations.Hamr_Switch_Off = clip("viewmodel_acr_hamr_reflex_switch_off", 1.3, {{Time = 0 / 30, Callback = nt("mwc_iw5.nt.weap_hybrid_scope_lift_plr")}, {Time = 12 / 30, Callback = nt("mwc_iw5.nt.weap_hybrid_scope_off_plr")}})
SWEP.Animations.Hybrid_Scope_Up_HB = clip("viewmodel_acr_hybrid_scope_up_hb", 1.5, {{Time = 0 / 30, Callback = nt("mwc_iw5.nt.weap_hybrid_flip_scope_lift_plr")}, {Time = 20 / 30, Callback = nt("mwc_iw5.nt.weap_hybrid_flip_scope_on_plr")}})
SWEP.Animations.Hybrid_Scope_Down_HB = clip("viewmodel_acr_hybrid_scope_down_hb", 1.1, {{Time = 0 / 30, Callback = nt("mwc_iw5.nt.weap_hybrid_flip_scope_lift_plr")}, {Time = 11 / 30, Callback = nt("mwc_iw5.nt.weap_hybrid_flip_scope_off_plr")}})

local glSet = {
    Idle = still("viewmodel_masada_gl_idle", 1),
    Inspect = still("viewmodel_masada_gl_idle", 1),
    Equip = clip("viewmodel_masada_gl_first_time_pullout", 1.2333, {{Time = 0, Callback = snd("raise")}, {Time = 0, Callback = snd("raise_layer")}, {Time = 15 / 30, Callback = nt("mwc_iw5.nt.weap_acr_first_chamber_plr")}, {Time = 0 / 30, Callback = nt("mwc_iw5.nt.weap_acr_lift_plr")}}),
    Draw = clip("viewmodel_masada_gl_pullout", 0.75, {{Time = 0, Callback = snd("raise")}, {Time = 0, Callback = snd("raise_layer")}}),
    Draw_Quick = clip("viewmodel_masada_gl_quick_pullout", 0.75, {{Time = 0, Callback = snd("raise")}, {Time = 0, Callback = snd("raise_layer")}}),
    Holster = clip("viewmodel_masada_gl_putaway", 0.6, nil),
    Holster_Quick = clip("viewmodel_masada_gl_quick_putaway", 0.25, nil),
    Fire = fire("viewmodel_masada_gl_fire", 0.5333),
    Fire_Ads = fire("viewmodel_masada_gl_ads_fire", 0.2667),
    Fire_Last = fire("viewmodel_masada_gl_fire", 0.5333),
    Reload = reload("viewmodel_masada_gl_reload", 1.9, {{Time = 32 / 30, Callback = nt("mwc_iw5.nt.weap_acr_clipin_plr")}, {Time = 10 / 30, Callback = nt("mwc_iw5.nt.weap_acr_clipout_plr")}, {Time = 0 / 30, Callback = nt("mwc_iw5.nt.weap_acr_lift_plr")}}, 1.1),
    Reload_Empty = reload("viewmodel_masada_gl_reload_empty", 2.5, {{Time = 32 / 30, Callback = nt("mwc_iw5.nt.weap_acr_clipin_plr")}, {Time = 10 / 30, Callback = nt("mwc_iw5.nt.weap_acr_clipout_plr")}, {Time = 52 / 30, Callback = nt("mwc_iw5.nt.weap_acr_first_chamber_plr")}, {Time = 0 / 30, Callback = nt("mwc_iw5.nt.weap_acr_lift_plr")}}, 1.1),
    Sprint_In = clip("viewmodel_acr_gl_sprint_in", 0.2333),
    Sprint_Loop = clip("viewmodel_acr_gl_sprint_loop", 0.5667),
    Sprint_Out = clip("viewmodel_acr_gl_sprint_out", 0.3333),
    Underbarrel_On = thenPlay(clip("viewmodel_masada_gl_togrenade", 0.8333, {{Time = 0, Callback = snd("switch")}, {Time = 0 / 30, Callback = nt("mwc_iw5.nt.weap_under_switch_grenade")}}), "Underbarrel_Idle"),
    Underbarrel_Off = thenPlay(clip("viewmodel_masada_gl_fromgrenade", 0.8333, {{Time = 0, Callback = snd("switch")}, {Time = 0 / 30, Callback = nt("mwc_iw5.nt.weap_under_switch_grenade_back")}}), "Idle"),
    Underbarrel_Idle = still("viewmodel_masada_gl_grenade_idle", 1),
    Underbarrel_Fire = thenPlay(clip("viewmodel_masada_gl_grenade_fire", 0.3, nil), "Underbarrel_Idle"),
    Underbarrel_Reload = thenPlay(reload("viewmodel_masada_gl_grenade_reload", 3.1, {{Time = 56 / 30, Callback = nt("mwc_iw5.nt.weap_m320_chamber_close_plr")}, {Time = 10 / 30, Callback = nt("mwc_iw5.nt.weap_m320_chamber_open_plr")}, {Time = 15 / 30, Callback = nt("mwc_iw5.nt.weap_m320_eject_plr")}, {Time = 0 / 30, Callback = nt("mwc_iw5.nt.weap_m320_lift_plr")}, {Time = 42 / 30, Callback = nt("mwc_iw5.nt.weap_m320_load_plr")}}, 1.5), "Underbarrel_Idle"),
    Underbarrel_Draw = thenPlay(clip("viewmodel_masada_gl_grenade_pullout", 0.9333, {{Time = 0, Callback = snd("raise")}, {Time = 0, Callback = snd("raise_layer")}}), "Underbarrel_Idle"),
    Underbarrel_Holster = clip("viewmodel_masada_gl_grenade_putaway", 0.7, nil),
    Underbarrel_Sprint_In = clip("viewmodel_acr_gl_grenade_sprint_in", 0.2333),
    Underbarrel_Sprint_Loop = clip("viewmodel_acr_gl_grenade_sprint_loop", 0.5667),
    Underbarrel_Sprint_Out = thenPlay(clip("viewmodel_acr_gl_grenade_sprint_out", 0.3333), "Underbarrel_Idle"),
    Hybrid_Scope_Up = clip("gl_hybrid_scope_up", 1.5, {{Time = 0 / 30, Callback = nt("mwc_iw5.nt.weap_hybrid_flip_scope_lift_plr")}, {Time = 20 / 30, Callback = nt("mwc_iw5.nt.weap_hybrid_flip_scope_on_plr")}}),
    Hybrid_Scope_Down = clip("gl_hybrid_scope_down", 1.1, {{Time = 0 / 30, Callback = nt("mwc_iw5.nt.weap_hybrid_flip_scope_lift_plr")}, {Time = 11 / 30, Callback = nt("mwc_iw5.nt.weap_hybrid_flip_scope_off_plr")}}),
    Hamr_Switch_On = clip("gl_hamr_reflex_switch_on", 1.3, {{Time = 0 / 30, Callback = nt("mwc_iw5.nt.weap_hybrid_scope_lift_plr")}, {Time = 12 / 30, Callback = nt("mwc_iw5.nt.weap_hybrid_scope_on_plr")}}),
    Hamr_Switch_Off = clip("gl_hamr_reflex_switch_off", 1.3, {{Time = 0 / 30, Callback = nt("mwc_iw5.nt.weap_hybrid_scope_lift_plr")}, {Time = 12 / 30, Callback = nt("mwc_iw5.nt.weap_hybrid_scope_off_plr")}})
}

local sgSet = {
    Idle = still("viewmodel_acr_shotgun_idle", 1),
    Inspect = still("viewmodel_acr_shotgun_idle", 1),
    Equip = clip("viewmodel_acr_shotgun_first_time_pullout", 1.2333, {{Time = 0, Callback = snd("raise")}, {Time = 0, Callback = snd("raise_layer")}, {Time = 15 / 30, Callback = nt("mwc_iw5.nt.weap_acr_first_chamber_plr")}, {Time = 0 / 30, Callback = nt("mwc_iw5.nt.weap_acr_lift_plr")}}),
    Draw = clip("viewmodel_acr_shotgun_pullout", 0.75, {{Time = 0, Callback = snd("raise")}, {Time = 0, Callback = snd("raise_layer")}}),
    Draw_Quick = clip("viewmodel_acr_shotgun_pullout", 0.75, {{Time = 0, Callback = snd("raise")}, {Time = 0, Callback = snd("raise_layer")}}),
    Holster = clip("viewmodel_acr_shotgun_putaway", 0.6, nil),
    Holster_Quick = clip("viewmodel_acr_shotgun_putaway", 0.25, nil),
    Fire = fire("viewmodel_acr_shotgun_fire", 0.5333),
    Fire_Ads = fire("viewmodel_acr_shotgun_ads_fire", 0.2667),
    Fire_Last = fire("viewmodel_acr_shotgun_fire", 0.5333),
    Reload = reload("viewmodel_acr_shotgun_reload", 1.9, {{Time = 32 / 30, Callback = nt("mwc_iw5.nt.weap_acr_clipin_plr")}, {Time = 10 / 30, Callback = nt("mwc_iw5.nt.weap_acr_clipout_plr")}, {Time = 0 / 30, Callback = nt("mwc_iw5.nt.weap_acr_lift_plr")}}, 1.1),
    Reload_Empty = reload("viewmodel_acr_shotgun_reload_empty", 2.5, {{Time = 32 / 30, Callback = nt("mwc_iw5.nt.weap_acr_clipin_plr")}, {Time = 10 / 30, Callback = nt("mwc_iw5.nt.weap_acr_clipout_plr")}, {Time = 52 / 30, Callback = nt("mwc_iw5.nt.weap_acr_first_chamber_plr")}, {Time = 0 / 30, Callback = nt("mwc_iw5.nt.weap_acr_lift_plr")}}, 1.1),
    Sprint_In = clip("viewmodel_acr_shotgun_sprint_in", 0.2333),
    Sprint_Loop = clip("viewmodel_acr_shotgun_sprint_loop", 0.5667),
    Sprint_Out = clip("viewmodel_acr_shotgun_sprint_out", 0.3333),
    Underbarrel_On = thenPlay(scaledClip("viewmodel_acr_shotgun_bullet_2_shotty", 25 / 30, 0.73, {{Time = 0, Callback = snd("switch")}, {Time = 0 / 30, Callback = nt("mwc_iw5.nt.weap_m4m16_switch_grenade")}, {Time = 15 / 30, Callback = nt("mwc_iw5.nt.weap_shotattach_chamber_plr")}}), "Underbarrel_Idle"),
    Underbarrel_Off = thenPlay(scaledClip("viewmodel_acr_shotgun_shotty_2_bullet", 22 / 30, 0.73, {{Time = 0, Callback = snd("switch")}, {Time = 0 / 30, Callback = nt("mwc_iw5.nt.weap_m4m16_switch_back")}}), "Idle"),
    Underbarrel_Idle = still("viewmodel_acr_shotgun_shotty_idle", 1),
    Underbarrel_Fire = clip("viewmodel_acr_shotgun_shotty_fire", 0.33, {{Time = 0.32, Callback = sgPump}}),
    Underbarrel_Fire_Last = thenPlay(clip("viewmodel_acr_shotgun_shotty_fire", 0.33), "Underbarrel_Idle"),
    Underbarrel_Rechamber = thenPlay(scaledClip("viewmodel_acr_shotgun_shotty_rechamber", 15 / 30, 0.43, {{Time = 2 / 30, Callback = nt("mwc_iw5.nt.weap_shotattach_chamber_plr")}}), "Underbarrel_Idle"),
    Underbarrel_Reload_Start = scaledClip("viewmodel_acr_shotgun_shotty_reload_start", 35 / 30, 1.0, {{Time = 31 / 30, Callback = nt("mwc_iw5.nt.weap_shotattach_clipin_plr")}, {Time = 0 / 30, Callback = nt("mwc_iw5.nt.weap_shotattach_lift_plr")}}),
    Underbarrel_Reload_Loop = scaledClip("viewmodel_acr_shotgun_shotty_reload_loop", 33 / 30, 0.75, {{Time = 30 / 30, Callback = nt("mwc_iw5.nt.weap_shotattach_clipin_plr")}, {Time = 33 / 30, Callback = nt("mwc_iw5.nt.weap_shotattach_end_plr")}}),
    Underbarrel_Reload_End = thenPlay(scaledClip("viewmodel_acr_shotgun_shotty_reload_end", 50 / 30, 1.35, {{Time = 21 / 30, Callback = nt("mwc_iw5.nt.weap_shotattach_chamber_plr")}, {Time = 0 / 30, Callback = nt("mwc_iw5.nt.weap_shotattach_end_plr")}}), "Underbarrel_Idle"),
    Underbarrel_Draw = thenPlay(clip("viewmodel_acr_shotgun_shotty_pullout", 0.8667, {{Time = 0, Callback = snd("raise")}, {Time = 0, Callback = snd("raise_layer")}}), "Underbarrel_Idle"),
    Underbarrel_Holster = clip("viewmodel_acr_shotgun_shotty_putaway", 0.8667, nil),
    Underbarrel_Sprint_In = clip("viewmodel_acr_shotgun_shotty_sprint_in", 0.2333),
    Underbarrel_Sprint_Loop = thenPlay(clip("viewmodel_acr_shotgun_shotty_sprint_loop", 0.5667), "Underbarrel_Sprint_Loop"),
    Underbarrel_Sprint_Out = thenPlay(clip("viewmodel_acr_shotgun_shotty_sprint_out", 0.3333), "Underbarrel_Idle"),
    Hybrid_Scope_Up = clip("sg_hybrid_scope_up", 1.5, {{Time = 0 / 30, Callback = nt("mwc_iw5.nt.weap_hybrid_flip_scope_lift_plr")}, {Time = 20 / 30, Callback = nt("mwc_iw5.nt.weap_hybrid_flip_scope_on_plr")}}),
    Hybrid_Scope_Down = clip("sg_hybrid_scope_down", 1.1, {{Time = 0 / 30, Callback = nt("mwc_iw5.nt.weap_hybrid_flip_scope_lift_plr")}, {Time = 11 / 30, Callback = nt("mwc_iw5.nt.weap_hybrid_flip_scope_off_plr")}}),
    Hamr_Switch_On = clip("sg_hamr_reflex_switch_on", 1.3, {{Time = 0 / 30, Callback = nt("mwc_iw5.nt.weap_hybrid_scope_lift_plr")}, {Time = 12 / 30, Callback = nt("mwc_iw5.nt.weap_hybrid_scope_on_plr")}}),
    Hamr_Switch_Off = clip("sg_hamr_reflex_switch_off", 1.3, {{Time = 0 / 30, Callback = nt("mwc_iw5.nt.weap_hybrid_scope_lift_plr")}, {Time = 12 / 30, Callback = nt("mwc_iw5.nt.weap_hybrid_scope_off_plr")}})
}

SWEP.GhostsAnimationSets = {m320 = glSet, shotgun = sgSet}
SWEP.GhostsUnderbarrelFireTime = {m320 = 0.3}
