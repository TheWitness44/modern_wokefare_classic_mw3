-- MW3 Impact proficiency (specialty_bulletpenetration): doubles bullet penetration depth.
ATTACHMENT.Base = "att_iw5_proficiency"
ATTACHMENT.Name = "Impact"
ATTACHMENT.Description = "Greater bullet penetration through walls."
ATTACHMENT.Icon = Material("mwc/icons/mw3_shared/proficiency_impact.png")
ATTACHMENT.SourceGame = "iw5"
ATTACHMENT.GameExclusive = true

local BaseClass = MWC_GetAttachmentBaseClass(ATTACHMENT.Base)

function ATTACHMENT:Stats(weapon)
    BaseClass.Stats(self, weapon)
    if weapon.Bullet then
        weapon.Bullet.GhostsPenetrationMultiplier = (weapon.Bullet.GhostsPenetrationMultiplier or 1) * 2
        if weapon.Bullet.Penetration then
            weapon.Bullet.Penetration.Thickness = (weapon.Bullet.Penetration.Thickness or 12) * 2
        end
    end
end
