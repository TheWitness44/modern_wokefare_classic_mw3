ATTACHMENT.Base = "att_iw5_scope"
ATTACHMENT.UseWeaponIW5Scope = false
ATTACHMENT.Name = "AS50 Scope"
ATTACHMENT.Description = "Factory scope of the AS50."
ATTACHMENT.Model = Model("models/weapons/mwc/c_iw5_as50_scope.mdl")
ATTACHMENT.WorldModel = Model("models/weapons/mwc/w_iw5_as50_scope.mdl")
ATTACHMENT.Icon = Material("mwc/icons/mw3_as50/weapon")
ATTACHMENT.AimPos = Vector(0.0004, 2.3584, -0.0003)
ATTACHMENT.Optic = {
    HideModel = Model("models/weapons/mwc/c_iw5_as50_scope_hide.mdl"),
    LensHideMaterial = Material("models/mwc/iw5_as50/lens_rt"),
    LensBodygroup = "lens",
    FOV = 15,
    Thermal = false,
    HideWeapon = false
}
ATTACHMENT.Reticle = {
    Material = Material("models/mwc/iw5_sniper/overlay_us"),
    Size = 4963.1,
    Surround = Color(0, 0, 0, 255),
    Color = Color(255, 255, 255, 255),
    Attachment = "reticle"
}
ATTACHMENT.Overlay2D = {Width = 480, Height = 480, Layers = {{Material = "models/mwc/iw5_sniper/overlay_us"}}}
