AddCSLuaFile()

SWEP.Customization = {
    {"att_iw5_dragunov_scope", "att_iw5_as50_scope", "att_iw5_msr_scope", "att_iw5_rsass_scope", "att_iw5_dragunov_irons", "att_iw5_reddot", "att_iw4_reddot", "att_iw5_eotech", "att_iw4_eotech", "att_iw5_acog", "att_iw4_acog", "att_iw5_hybrid", "att_iw5_hamr", "att_iw5_thermal", "att_iw4_thermal"},
    {"att_iw5_none_scopemod", "att_iw5_vzscope"},
    {"att_muzzle", "att_iw5_silencer_lmg"},
    {"att_magazine", "att_iw5_xmags"},
    {"att_accessory", "att_iw5_heartbeat"},
    {"att_iw5_proficiency", "att_iw5_prof_kick", "att_iw5_prof_impact", "att_iw5_prof_focus", "att_iw5_prof_stability", "att_iw5_prof_speed"}
}

require("mwc_utils")
mwc_utils.LoadInjectors(SWEP)
