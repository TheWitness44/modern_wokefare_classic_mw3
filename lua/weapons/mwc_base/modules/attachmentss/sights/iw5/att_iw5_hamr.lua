-- MW3's HAMR Scope (viewmodel_hamr_hybrid / weapon_hamr_hybrid: 2x HAMR optic + top DeltaPoint reflex).
require("mwc_scopes")

ATTACHMENT.Base = "att_sight_reticle"
ATTACHMENT.Name = "HAMR Scope (MW3)"
ATTACHMENT.Description = "3x scope with mounted reflex sight."
ATTACHMENT.Model = Model("models/weapons/mwc/c_iw5_hamr.mdl")
ATTACHMENT.WorldModel = Model("models/weapons/mwc/w_iw5_hamr.mdl")
ATTACHMENT.Icon = Material("mwc/icons/mw3_shared/weapon_attachment_hamr.png")
ATTACHMENT.AimPos = Vector(0, 0, 0)
ATTACHMENT.AimAng = Angle(0, 0, 0)
---@diagnostic disable-next-line: undefined-global
ATTACHMENT.HybridOffset = {
    Pos = Vector(0, -1.5, -1.20),
    Angles = Angle(0, 0, 0)
}
ATTACHMENT.AdsMotion = "hamr_acog"
ATTACHMENT.HybridViewModelFovMultiplier = 0.85
ATTACHMENT.Bodygroups = {sight = 1}
ATTACHMENT.AttachmentBodygroups = {}

local HAMR_RETICLE = {
    Material = Material("models/mwc/iw5_hamr/hamr_reticle_collimated", "noclamp nocull smooth"),
    Size = 34,
    Distance = 100,
    Color = Color(255, 255, 255, 255),
    Attachment = "reticle",
    MountBone = "tag_hamr_hybrid",
    LocalOffset = Vector(0, 0, 0.9622)
}

local REFLEX_RETICLE = {
    Material = Material("models/mwc/ghosts_shared/reflex_reticle"),
    Size = 78.5,
    Distance = 100,
    Color = Color(255, 255, 255, 255),
    Attachment = "reticle_reflex",
    MountBone = "tag_hamr_hybrid",
    LocalOffset = Vector(0.7242, 0, 2.1245),
    OnAnimation = "Hamr_Switch_Off",
    OffAnimation = "Hamr_Switch_On",
    OnSwitchDelay = 13 / 30,
    OffSwitchDelay = 13 / 30,
    SwitchDuration = 0.20
}

ATTACHMENT.Reticle = HAMR_RETICLE
ATTACHMENT.ReticleHybrid = REFLEX_RETICLE

local BaseClass = MWC_GetAttachmentBaseClass(ATTACHMENT.Base)
local DIAL_REFLEX_ANG = Angle(90, 0, 0)

local function applyHamrDial(ent)
    if not ent.bRendering then return end
    local wep = ent:GetOwner()
    if not IsValid(wep) or not wep.GetSight then return end
    local sight = wep:GetSight()
    if not sight or sight.ClassName ~= "att_iw5_hamr" then return end

    local seqName = string.lower(ent:GetSequenceName(ent:GetSequence()) or "")
    -- task_aimmode plays OffAnimation (Hamr_Switch_On: 0 -> +90) when entering Reflex (AimMode == 1),
    -- and OnAnimation (Hamr_Switch_Off: 0 -> -90) when returning to 2x HAMR (AimMode == 0).
    if string.find(seqName, "switch_on", 1, true) ~= nil then return end
    local isSwitchOff = string.find(seqName, "switch_off", 1, true) ~= nil
    if not isSwitchOff and wep:GetAimMode() ~= 1 then return end

    local bone = ent:LookupBone("j_dial")
    if not bone then return end
    local parent = ent:GetBoneParent(bone)
    if parent < 0 then return end
    local own, base = ent:GetBoneMatrix(bone), ent:GetBoneMatrix(parent)
    if not own or not base then return end

    local relative = base:GetInverseTR() * own
    relative:Rotate(DIAL_REFLEX_ANG)
    ent:SetBoneMatrix(bone, base * relative)
end

local function ensureVmDialHook(vm)
    if not IsValid(vm) then return end
    vm._hamrDialFn = applyHamrDial
    if vm._hamrDialHooked then return end
    vm._hamrDialHooked = true
    vm:AddCallback("BuildBonePositions", function(ent)
        if ent._hamrDialFn then ent._hamrDialFn(ent) end
    end)
end

function ATTACHMENT:Stats(weapon)
    BaseClass.Stats(self, weapon)
    weapon.Zoom.GhostsADSFOV = 30
    weapon.Zoom.GhostsADSFOVAlt = 55
    weapon.Zoom.FovMultiplier = 30 / 65
    weapon.Zoom.CanHoldBreath = false
    local aimedFov = weapon.AimViewModelFOV or weapon.HipViewModelFOV or weapons.GetStored("mwc_base").ViewModelFOV
    weapon.Zoom.ViewModelFovMultiplier = 30 / aimedFov
end

function ATTACHMENT:PostInitModels(weapon)
    if not CLIENT then return end
    if self.VElement == nil and IsValid(self.m_TpModel) and self.WorldModel ~= nil then
        self.m_TpModel:SetModel(self.WorldModel)
    end
    ensureVmDialHook(weapon:GetViewModel())
end

function ATTACHMENT:Render(weapon)
    if self.VElement ~= nil and IsValid(self.m_Model) then
        local dialBone = self.m_Model:LookupBone("j_dial")
        if dialBone then
            self.m_Model:ManipulateBoneAngles(dialBone, Angle(90 * weapon:GetAimModeDelta(), 0, 0))
        end
    end
    ---@diagnostic disable-next-line: undefined-field
    local isReflex = weapon:GetAimModeDelta() > 0.3
    local ret = isReflex and self.ReticleHybrid or self.Reticle
    local vm = weapon:GetViewModel()
    ensureVmDialHook(vm)
    local bone = self.VElement == nil and IsValid(vm) and vm:LookupBone(ret.MountBone)
    local prevRet = self.Reticle
    self.Reticle = ret
    if not bone then
        mwc_scopes.DrawAttachmentDot(self, weapon)
        self.Reticle = prevRet
        return
    end
    local frame = vm:GetBoneMatrix(bone)
    local origin = frame and LocalToWorld(ret.LocalOffset, angle_zero, frame:GetTranslation(), frame:GetAngles())
    mwc_scopes.DrawCollimatedDot(self, weapon, origin, frame)
    self.Reticle = prevRet
end
