AddCSLuaFile()

-- MK14 customization. Categories: {categoryBaseOrDefault, option1, option2, ...}: the first entry is what "empty" means
-- for the slot (att_sight = iron sights), the rest are equippable options. MW3's red dot (and MW2's, on the same
-- tag), its MK14 scope and the M320 bonemerge onto their own tags (tag_red_dot, tag_m14_scope, tag_m320), as in
-- MW3; the Ghosts optics and muzzle devices are added by mwc_ghosts_attachments.ConfigureWeapon (shared.lua).
SWEP.Customization = {
    {"att_sight", "att_iw5_reddot", "att_iw4_reddot", "att_iw5_eotech", "att_iw5_thermal", "att_iw5_hybrid", "att_iw5_hamr", "att_iw5_mk14_scope", "att_ghosts_cqt"},
    {"att_underbarrel", "att_iw5_m320"},
    {"att_iw5_proficiency", "att_iw5_prof_kick", "att_iw5_prof_impact", "att_iw5_prof_focus", "att_iw5_prof_breath", "att_iw5_prof_stability"}
}

--NECESSARY: it loads custom attachments from other authors
require("mwc_utils")
mwc_utils.LoadInjectors(SWEP)
