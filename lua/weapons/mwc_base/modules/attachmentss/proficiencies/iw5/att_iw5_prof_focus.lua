-- MW3 Focus proficiency (specialty_sharp_focus): reduces flinch when shot by 50% (setViewKickScale 0.50).
ATTACHMENT.Base = "att_iw5_proficiency"
ATTACHMENT.Name = "Focus"
ATTACHMENT.Description = "Reduced flinch when hit."
ATTACHMENT.Icon = Material("mwc/icons/mw3_shared/proficiency_focus.png")
ATTACHMENT.SourceGame = "iw5"
ATTACHMENT.GameExclusive = true

local BaseClass = MWC_GetAttachmentBaseClass(ATTACHMENT.Base)

function ATTACHMENT:Stats(weapon)
    BaseClass.Stats(self, weapon)
    weapon.FlinchMultiplier = (weapon.FlinchMultiplier or 1) * 0.5
end
