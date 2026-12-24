-- MW3's sniper scopes: each sniper names its own scope in SWEP.IW5Scope = {Model, WorldModel, HideModel, LensMaterial,
-- Overlay, FOV, Size, AimPos, Icon}. Standalone cross-sniper scopes inherit from this file with UseWeaponIW5Scope = false.
ATTACHMENT.Base = "att_optic"
ATTACHMENT.Magnification = 6
ATTACHMENT.GhostsVariableZoomFOVs = {25, 15, 8}
ATTACHMENT.UseWeaponIW5Scope = true
ATTACHMENT.Name = "Sniper Scope"
ATTACHMENT.Description = "Factory sniper scope."
ATTACHMENT.Model = Model("models/weapons/mwc/c_iw5_msr_scope.mdl")
ATTACHMENT.WorldModel = Model("models/weapons/mwc/w_iw5_msr_scope.mdl")
ATTACHMENT.Icon = Material("mwc/icons/iw5_attach_scope.png")
ATTACHMENT.Bodygroups = {}
ATTACHMENT.AttachmentBodygroups = {}
ATTACHMENT.AimPos = Vector(0, 0, 0)
ATTACHMENT.AimAng = Angle(0, 0, 0)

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

local BaseClass = MWC_GetAttachmentBaseClass(ATTACHMENT.Base)

function ATTACHMENT:Init(weapon)
    local scope = self.UseWeaponIW5Scope and weapon.IW5Scope or nil
    if scope then
        self.Model = scope.Model
        self.WorldModel = scope.WorldModel
        self.Icon = scope.Icon or self.Icon
        self.AimPos = Vector(scope.AimPos)
        self.Optic = table.Copy(self.Optic)
        self.Optic.HideModel = scope.HideModel
        self.Optic.LensHideMaterial = scope.LensMaterial
        self.Optic.FOV = scope.FOV or 15
        self.Reticle = table.Copy(self.Reticle)
        self.Reticle.Size = scope.Size
        if scope.Overlay then
            self.Reticle.Material = Material(scope.Overlay)
            self.Overlay2D = {Width = 480, Height = 480, Layers = {{Material = scope.Overlay}}}
        end
    end
    BaseClass.Init(self, weapon)
end

function ATTACHMENT:PostInitModels(weapon)
    BaseClass.PostInitModels(self, weapon)
    if CLIENT and self.VElement == nil and IsValid(self.m_TpModel) and self.WorldModel ~= nil then
        self.m_TpModel:SetModel(self.WorldModel)
    end
end

function ATTACHMENT:Stats(weapon)
    BaseClass.Stats(self, weapon)
    weapon.Animations.Ads_In.Fps = weapon.Animations.Ads_In.Fps * 0.9
    weapon.Animations.Ads_Out.Fps = weapon.Animations.Ads_Out.Fps * 0.9
    weapon.Zoom.ViewModelFovMultiplier = weapon.Zoom.ViewModelFovMultiplier * 0.5
    weapon.Zoom.GhostsADSFOV = self.Optic.FOV
    weapon.Zoom.FovMultiplier = self.Optic.FOV / 65
    weapon.Zoom.CanHoldBreath = true
end

function ATTACHMENT:PostProcess(weapon)
    BaseClass.PostProcess(self, weapon)
    if weapon.Recoil.AdsShakeMultiplier then
        weapon.Recoil.AdsShakeMultiplier = weapon.Recoil.AdsShakeMultiplier * 0.25
    end
end
