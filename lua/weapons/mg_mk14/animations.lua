AddCSLuaFile()

-- MW3's clips for the MK14 EBR (viewmodel_m14ebr_* and, with the M320 fitted, viewmodel_m14_gl_*; 30 fps;
-- CoDTools/mwc_mw3_mk14_20261009). Each Length is iw5_mk14_mp's state timer where it has one (raise, drop, the quick
-- versions, the two reloads), so the clip can run past it, as in MW3; the clip's own length otherwise. Foley sits on
-- the clips' weap_mk14_*_plr / weap_m320_*_plr notetracks, the raise plays weap_raise_plr, and MagLength is
-- iReloadAddTime. Melee is the pack's quick knife; aiming is mg_base's (ads_motion.lua), so Ads_In and Ads_Out only
-- time it.
--
-- With the M320 fitted, MW3 plays the rifle's m14_gl clips, made for the launcher's weight on the handguard, and the
-- launcher's own mode (Underbarrel_*). That set is GhostsAnimationSets.m320, swapped in by
-- mwc_ghosts_attachments.ConfigureAnimations for att_iw5_m320 (family "m320"). The holds take whichever idle is in.

-- the last frame of each compiled sequence
local FRAMES = {
    pullout = 34, pullout_fast = 28, pullout_first = 45, putaway = 25,
    fire = 23, fire_ads = 7, fire_last = 7, reload = 80, reload_empty = 105,
    sprint_in = 6, sprint_loop = 16, sprint_out = 9,
    gl_pullout = 29, gl_pullout_quick = 33, gl_putaway = 25, gl_putaway_quick = 10,
    gl_fire = 23, gl_fire_ads = 5, gl_reload = 80, gl_reload_empty = 105,
    gl_sprint_in = 6, gl_sprint_loop = 16, gl_sprint_out = 9,
    gl_togrenade = 22, gl_fromgrenade = 24, gl_grenadefire = 10, gl_grenadereload = 92, gl_grenadepullout = 24,
    gl_grenadeputaway = 25, gl_grenadesprint_in = 6, gl_grenadesprint_loop = 16, gl_grenadesprint_out = 9
}
-- iRaiseTime, quickRaiseTime, iDropTime, quickDropTime, iReloadTime, iReloadEmptyTime (seconds)
local TIMERS = {pullout = 1.13, pullout_fast = 0.75, putaway = 0.45, putaway_fast = 0.25, reload = 2.67,
    reload_empty = 3.5}
-- iReloadAddTime: the magazine counts in
local MAG_TIME = 1.9
-- iAdsTransInTime / OutTime
local ADS_TIME = 0.3
-- the launcher (gl_mp): its shot time (iFireTime) and its iReloadAddTime
local GL_FIRE, GL_ADD = 0.3, 1.5

local function secs(seq)
    return FRAMES[seq] / 30
end


local function nt(name)
    return function(self) self:DoSound(Sound(name)) end
end

local function snd(name)
    return function(self) self:DoSound(Sound("mwc_iw5." .. name)) end
end

local function clip(seq, length, events)
    return {Sequences = {seq}, Fps = 30, Length = length or secs(seq), Events = events}
end

-- the shot; with a fire time shorter than the clip, the next shot cuts it off
local function fire(seq)
    return clip(seq, nil, {{Time = 0, Callback = function(self)
        self:DoParticle("MuzzleFlash", "muzzle")
        self:DoEjection("eject")
    end}})
end

-- marks are {frame, sound}
local function reload(seq, length, marks, magTime)
    local events = {}
    for _, mark in ipairs(marks) do
        table.insert(events, {Time = mark[1] / 30, Callback = snd(mark[2])})
    end
    local anim = clip(seq, length, events)
    anim.MagLength = magTime
    return anim
end

local function still(seq, length)
    return {Sequences = {seq}, Fps = 30, Length = length}
end

local function thenPlay(anim, name)
    anim.NextSequence = name
    return anim
end

-- weap_raise_plr and its layer
local RAISE = {{Time = 0, Callback = snd("raise")}, {Time = 0, Callback = snd("raise_layer")}}

