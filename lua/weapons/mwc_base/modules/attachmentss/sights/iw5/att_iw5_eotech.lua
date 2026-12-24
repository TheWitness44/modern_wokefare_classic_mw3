-- MW3's Holographic Sight (viewmodel_eotech / weapon_eotech).
require("mwc_scopes")

ATTACHMENT.Base = "att_sight_1x"
ATTACHMENT.Name = "Holographic Sight (MW3)"
ATTACHMENT.Description = "Precision holographic sight."
ATTACHMENT.Model = Model("models/weapons/mwc/c_iw5_eotech.mdl")
ATTACHMENT.WorldModel = Model("models/weapons/mwc/w_iw5_eotech.mdl")
ATTACHMENT.Icon = Material("mwc/icons/mw3_shared/weapon_attachment_eotech.png")
ATTACHMENT.AimPos = Vector(0, 0, 0)
ATTACHMENT.AimAng = Angle(0, 0, 0)
ATTACHMENT.AdsMotion = "eotech"
ATTACHMENT.Bodygroups = {sight = 1}
ATTACHMENT.AttachmentBodygroups = {}
ATTACHMENT.Reticle = {
    Material = Material("models/mwc/iw4_eotech/reticle", "noclamp nocull smooth"),
    Size = 12.5,
    Distance = 100,
    Color = Color(255, 255, 255, 255),
    Attachment = "reticle",
    MountBone = "tag_eotech",
    LocalOffset = Vector(-0.59417, 0, 1.43491)
}

function ATTACHMENT:PostInitModels(weapon)
    if CLIENT and self.VElement == nil and IsValid(self.m_TpModel) and self.WorldModel ~= nil then
        self.m_TpModel:SetModel(self.WorldModel)
    end
end

function ATTACHMENT:Render(weapon)
    local ret = self.Reticle
    local vm = weapon:GetViewModel()
    local bone = self.VElement == nil and IsValid(vm) and vm:LookupBone(ret.MountBone)
    if not bone then
        mwc_scopes.DrawAttachmentDot(self, weapon)
        return
    end
    local frame = vm:GetBoneMatrix(bone)
    local origin = frame and LocalToWorld(ret.LocalOffset, angle_zero, frame:GetTranslation(), frame:GetAngles())
    mwc_scopes.DrawCollimatedDot(self, weapon, origin, frame)
end
