ATTACHMENT.Base = "att_iw5_scope"
ATTACHMENT.UseWeaponIW5Scope = false
ATTACHMENT.Name = "MSR Scope"
ATTACHMENT.Description = "Factory scope of the MSR."
ATTACHMENT.Model = Model("models/weapons/mwc/c_iw5_msr_scope.mdl")
ATTACHMENT.WorldModel = Model("models/weapons/mwc/w_iw5_msr_scope.mdl")
ATTACHMENT.Icon = Material("mwc/icons/mw3_msr/weapon")
ATTACHMENT.AimPos = Vector(0.0112, 1.7512, 0.0264)
ATTACHMENT.Optic = {
    HideModel = Model("models/weapons/mwc/c_iw5_msr_scope_hide.mdl"),
    LensHideMaterial = Material("models/mwc/iw5_msr/lens_rt"),
    LensBodygroup = "lens",
    FOV = 15,
    Thermal = false,
    HideWeapon = false
}
ATTACHMENT.Reticle = {
    Material = Material("models/mwc/iw5_sniper/overlay_us"),
    Size = 4326.4,
    Surround = Color(0, 0, 0, 255),
    Color = Color(255, 255, 255, 255),
    Attachment = "reticle"
}
ATTACHMENT.Overlay2D = {Width = 480, Height = 480, Layers = {{Material = "models/mwc/iw5_sniper/overlay_us"}}}
