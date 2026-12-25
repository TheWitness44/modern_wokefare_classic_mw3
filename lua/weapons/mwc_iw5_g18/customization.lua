AddCSLuaFile()

SWEP.Customization = {
    {"att_sight", "att_iw5_reddot", "att_iw4_reddot", "att_iw5_eotech", "att_iw4_eotech", "att_iw4_acog", "att_iw4_thermal"},
    {"att_muzzle", "att_iw5_silencer_smg"},
    {"att_magazine", "att_iw5_xmags"},
    {"att_iw4_none_akimbo", "att_iw5_akimbo"},
    {"att_iw5_g18_flashlight"}
}

require("mwc_utils")
mwc_utils.LoadInjectors(SWEP)
