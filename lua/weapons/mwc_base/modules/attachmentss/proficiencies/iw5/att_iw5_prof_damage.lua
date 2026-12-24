-- MW3 Damage proficiency (specialty_moredamage): increases shotgun pellet damage by 40% (level.bulletDamageMod = 0.4).
ATTACHMENT.Base = "att_iw5_proficiency"
ATTACHMENT.Name = "Damage"
ATTACHMENT.Description = "Increased pellet damage."
ATTACHMENT.Icon = Material("mwc/icons/mw3_shared/proficiency_damage.png")
ATTACHMENT.SourceGame = "iw5"
ATTACHMENT.GameExclusive = true

local BaseClass = MWC_GetAttachmentBaseClass(ATTACHMENT.Base)

function ATTACHMENT:Stats(weapon)
    BaseClass.Stats(self, weapon)
    if weapon.Bullet and weapon.Bullet.Damage then
        weapon.Bullet.Damage[1] = math.Round(weapon.Bullet.Damage[1] * 1.4)
        weapon.Bullet.Damage[2] = math.Round(weapon.Bullet.Damage[2] * 1.4)
    end
end
