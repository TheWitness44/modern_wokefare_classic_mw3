-- MW3 Breath proficiency (specialty_holdbreathwhileads): enables holding breath while ADS on Assault Rifles.
ATTACHMENT.Base = "att_iw5_proficiency"
ATTACHMENT.Name = "Breath"
ATTACHMENT.Description = "Hold breath to steady aim while aiming down sights."
ATTACHMENT.Icon = Material("mwc/icons/mw3_shared/proficiency_breath.png")
ATTACHMENT.SourceGame = "iw5"
ATTACHMENT.GameExclusive = true

local BaseClass = MWC_GetAttachmentBaseClass(ATTACHMENT.Base)

function ATTACHMENT:Stats(weapon)
    BaseClass.Stats(self, weapon)
    if weapon.Zoom then
        weapon.Zoom.CanHoldBreath = true
    end
end
