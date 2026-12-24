-- MW3 Tactical Knife attachment: a bolo knife in the left hand under the pistol, with the
-- gun's own tactical animation set (GhostsAnimationSets.iw4_tactical), ADS motion, knife bodygroup,
-- and fast melee (SWEP.QuickKnifeOwn).
ATTACHMENT.Base = "att_iw4_none_akimbo"
ATTACHMENT.Name = "Tactical Knife"
ATTACHMENT.Description = "Faster melee attack"
ATTACHMENT.Icon = Material("mwc/icons/mw2_shared/weapon_attachment_tactical.png")
ATTACHMENT.GhostsFamily = "iw4_tactical"

local BaseClass = MWC_GetAttachmentBaseClass(ATTACHMENT.Base)

function ATTACHMENT:Stats(weapon)
    BaseClass.Stats(self, weapon)
    weapon.Tactical = true
    local tactical = weapon.TacticalStats
    if not tactical then return end
    if tactical.Aim then
        weapon.ViewModelOffsets.Aim.Pos = Vector(tactical.Aim.Pos)
        weapon.ViewModelOffsets.Aim.Angles = Angle(tactical.Aim.Angles)
    end
    if tactical.Melee then
        weapon.QuickKnifeOwn = table.Copy(tactical.Melee)
    end
end
