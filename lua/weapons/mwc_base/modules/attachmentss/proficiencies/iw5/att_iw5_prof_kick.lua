-- MW3 Kick proficiency (specialty_marksman): reduces recoil by 20%.
require("mwc_recoil")
ATTACHMENT.Base = "att_iw5_proficiency"
ATTACHMENT.Name = "Kick"
ATTACHMENT.Description = "Reduced recoil."
ATTACHMENT.Icon = Material("mwc/icons/mw3_shared/proficiency_kick.png")
ATTACHMENT.SourceGame = "iw5"
ATTACHMENT.GameExclusive = true

local BaseClass = MWC_GetAttachmentBaseClass(ATTACHMENT.Base)

function ATTACHMENT:Stats(weapon)
    BaseClass.Stats(self, weapon)
    if weapon.Recoil and weapon.Recoil.ViewKick then
        weapon.Recoil = table.Copy(weapon.Recoil)
        mwc_recoil.ScaleViewKick(weapon, 0.8)
    end
end
