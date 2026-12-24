-- MW3 Range proficiency (specialty_longerrange): increases effective damage range by 25%.
ATTACHMENT.Base = "att_iw5_proficiency"
ATTACHMENT.Name = "Range"
ATTACHMENT.Description = "Increased effective damage range."
ATTACHMENT.Icon = Material("mwc/icons/mw3_shared/proficiency_range.png")
ATTACHMENT.SourceGame = "iw5"
ATTACHMENT.GameExclusive = true

local BaseClass = MWC_GetAttachmentBaseClass(ATTACHMENT.Base)

function ATTACHMENT:Stats(weapon)
    BaseClass.Stats(self, weapon)
    if weapon.Bullet then
        if weapon.Bullet.DropOffStartRange then
            weapon.Bullet.DropOffStartRange = weapon.Bullet.DropOffStartRange * 1.25
        end
        if weapon.Bullet.EffectiveRange then
            weapon.Bullet.EffectiveRange = weapon.Bullet.EffectiveRange * 1.25
        end
    end
end
