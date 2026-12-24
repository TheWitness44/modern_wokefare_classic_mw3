-- Removes the PSO-1 scope on the MW3 Dragunov to aim with its built-in tangent iron sights.
---@diagnostic disable: undefined-global
ATTACHMENT.Base = "att_sight"
ATTACHMENT.Name = "Iron Sights"
ATTACHMENT.Description = "Removes the PSO-1 scope to aim with the Dragunov's built-in iron sights."
ATTACHMENT.Icon = Material("mwc/icons/mw2_famas/weapon_attachment_alt_irons.png")
ATTACHMENT.Bodygroups = {rail = 0}
ATTACHMENT.AttachmentBodygroups = {}

local BaseClass = MWC_GetAttachmentBaseClass(ATTACHMENT.Base)

function ATTACHMENT:Stats(weapon)
    BaseClass.Stats(self, weapon)
    weapon.ViewModelOffsets.Aim.Pos = weapon.ViewModelOffsets.Aim.Pos + Vector(0.0067, -4.9083, 1.0205)
    weapon.Zoom.FovMultiplier = 55 / 65
    weapon.Zoom.GhostsADSFOV = false
    weapon.Zoom.CanHoldBreath = false
    weapon.Animations.Ads_In.Fps = weapon.Animations.Ads_In.Fps * 1.35
    weapon.Animations.Ads_Out.Fps = weapon.Animations.Ads_Out.Fps * 1.35
end