-- The rifle's clips in one set: each role's clip name and the empty reload's chamber frame
local function rifle(seqs)
    return {
        Idle = still(seqs.idle, 1),
        -- the customization menu reads Inspect's sequence directly, so it can't be a Base hold
        Inspect = still(seqs.idle, 1),
        Equip = clip(seqs.pullout_first, nil, seqs.pullout_first == "pullout_first" and {
            RAISE[1], RAISE[2], {Time = 16 / 30, Callback = snd("mk14.chamber")}
        } or RAISE),
        Draw = clip(seqs.pullout, TIMERS.pullout, RAISE),
        Draw_Quick = clip(seqs.pullout_fast, TIMERS.pullout_fast, RAISE),
        Holster = clip(seqs.putaway, TIMERS.putaway),
        Holster_Quick = clip(seqs.putaway_fast, TIMERS.putaway_fast),
        Fire = fire(seqs.fire),
        Fire_Ads = fire(seqs.fire_ads),
        Fire_Last = fire(seqs.fire_last),
        Reload = reload(seqs.reload, TIMERS.reload, seqs.reload_marks, MAG_TIME),
        Reload_Empty = reload(seqs.reload_empty, TIMERS.reload_empty, seqs.reload_empty_marks, MAG_TIME),
        Sprint_In = clip(seqs.sprint_in),
        Sprint_Loop = clip(seqs.sprint_loop),
        Sprint_Out = clip(seqs.sprint_out)
    }
end

local BASE = {
    idle = "idle", pullout = "pullout", pullout_fast = "pullout_fast", pullout_first = "pullout_first",
    putaway = "putaway", putaway_fast = "putaway", fire = "fire", fire_ads = "fire_ads", fire_last = "fire_last",
    reload = "reload", reload_empty = "reload_empty",
    reload_marks = {{0, "mk14.lift"}, {21, "mk14.clipout"}, {56, "mk14.clipin"}},
    reload_empty_marks = {{0, "mk14.lift"}, {20, "mk14.clipout"}, {55, "mk14.clipin"}, {81, "mk14.chamber"}},
    sprint_in = "sprint_in", sprint_loop = "sprint_loop", sprint_out = "sprint_out"
}
-- MW3 has no first raise or fire_last with the launcher fitted: the raise and the shot stand in
local GL = {
    idle = "gl_idle", pullout = "gl_pullout", pullout_fast = "gl_pullout_quick", pullout_first = "gl_pullout",
    putaway = "gl_putaway", putaway_fast = "gl_putaway_quick", fire = "gl_fire", fire_ads = "gl_fire_ads",
    fire_last = "gl_fire", reload = "gl_reload", reload_empty = "gl_reload_empty",
    reload_marks = {{0, "mk14.lift"}, {21, "mk14.clipout"}, {55, "mk14.clipin"}},
    reload_empty_marks = {{0, "mk14.lift"}, {21, "mk14.clipout"}, {56, "mk14.clipin"}, {80, "mk14.chamber"}},
    sprint_in = "gl_sprint_in", sprint_loop = "gl_sprint_loop", sprint_out = "gl_sprint_out"
}

local function hold(length, events)
    return {Base = "Idle", Fps = 30, Length = length, Events = events}
end

