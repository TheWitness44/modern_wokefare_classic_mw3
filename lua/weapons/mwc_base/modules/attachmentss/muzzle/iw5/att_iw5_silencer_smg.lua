-- MW3's SMG Suppressor (viewmodel_silencer_02 / weapon_silencer_02).
ATTACHMENT.Base = "att_muzzle"
ATTACHMENT.Name = "Silencer (MW3 SMG)"
ATTACHMENT.Description = "Suppresses muzzle flash and firing sound. Reduces effective range."
ATTACHMENT.Model = Model("models/weapons/mwc/c_iw5_silencer_smg.mdl")
ATTACHMENT.WorldModel = Model("models/weapons/mwc/w_iw5_silencer_smg.mdl")
ATTACHMENT.Icon = Material("mwc/icons/mw3_shared/weapon_attachment_silencer.png")
ATTACHMENT.SourceGame = "iw5"
ATTACHMENT.GameExclusive = true
ATTACHMENT.GhostsFamily = "silencer"
ATTACHMENT.Bodygroups = {}
ATTACHMENT.AttachmentBodygroups = {}

local BaseClass = MWC_GetAttachmentBaseClass(ATTACHMENT.Base)

function ATTACHMENT:Stats(weapon)
    BaseClass.Stats(self, weapon)
    weapon.ParticleEffects.MuzzleFlash = weapon.ParticleEffects.MuzzleFlash_Suppressed or "mwb_suppressor_0"
    weapon.Primary.Sound = weapon.SuppressedSound or Sound("mwc_iw5.silenced.smg")
    weapon.Primary.AdsSound = weapon.Primary.Sound
    if weapon.SuppressedTrailingSound then
        weapon.Primary.TrailingSound = weapon.SuppressedTrailingSound
    elseif weapon.Primary.TrailingSound then
        weapon.Primary.TrailingSound = false
    end
    weapon.Bullet.DropOffStartRange = weapon.Bullet.DropOffStartRange * 0.75
    weapon.Bullet.EffectiveRange = weapon.Bullet.EffectiveRange * 0.75
end

function ATTACHMENT:PostInitModels(weapon)
    if CLIENT and IsValid(self.m_TpModel) and self.WorldModel ~= nil then
        self.m_TpModel:SetModel(self.WorldModel)
    end
end
