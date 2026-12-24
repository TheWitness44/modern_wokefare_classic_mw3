AddCSLuaFile()

SWEP.Customization = {
    {"att_muzzle", "att_iw5_silencer_smg"},
    {"att_magazine", "att_iw5_xmags"},
    {"att_iw4_none_akimbo", "att_iw5_akimbo", "att_iw5_tactical"}
}

require("mwc_utils")
mwc_utils.LoadInjectors(SWEP)
