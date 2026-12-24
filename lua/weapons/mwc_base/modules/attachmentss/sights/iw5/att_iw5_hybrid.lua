-- MW3's Hybrid Sight (viewmodel_magnifier / weapon_magnifier: EOTech + flip-to-side 2x magnifier).
require("mwc_scopes")

ATTACHMENT.Base = "att_sight_reticle"
ATTACHMENT.HybridViewModelFovMultiplier = 0.85
ATTACHMENT.Name = "Hybrid Sight (MW3)"
ATTACHMENT.Description = "4x scope with attached reflex sight."
ATTACHMENT.Model = Model("models/weapons/mwc/c_iw5_hybrid.mdl")
ATTACHMENT.WorldModel = Model("models/weapons/mwc/w_iw5_hybrid.mdl")
ATTACHMENT.Icon = Material("mwc/icons/mw3_shared/weapon_attachment_hybrid.png")
ATTACHMENT.AimPos = Vector(0, 0, 0)
ATTACHMENT.AimAng = Angle(0, 0, 0)
ATTACHMENT.AdsMotion = "hybrid"
ATTACHMENT.Bodygroups = {sight = 1}
ATTACHMENT.AttachmentBodygroups = {}

local RETICLE = {
    Material = Material("models/mwc/iw4_eotech/reticle", "noclamp nocull smooth"),
    Size = 12.5,
    Distance = 100,
    Color = Color(255, 255, 255, 255),
    Attachment = "reticle",
    MountBone = "tag_magnifier",
    LocalOffset = Vector(2.24699, 0.00098, 1.45323)
}

ATTACHMENT.Reticle = RETICLE
ATTACHMENT.ReticleHybrid = {
    Material = RETICLE.Material,
    Size = RETICLE.Size,
    Distance = RETICLE.Distance,
    Color = RETICLE.Color,
    Attachment = RETICLE.Attachment,
    MountBone = RETICLE.MountBone,
    LocalOffset = RETICLE.LocalOffset,
    OnAnimation = "Hybrid_Scope_Up",
    OffAnimation = "Hybrid_Scope_Down",
    OnSwitchDelay = 20 / 30,
    OffSwitchDelay = 11 / 30,
    SwitchDuration = 0.20
}

local BaseClass = MWC_GetAttachmentBaseClass(ATTACHMENT.Base)

function ATTACHMENT:Stats(weapon)
    BaseClass.Stats(self, weapon)
    weapon.Zoom.GhostsADSFOV = 30
    weapon.Zoom.GhostsADSFOVAlt = 50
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

function ATTACHMENT:Render(weapon)
    if self.VElement ~= nil and IsValid(self.m_Model) then
        local flipBone = self.m_Model:LookupBone("j_flip")
        if flipBone then
            self.m_Model:ManipulateBoneAngles(flipBone, Angle(0, 0, 113.246 * weapon:GetAimModeDelta()))
        end
    end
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
