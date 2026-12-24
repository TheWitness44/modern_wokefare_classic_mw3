AddCSLuaFile()

-- Generated MW3 camo coverage map: per-material camo mode ("cmask" = native MW3 alpha-masked DXT5 base
-- texture for $detailblendmode 4; "full" = full-body $detailblendmode 2 for secondaries/launchers/shield
-- without a native camo mask). Merges directly into MWC_IW4_CAMO_COVERAGE so both MW3 and MW2 camos
-- work identically on every MW3 weapon.
MWC_IW5_CAMO_COVERAGE = {
    ["models/mwc/iw5_44magnum/44_magnum_iw5"] = {"full", "models/mwc/iw5_44magnum/44_magnum_iw5_col"},
    ["models/mwc/iw5_aa12/aa12_iw5"] = {"cmask", "models/mwc/iw5_aa12/aa12_iw5_col_cmask"},
    ["models/mwc/iw5_acr/remington_acr"] = {"cmask", "models/mwc/iw5_acr/remington_acr_cmask"},
    ["models/mwc/iw5_ak47/ak47_iw5"] = {"cmask", "models/mwc/iw5_ak47/ak47_iw5_cmask"},
    ["models/mwc/iw5_ak74u/ak74u_black"] = {"cmask", "models/mwc/iw5_ak74u/ak74u_black_cmask"},
    ["models/mwc/iw5_ak74u/ak74u_black_dull"] = {"cmask", "models/mwc/iw5_ak74u/ak74u_black_cmask"},
    ["models/mwc/iw5_as50/as50"] = {"cmask", "models/mwc/iw5_as50/as50_col_cmask"},
    ["models/mwc/iw5_barrett/m82_iw5"] = {"cmask", "models/mwc/iw5_barrett/m82_iw5_col_cmask"},
    ["models/mwc/iw5_cm901/cm901"] = {"cmask", "models/mwc/iw5_cm901/cm901_cmask"},
    ["models/mwc/iw5_deserteagle/desert_eagle_iw5"] = {"full", "models/mwc/iw5_deserteagle/desert_eagle_iw5_col"},
    ["models/mwc/iw5_dragunov/dragunov_iw5"] = {"cmask", "models/mwc/iw5_dragunov/dragunov_iw5_col_cmask"},
    ["models/mwc/iw5_fad/fad"] = {"cmask", "models/mwc/iw5_fad/fad_cmask"},
    ["models/mwc/iw5_fiveseven/fn_fiveseven"] = {"full", "models/mwc/iw5_fiveseven/fn_fiveseven_col"},
    ["models/mwc/iw5_fmg9/fmg"] = {"cmask", "models/mwc/iw5_fmg9/fmg_col_cmask"},
    ["models/mwc/iw5_g18/g18_iw5"] = {"cmask", "models/mwc/iw5_g18/g18_iw5_col_cmask"},
    ["models/mwc/iw5_g36c/g36_iw5"] = {"cmask", "models/mwc/iw5_g36c/g36_iw5_cmask"},
    ["models/mwc/iw5_javelin/javelin_iw5"] = {"cmask", "models/mwc/iw5_javelin/javelin_iw5_col_cmask", "models/mwc/iw5_javelin/javelin_iw5_gold_nml"},
    ["models/mwc/iw5_ksg/ksg"] = {"cmask", "models/mwc/iw5_ksg/ksg_col_cmask"},
    ["models/mwc/iw5_l118a/l_96_a1"] = {"cmask", "models/mwc/iw5_l118a/l_96_a1_col_cmask"},
    ["models/mwc/iw5_l86/sa80_iw5"] = {"cmask", "models/mwc/iw5_l86/sa80_iw5_cmask"},
    ["models/mwc/iw5_m16a4/m16_iw5"] = {"cmask", "models/mwc/iw5_m16a4/m16_iw5_cmask"},
    ["models/mwc/iw5_m320/m320"] = {"full", "models/mwc/iw5_m320/m320_col"},
    ["models/mwc/iw5_m4a1/m4_spr"] = {"cmask", "models/mwc/iw5_m4a1/m4_spr_cmask"},
    ["models/mwc/iw5_m60/m60_iw5"] = {"cmask", "models/mwc/iw5_m60/m60_iw5_cmask"},
    ["models/mwc/iw5_mg36/mg36"] = {"cmask", "models/mwc/iw5_mg36/mg36_cmask"},
    ["models/mwc/iw5_mk46/mk46"] = {"cmask", "models/mwc/iw5_mk46/mk46_cmask"},
    ["models/mwc/iw5_model1887/model_1887_iw5"] = {"cmask", "models/mwc/iw5_model1887/model_1887_iw5_col_cmask"},
    ["models/mwc/iw5_mp412/mp412"] = {"full", "models/mwc/iw5_mp412/mp412_col"},
    ["models/mwc/iw5_mp5/mp5_new"] = {"cmask", "models/mwc/iw5_mp5/mp5_new_cmask"},
    ["models/mwc/iw5_mp7/mp7"] = {"cmask", "models/mwc/iw5_mp7/mp7_cmask"},
    ["models/mwc/iw5_mp9/mp9_iw5"] = {"cmask", "models/mwc/iw5_mp9/mp9_iw5_col_cmask"},
    ["models/mwc/iw5_msr/remington_msr"] = {"cmask", "models/mwc/iw5_msr/remington_msr_col_cmask"},
    ["models/mwc/iw5_p90/p90_iw5"] = {"cmask", "models/mwc/iw5_p90/p90_iw5_cmask"},
    ["models/mwc/iw5_p99/walther_p99"] = {"full", "models/mwc/iw5_p99/walther_p99_col"},
    ["models/mwc/iw5_pecheneg/pecheneg"] = {"cmask", "models/mwc/iw5_pecheneg/pecheneg_cmask"},
    ["models/mwc/iw5_pm9/uzi_m9"] = {"cmask", "models/mwc/iw5_pm9/uzi_m9_cmask"},
    ["models/mwc/iw5_pp90m1/pp90m1"] = {"cmask", "models/mwc/iw5_pp90m1/pp90m1_cmask"},
    ["models/mwc/iw5_riotshield/riot_shield"] = {"full", "models/mwc/iw5_riotshield/weapon_riot_shield_col"},
    ["models/mwc/iw5_rpg7/rpg7_iw5"] = {"full", "models/mwc/iw5_rpg7/rpg7_iw5_col"},
    ["models/mwc/iw5_rsass/rsass"] = {"cmask", "models/mwc/iw5_rsass/rsass_col_cmask"},
    ["models/mwc/iw5_scarl/scar_l"] = {"cmask", "models/mwc/iw5_scarl/scar_l_cmask"},
    ["models/mwc/iw5_scarl/scar_l"] = {"cmask", "models/mwc/iw5_scarl/scar_l_cmask"},
    ["models/mwc/iw5_skorpion/skorpion_iw5"] = {"cmask", "models/mwc/iw5_skorpion/skorpion_iw5_col_cmask"},
    ["models/mwc/iw5_smaw/smaw"] = {"full", "models/mwc/iw5_smaw/smaw_col"},
    ["models/mwc/iw5_spas12/spas_12_iw5"] = {"cmask", "models/mwc/iw5_spas12/spas_12_iw5_col_cmask"},
    ["models/mwc/iw5_stinger/stinger_iw5"] = {"full", "models/mwc/iw5_stinger/stinger_iw5_col"},
    ["models/mwc/iw5_striker/striker_iw5"] = {"cmask", "models/mwc/iw5_striker/striker_iw5_col_cmask"},
    ["models/mwc/iw5_type95/type95"] = {"cmask", "models/mwc/iw5_type95/type95_cmask"},
    ["models/mwc/iw5_ump45/ump45_iw5"] = {"cmask", "models/mwc/iw5_ump45/ump45_iw5_cmask"},
    ["models/mwc/iw5_usas12/usas12"] = {"cmask", "models/mwc/iw5_usas12/usas12_col_cmask"},
    ["models/mwc/iw5_usp45/usp45"] = {"full", "models/mwc/iw5_usp45/usp45_col"},
    ["models/mwc/iw5_xm25/xm25"] = {"cmask", "models/mwc/iw5_xm25/xm25_col_cmask", "models/mwc/iw5_xm25/xm25_gold_nml"},
    ["models/mwc/mk14/m14ebr_iw5"] = {"cmask", "models/mwc/mk14/weapon_m14_ebr_iw5_col_cmask"},
}

MWC_IW4_CAMO_COVERAGE = MWC_IW4_CAMO_COVERAGE or {}
for k, v in pairs(MWC_IW5_CAMO_COVERAGE) do
    MWC_IW4_CAMO_COVERAGE[k] = v
end
