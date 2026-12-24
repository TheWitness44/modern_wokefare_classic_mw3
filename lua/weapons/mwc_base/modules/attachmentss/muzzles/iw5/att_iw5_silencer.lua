-- MW3's Silencer (viewmodel_silencer_01 / weapon_silencer_01).
ATTACHMENT.Base = "att_suppressor"
ATTACHMENT.Name = "Silencer (MW3)"
ATTACHMENT.Description = "Suppresses muzzle flash and firing sound."
ATTACHMENT.Model = Model("models/weapons/mwc/c_iw5_silencer.mdl")
ATTACHMENT.WorldModel = Model("models/weapons/mwc/w_iw5_silencer.mdl")
ATTACHMENT.Icon = Material("mwc/icons/mw3_shared/weapon_attachment_silencer.png")
ATTACHMENT.Bodygroups = {}
ATTACHMENT.AttachmentBodygroups = {}

local BaseClass = MWC_GetAttachmentBaseClass(ATTACHMENT.Base)

function ATTACHMENT:Stats(weapon)
    BaseClass.Stats(self, weapon)
    if weapon.ParticleEffects then
        weapon.ParticleEffects.MuzzleFlash = weapon.ParticleEffects.MuzzleFlash_Suppressed or "mwb_suppressor_0"
    end
    weapon.Primary.Sound = weapon.SuppressedSound or Sound("mwc_iw5.silenced.fire")
    weapon.Primary.AdsSound = weapon.Primary.Sound
    if weapon.SuppressedTrailingSound then
        weapon.Primary.TrailingSound = weapon.SuppressedTrailingSound
    elseif weapon.Primary.TrailingSound then
        weapon.Primary.TrailingSound = false
    end
    if weapon.Bullet then
        weapon.Bullet.EffectiveRange = (weapon.Bullet.EffectiveRange or 40) * 0.75
        weapon.Bullet.DropOffStartRange = (weapon.Bullet.DropOffStartRange or 20) * 0.75
    end
end

function ATTACHMENT:PostInitModels(weapon)
    if CLIENT and IsValid(self.m_TpModel) and self.WorldModel ~= nil then
        self.m_TpModel:SetModel(self.WorldModel)
    end
end
