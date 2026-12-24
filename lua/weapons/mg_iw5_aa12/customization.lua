AddCSLuaFile()

SWEP.Customization = {
    {"att_sight", "att_iw5_reddot", "att_iw4_reddot", "att_iw5_eotech", "att_iw4_eotech", "att_iw5_acog", "att_iw4_acog", "att_iw4_thermal", "att_iw5_hybrid", "att_iw5_hamr"},
    {"att_muzzle", "att_iw5_silencer_lmg"},
    {"att_grip", "att_iw5_grip"},
    {"att_magazine", "att_iw5_xmags"},
    {"att_accessory", "att_iw5_heartbeat"},
    {"att_iw5_proficiency", "att_iw5_prof_kick", "att_iw5_prof_range", "att_iw5_prof_focus", "att_iw5_prof_melee", "att_iw5_prof_damage"}
}

require("mwc_utils")
mwc_utils.LoadInjectors(SWEP)
