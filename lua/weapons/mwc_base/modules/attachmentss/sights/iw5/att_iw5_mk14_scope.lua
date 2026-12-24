ATTACHMENT.Base = "att_optic"
ATTACHMENT.Magnification = 6
ATTACHMENT.GhostsVariableZoomFOVs = {25, 15, 8}
ATTACHMENT.Name = "MK14 Scope"
ATTACHMENT.Description = "Factory scope of the MK14."
ATTACHMENT.Model = Model("models/weapons/mwc/c_iw5_mk14_scope.mdl")
ATTACHMENT.WorldModel = Model("models/weapons/mwc/w_iw5_mk14_scope.mdl")
ATTACHMENT.Icon = Material("mwc/icons/iw5_attach_scope.png")

ATTACHMENT.Bodygroups = {}
ATTACHMENT.AttachmentBodygroups = {}

ATTACHMENT.AimPos = Vector(-0.0065, -1.0602, -1.0147)
ATTACHMENT.AimAng = Angle(0, 0, 0)

ATTACHMENT.Optic = {
    HideModel = Model("models/weapons/mwc/c_iw5_mk14_scope_hide.mdl"),
    LensHideMaterial = Material("models/mwc/iw5_mk14_scope/lens_rt"),
    LensBodygroup = "lens",
    FOV = 15,
    Thermal = false,
    HideWeapon = false
}

ATTACHMENT.Reticle = {
    Material = Material("models/mwc/iw5_mk14_scope/overlay"),
    Size = 4030,
    Color = Color(255, 255, 255, 255),
    Attachment = "reticle",
    Surround = Color(0, 0, 0, 255)
}

ATTACHMENT.Overlay2D = {Width = 480, Height = 480, Layers = {{Material = "models/mwc/iw5_mk14_scope/overlay"}}}

local BaseClass = MWC_GetAttachmentBaseClass(ATTACHMENT.Base)

function ATTACHMENT:PostInitModels(weapon)
    BaseClass.PostInitModels(self, weapon)
    if CLIENT and self.VElement == nil and IsValid(self.m_TpModel) and self.WorldModel ~= nil then
        self.m_TpModel:SetModel(self.WorldModel)
    end
end

function ATTACHMENT:Stats(weapon)
    BaseClass.Stats(self, weapon)
    weapon.Animations.Ads_In.Fps = weapon.Animations.Ads_In.Fps * 300 / 360
    weapon.Animations.Ads_Out.Fps = weapon.Animations.Ads_Out.Fps * 300 / 360
    weapon.Zoom.ViewModelFovMultiplier = weapon.Zoom.ViewModelFovMultiplier * 0.5
    weapon.Zoom.GhostsADSFOV = self.Optic.FOV
    weapon.Zoom.FovMultiplier = self.Optic.FOV / 65
    if weapon.IWIdle then
        weapon.IWIdle.Ads.Amount, weapon.IWIdle.Ads.Speed = 20, 1.5
        weapon.IWIdle.CrouchFactor, weapon.IWIdle.ProneFactor = 1, 1
        weapon.IWIdle.AdsLerp = {Start = 0, Time = 0}
    end
    weapon.Zoom.CanHoldBreath = true
end
