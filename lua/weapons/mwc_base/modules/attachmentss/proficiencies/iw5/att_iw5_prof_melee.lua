-- MW3 Melee proficiency (specialty_fastermelee): increases melee attack and recovery speed by 25%.
ATTACHMENT.Base = "att_iw5_proficiency"
ATTACHMENT.Name = "Melee"
ATTACHMENT.Description = "Faster melee attack and recovery."
ATTACHMENT.Icon = Material("mwc/icons/mw3_shared/proficiency_melee.png")
ATTACHMENT.SourceGame = "iw5"
ATTACHMENT.GameExclusive = true

local BaseClass = MWC_GetAttachmentBaseClass(ATTACHMENT.Base)

function ATTACHMENT:Stats(weapon)
    BaseClass.Stats(self, weapon)
    weapon.MeleeSpeedMultiplier = (weapon.MeleeSpeedMultiplier or 1) * 1.25
end
