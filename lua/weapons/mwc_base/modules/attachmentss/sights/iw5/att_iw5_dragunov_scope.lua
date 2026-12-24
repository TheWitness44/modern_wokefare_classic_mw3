ATTACHMENT.Base = "att_iw5_scope"
ATTACHMENT.UseWeaponIW5Scope = false
ATTACHMENT.Name = "Dragunov Scope"
ATTACHMENT.Description = "Factory scope of the Dragunov."
ATTACHMENT.Model = Model("models/weapons/mwc/c_iw5_dragunov_scope.mdl")
ATTACHMENT.WorldModel = Model("models/weapons/mwc/w_iw5_dragunov_scope.mdl")
ATTACHMENT.Icon = Material("mwc/icons/mw3_dragunov/weapon")
ATTACHMENT.AimPos = Vector(0.0067, 1.6153, -0.0326)
ATTACHMENT.Optic = {
    HideModel = Model("models/weapons/mwc/c_iw5_dragunov_scope_hide.mdl"),
    LensHideMaterial = Material("models/mwc/iw5_dragunov/lens_rt"),
    LensBodygroup = "lens",
    FOV = 15,
    Thermal = false,
    HideWeapon = false
}
ATTACHMENT.Reticle = {
    Material = Material("models/mwc/iw5_sniper/overlay_svd"),
    Size = 3522.0,
    Surround = Color(0, 0, 0, 255),
    Color = Color(255, 255, 255, 255),
    Attachment = "reticle"
}
ATTACHMENT.Overlay2D = {Width = 480, Height = 480, Layers = {{Material = "models/mwc/iw5_sniper/overlay_svd"}}}