SWEP.Animations = rifle(BASE)
for name, anim in pairs({
    Super_Sprint_In = {Base = "Sprint_In"},
    Super_Sprint_Loop = {Base = "Sprint_Loop"},
    Super_Sprint_Out = {Base = "Sprint_Out"},
    Ads_In = hold(ADS_TIME),
    Ads_Out = hold(ADS_TIME),
    Jog_Out = hold(1),
    Jump = hold(1),
    Land = hold(1),
    -- the firemode switch (the battle rifle's two modes) has no clip: a hold the firemode task can time
    Firemode_Auto = hold(0.4),
    Firemode_Semi = hold(0.4),
    Hybrid_Scope_Up = clip("hybrid_scope_up", 1.4667, {{Time = 0 / 30, Callback = nt("mwc_iw5.nt.weap_hybrid_flip_scope_lift_plr")}, {Time = 20 / 30, Callback = nt("mwc_iw5.nt.weap_hybrid_flip_scope_on_plr")}}),
    Hybrid_Scope_Down = clip("hybrid_scope_down", 1.1, {{Time = 0 / 30, Callback = nt("mwc_iw5.nt.weap_hybrid_flip_scope_lift_plr")}, {Time = 11 / 30, Callback = nt("mwc_iw5.nt.weap_hybrid_flip_scope_off_plr")}}),
    Hamr_Switch_On = clip("hamr_reflex_switch_on", 1.3, {{Time = 0 / 30, Callback = nt("mwc_iw5.nt.weap_hybrid_scope_lift_plr")}, {Time = 12 / 30, Callback = nt("mwc_iw5.nt.weap_hybrid_scope_on_plr")}}),
    Hamr_Switch_Off = clip("hamr_reflex_switch_off", 1.3, {{Time = 0 / 30, Callback = nt("mwc_iw5.nt.weap_hybrid_scope_lift_plr")}, {Time = 12 / 30, Callback = nt("mwc_iw5.nt.weap_hybrid_scope_off_plr")}})
}) do
    SWEP.Animations[name] = anim
end

local m320 = rifle(GL)
-- the switch to the launcher (weap_under_switch_grenade) and back (weap_m4m16_switch_back), its shot and reload
m320.Underbarrel_On = thenPlay(clip("gl_togrenade", nil, {{Time = 0, Callback = snd("switch")}}),
    "Underbarrel_Idle")
m320.Underbarrel_Off = thenPlay(clip("gl_fromgrenade", nil, {{Time = 0, Callback = snd("switch")}}), "Idle")
m320.Underbarrel_Idle = still("gl_grenadeidle", 1)
m320.Underbarrel_Fire = thenPlay(clip("gl_grenadefire", GL_FIRE), "Underbarrel_Idle")
m320.Underbarrel_Reload = thenPlay(reload("gl_grenadereload", nil, {
    {0, "m320.lift"}, {10, "m320.open"}, {17, "m320.eject"}, {44, "m320.load"}, {56, "m320.close"}
}, GL_ADD), "Underbarrel_Idle")
m320.Underbarrel_Draw = thenPlay(clip("gl_grenadepullout", nil, RAISE), "Underbarrel_Idle")
m320.Underbarrel_Holster = clip("gl_grenadeputaway")
m320.Underbarrel_Sprint_In = clip("gl_grenadesprint_in")
m320.Underbarrel_Sprint_Loop = clip("gl_grenadesprint_loop")
m320.Underbarrel_Sprint_Out = thenPlay(clip("gl_grenadesprint_out"), "Underbarrel_Idle")
m320.Hybrid_Scope_Up = clip("gl_hybrid_scope_up", 1.4667, {{Time = 0 / 30, Callback = nt("mwc_iw5.nt.weap_hybrid_flip_scope_lift_plr")}, {Time = 20 / 30, Callback = nt("mwc_iw5.nt.weap_hybrid_flip_scope_on_plr")}})
m320.Hybrid_Scope_Down = clip("gl_hybrid_scope_down", 1.1, {{Time = 0 / 30, Callback = nt("mwc_iw5.nt.weap_hybrid_flip_scope_lift_plr")}, {Time = 11 / 30, Callback = nt("mwc_iw5.nt.weap_hybrid_flip_scope_off_plr")}})
m320.Hamr_Switch_On = clip("gl_hamr_reflex_switch_on", 1.3, {{Time = 0 / 30, Callback = nt("mwc_iw5.nt.weap_hybrid_scope_lift_plr")}, {Time = 12 / 30, Callback = nt("mwc_iw5.nt.weap_hybrid_scope_on_plr")}})
m320.Hamr_Switch_Off = clip("gl_hamr_reflex_switch_off", 1.3, {{Time = 0 / 30, Callback = nt("mwc_iw5.nt.weap_hybrid_scope_lift_plr")}, {Time = 12 / 30, Callback = nt("mwc_iw5.nt.weap_hybrid_scope_off_plr")}})

SWEP.GhostsAnimationSets = {m320 = m320}

-- the launcher's shot timing (att_iw5_m320)
SWEP.GhostsUnderbarrelFireTime = {m320 = GL_FIRE}
