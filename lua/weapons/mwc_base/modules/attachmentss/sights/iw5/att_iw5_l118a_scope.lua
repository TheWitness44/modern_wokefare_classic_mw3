ATTACHMENT.Base = "att_iw5_scope"
ATTACHMENT.UseWeaponIW5Scope = false
ATTACHMENT.Name = "L118A Scope"
ATTACHMENT.Description = "Factory scope of the L118A."
ATTACHMENT.Model = Model("models/weapons/mwc/c_iw5_l118a_scope.mdl")
ATTACHMENT.WorldModel = Model("models/weapons/mwc/w_iw5_l118a_scope.mdl")
ATTACHMENT.Icon = Material("mwc/icons/mw3_l118a/weapon")
ATTACHMENT.AimPos = Vector(0.0112, 3.2965, 0.1743)
ATTACHMENT.Optic = {
    HideModel = Model("models/weapons/mwc/c_iw5_l118a_scope_hide.mdl"),
    LensHideMaterial = Material("models/mwc/iw5_l118a/lens_rt"),
    LensBodygroup = "lens",
    FOV = 15,
    Thermal = false,
    HideWeapon = false
}
ATTACHMENT.Reticle = {
    Material = Material("models/mwc/iw5_sniper/overlay_us"),
    Size = 4034.3,
    Surround = Color(0, 0, 0, 255),
    Color = Color(255, 255, 255, 255),
    Attachment = "reticle"
}
ATTACHMENT.Overlay2D = {Width = 480, Height = 480, Layers = {{Material = "models/mwc/iw5_sniper/overlay_us"}}}
