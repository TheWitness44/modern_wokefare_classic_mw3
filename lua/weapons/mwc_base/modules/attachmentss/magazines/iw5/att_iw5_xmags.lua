-- MW3's Extended Mags (+50% magazine capacity).
ATTACHMENT.Base = "att_magazine"
ATTACHMENT.Name = "Extended Mags (MW3)"
ATTACHMENT.Description = "Increases magazine capacity by 50%."
ATTACHMENT.Icon = Material("mwc/icons/mw3_shared/weapon_attachment_xmags.png")

local BaseClass = MWC_GetAttachmentBaseClass(ATTACHMENT.Base)

function ATTACHMENT:Stats(weapon)
    BaseClass.Stats(self, weapon)
    weapon.Primary.ClipSize = math.floor(weapon.Primary.ClipSize * 1.5)
    weapon.Primary.DefaultClip = weapon.Primary.ClipSize * 4
end
