-- MW3's ACOG Scope (viewmodel_acog / weapon_acog).
require("mwc_scopes")

ATTACHMENT.Base = "att_sight"
ATTACHMENT.Name = "ACOG Scope (MW3)"
ATTACHMENT.Description = "Enhanced zoom ACOG scope."
ATTACHMENT.Model = Model("models/weapons/mwc/c_iw5_acog.mdl")
ATTACHMENT.WorldModel = Model("models/weapons/mwc/w_iw5_acog.mdl")
ATTACHMENT.Icon = Material("mwc/icons/mw3_shared/weapon_attachment_acog.png")
ATTACHMENT.AimPos = Vector(0, 0, 0)
ATTACHMENT.AimAng = Angle(0, 0, 0)
ATTACHMENT.AdsMotion = "acog"
ATTACHMENT.Bodygroups = {sight = 1}
ATTACHMENT.AttachmentBodygroups = {}
ATTACHMENT.Reticle = {
    Material = Material("models/mwc/iw5_acog/acog_reticle", "noclamp nocull smooth"),
    Size = 22,
    Distance = 100,
    Color = Color(255, 255, 255, 255),
    Attachment = "reticle",
    MountBone = "tag_acog_2",
    LocalOffset = Vector(-0.16058, 0, 1.27395)
}

local BaseClass = MWC_GetAttachmentBaseClass(ATTACHMENT.Base)

function ATTACHMENT:Stats(weapon)
    BaseClass.Stats(self, weapon)
    weapon.Zoom.GhostsADSFOV = 30
    weapon.Zoom.FovMultiplier = 30 / 65
    weapon.Zoom.CanHoldBreath = false
    local aimedFov = weapon.AimViewModelFOV or weapon.HipViewModelFOV or weapons.GetStored("mwc_base").ViewModelFOV
    weapon.Zoom.ViewModelFovMultiplier = 30 / aimedFov
end

function ATTACHMENT:PostInitModels(weapon)
    if CLIENT and self.VElement == nil and IsValid(self.m_TpModel) and self.WorldModel ~= nil then
        self.m_TpModel:SetModel(self.WorldModel)
    end
end

function ATTACHMENT:Render(weapon, model)
    BaseClass.Render(self, weapon)
    local ret = self.Reticle
    local vm = weapon:GetViewModel()
    local bone = self.VElement == nil and IsValid(vm) and vm:LookupBone(ret.MountBone)
    if not bone then
        mwc_scopes.DrawAttachmentDot(self, weapon)
        return
    end
    local frame = vm:GetBoneMatrix(bone)
    local origin = frame and LocalToWorld(ret.LocalOffset, angle_zero, frame:GetTranslation(), frame:GetAngles())
    if origin then
        mwc_scopes.DrawCollimatedDot(self, weapon, origin, frame)
    end
end
