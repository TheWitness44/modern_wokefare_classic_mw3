AddCSLuaFile()

SWEP.Customization = {
    {"att_sight", "att_iw5_mp7_unflipped_irons", "att_iw5_reddot", "att_iw4_reddot", "att_iw5_eotech", "att_iw4_eotech", "att_iw5_acog", "att_iw4_acog", "att_iw5_thermal", "att_iw4_thermal", "att_iw5_hybrid", "att_iw5_hamr"},
    {"att_muzzle", "att_iw5_silencer_smg", "att_iw4_silencer"},
    {"att_magazine", "att_iw5_xmags"},
    {"att_perk", "att_iw5_rof"},
    {"att_iw4_none_akimbo", "att_iw5_akimbo"},
    {"att_iw5_proficiency", "att_iw5_prof_kick", "att_iw5_prof_range", "att_iw5_prof_focus", "att_iw5_prof_melee"},
    {"att_iw5_mp7_flashlight"}
}

require("mwc_utils")
mwc_utils.LoadInjectors(SWEP)
