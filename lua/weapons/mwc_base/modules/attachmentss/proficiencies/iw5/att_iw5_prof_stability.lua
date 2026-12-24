-- MW3 Stability proficiency (specialty_reducedsway): reduces ADS idle sway by 50%.
require("mwc_breath")
ATTACHMENT.Base = "att_iw5_proficiency"
ATTACHMENT.Name = "Stability"
ATTACHMENT.Description = "Reduced sway while aiming down sights."
ATTACHMENT.Icon = Material("mwc/icons/mw3_shared/proficiency_stability.png")
ATTACHMENT.SourceGame = "iw5"
ATTACHMENT.GameExclusive = true

local BaseClass = MWC_GetAttachmentBaseClass(ATTACHMENT.Base)

function ATTACHMENT:Stats(weapon)
    BaseClass.Stats(self, weapon)
    if weapon.Zoom then
        weapon.Zoom.IdleSway = (weapon.Zoom.IdleSway or 1) * 0.5
    end
    if weapon.IWIdle and weapon.IWIdle.Ads then
        weapon.IWIdle = table.Copy(weapon.IWIdle)
        mwc_breath.ScaleAds(weapon.IWIdle, 0.5)
    end
end
