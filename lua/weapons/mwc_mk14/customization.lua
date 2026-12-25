AddCSLuaFile()

SWEP.Customization = {
    {"att_sight", "att_iw5_reddot", "att_iw4_reddot", "att_iw5_eotech", "att_iw5_thermal", "att_iw5_hybrid", "att_iw5_hamr", "att_iw5_mk14_scope", "att_ghosts_cqt"},
    {"att_underbarrel", "att_iw5_m320"},
    {"att_iw5_proficiency", "att_iw5_prof_kick", "att_iw5_prof_impact", "att_iw5_prof_focus", "att_iw5_prof_breath", "att_iw5_prof_stability"}
}

require("mwc_utils")
mwc_utils.LoadInjectors(SWEP)
