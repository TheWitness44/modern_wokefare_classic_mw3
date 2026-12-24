ATTACHMENT.Base = "att_iw5_scope"
ATTACHMENT.UseWeaponIW5Scope = false
ATTACHMENT.Name = "RSASS Scope"
ATTACHMENT.Description = "Factory scope of the RSASS."
ATTACHMENT.Model = Model("models/weapons/mwc/c_iw5_rsass_scope.mdl")
ATTACHMENT.WorldModel = Model("models/weapons/mwc/w_iw5_rsass_scope.mdl")
ATTACHMENT.Icon = Material("mwc/icons/mw3_rsass/weapon")
ATTACHMENT.AimPos = Vector(0.0112, 2.8355, 0.2666)
ATTACHMENT.Optic = {
    HideModel = Model("models/weapons/mwc/c_iw5_rsass_scope_hide.mdl"),
    LensHideMaterial = Material("models/mwc/iw5_rsass/lens_rt"),
    LensBodygroup = "lens",
    FOV = 15,
    Thermal = false,
    HideWeapon = false
}
ATTACHMENT.Reticle = {
    Material = Material("models/mwc/iw5_sniper/overlay_us"),
    Size = 4840.5,
    Surround = Color(0, 0, 0, 255),
    Color = Color(255, 255, 255, 255),
    Attachment = "reticle"
}
ATTACHMENT.Overlay2D = {Width = 480, Height = 480, Layers = {{Material = "models/mwc/iw5_sniper/overlay_us"}}}
