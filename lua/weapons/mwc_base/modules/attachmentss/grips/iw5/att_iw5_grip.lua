-- MW3's LMG Foregrip (viewmodel_remington_foregrip / weapon_remington_foregrip).
ATTACHMENT.Base = "att_grip"
ATTACHMENT.Name = "Grip (MW3)"
ATTACHMENT.Description = "Vertical foregrip that reduces recoil by 25%, at the cost of +50ms ADS time."
ATTACHMENT.Model = Model("models/weapons/mwc/c_iw5_grip.mdl")
ATTACHMENT.WorldModel = Model("models/weapons/mwc/w_iw5_grip.mdl")
ATTACHMENT.Icon = Material("mwc/icons/mw3_shared/weapon_attachment_grip.png")
ATTACHMENT.SourceGame = "iw5"
ATTACHMENT.GameExclusive = true
ATTACHMENT.GhostsFamily = "grip"
ATTACHMENT.Bodygroups = {}
ATTACHMENT.AttachmentBodygroups = {}

local BaseClass = MWC_GetAttachmentBaseClass(ATTACHMENT.Base)

local function addAdsDelay(anims, delta)
    if not istable(anims) then return end
    for _, key in ipairs({"Ads_In", "Ads_Out"}) do
        local anim = anims[key]
        if istable(anim) and isnumber(anim.Length) then
            anim.Length = anim.Length + delta
        end
    end
end

function ATTACHMENT:Stats(weapon)
    BaseClass.Stats(self, weapon)
    if weapon.Recoil and weapon.Recoil.ViewKick then
        weapon.Recoil = table.Copy(weapon.Recoil)
        for _, mode in ipairs({"Hip", "Ads"}) do
            local vk = weapon.Recoil.ViewKick[mode]
            if vk then
                vk.Pitch = {vk.Pitch[1] * 0.75, vk.Pitch[2] * 0.75}
                vk.Yaw = {vk.Yaw[1] * 0.75, vk.Yaw[2] * 0.75}
            end
        end
    end
    -- +50ms slower ADS (applied to both base Animations and GhostsAnimationSets.grip since ConfigureAnimations runs after Stats)
    addAdsDelay(weapon.Animations, 0.05)
    if weapon.GhostsAnimationSets and weapon.GhostsAnimationSets.grip then
        weapon.GhostsAnimationSets = table.Copy(weapon.GhostsAnimationSets)
        addAdsDelay(weapon.GhostsAnimationSets.grip, 0.05)
    end
end

function ATTACHMENT:PostInitModels(weapon)
    if CLIENT and IsValid(self.m_TpModel) and self.WorldModel ~= nil then
        self.m_TpModel:SetModel(self.WorldModel)
    end
end
