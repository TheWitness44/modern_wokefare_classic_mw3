-- MW3 Speed proficiency (specialty_lightweight): increases movement speed by 10%.
ATTACHMENT.Base = "att_iw5_proficiency"
ATTACHMENT.Name = "Speed"
ATTACHMENT.Description = "Faster movement speed."
ATTACHMENT.Icon = Material("mwc/icons/mw3_shared/proficiency_speed.png")
ATTACHMENT.SourceGame = "iw5"
ATTACHMENT.GameExclusive = true

local BaseClass = MWC_GetAttachmentBaseClass(ATTACHMENT.Base)

function ATTACHMENT:Stats(weapon)
    BaseClass.Stats(self, weapon)
    weapon.MoveSpeedMultiplier = (weapon.MoveSpeedMultiplier or 1) * 1.1
end
