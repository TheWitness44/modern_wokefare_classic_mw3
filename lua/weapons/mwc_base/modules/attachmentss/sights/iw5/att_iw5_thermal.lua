-- MW3's Thermal Scope (viewmodel_thermal_scope / weapon_thermal_scope) through the shared 3x+ thermal RT optic pipeline.
ATTACHMENT.Base = "att_optic"
ATTACHMENT.Magnification = 6
ATTACHMENT.Name = "Thermal Scope (MW3)"
ATTACHMENT.Description = "Scope that detects enemy heat signatures."
ATTACHMENT.Model = Model("models/weapons/mwc/c_iw5_thermal.mdl")
ATTACHMENT.WorldModel = Model("models/weapons/mwc/w_iw5_thermal.mdl")
ATTACHMENT.Icon = Material("mwc/icons/mw3_shared/weapon_attachment_thermal.png")
ATTACHMENT.AimPos = Vector(0, 0, 0)
ATTACHMENT.AimAng = Angle(0, 0, 0)
ATTACHMENT.AdsMotion = "thermal"
ATTACHMENT.Bodygroups = {sight = 1}
ATTACHMENT.AttachmentBodygroups = {}

ATTACHMENT.Optic = {
    HideModel = Model("models/weapons/mwc/c_iw5_thermal_hide.mdl"),
    LensHideMaterial = Material("models/mwc/iw4_thermal/lens_rt"),
    LensBodygroup = "lens",
    FOV = 15,
    Thermal = true,
    ThermalStyle = "classic",
    HideWeapon = false
}

local OVERLAY_DARK = Material("models/mwc/iw4_thermal/overlay_dark")
ATTACHMENT.Reticle = {
    Material = OVERLAY_DARK,
    Layers = {
        {Material = OVERLAY_DARK, Color = Color(255, 255, 255, 255)},
        {Material = Material("models/mwc/iw4_thermal/overlay_glow"), Color = Color(255, 255, 255, 255)}
    },
    Size = 2850,
    Surround = Color(0, 0, 0, 255),
    Color = Color(255, 255, 255, 255),
    Attachment = "reticle"
}

ATTACHMENT.Overlay2D = {
    Width = 480,
    Height = 480,
    Layers = {
        {Material = "models/mwc/iw4_thermal/overlay_dark"},
        {Material = "models/mwc/iw4_thermal/overlay_glow", Additive = true}
    }
}

local BaseClass = MWC_GetAttachmentBaseClass(ATTACHMENT.Base)

function ATTACHMENT:PostInitModels(weapon)
    BaseClass.PostInitModels(self, weapon)
    if CLIENT and self.VElement == nil and IsValid(self.m_TpModel) and self.WorldModel ~= nil then
        self.m_TpModel:SetModel(self.WorldModel)
    end
end

function ATTACHMENT:Stats(weapon)
    BaseClass.Stats(self, weapon)
    weapon.Zoom.ViewModelFovMultiplier = weapon.Zoom.ViewModelFovMultiplier * 0.5
    weapon.Zoom.GhostsADSFOV = self.Optic.FOV
    weapon.Zoom.FovMultiplier = self.Optic.FOV / 65
    if weapon.IWIdle then
        weapon.IWIdle.Ads.Amount, weapon.IWIdle.Ads.Speed = 40, 1.5
        weapon.IWIdle.CrouchFactor, weapon.IWIdle.ProneFactor = 1, 1
    end
    weapon.Zoom.CanHoldBreath = true
end
