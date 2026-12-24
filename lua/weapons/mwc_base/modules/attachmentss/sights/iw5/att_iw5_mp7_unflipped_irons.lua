-- MP7's folding HK iron sights flipped up (sight bodygroup 2 on c_iw5_mp7.mdl).
---@diagnostic disable: undefined-global
ATTACHMENT.Base = "att_sight"
ATTACHMENT.Name = "Unflipped Irons"
ATTACHMENT.Description = "Flips up the MP7's folding aperture iron sights."
ATTACHMENT.Icon = Material("mwc/icons/mw2_famas/weapon_attachment_alt_irons.png")
ATTACHMENT.Bodygroups = {sight = 2}
ATTACHMENT.AttachmentBodygroups = {}

local BaseClass = MWC_GetAttachmentBaseClass(ATTACHMENT.Base)

function ATTACHMENT:Stats(weapon)
    BaseClass.Stats(self, weapon)
    weapon.ViewModelOffsets.Aim.Pos = weapon.ViewModelOffsets.Aim.Pos + Vector(0, 1.0, -0.80)
end
