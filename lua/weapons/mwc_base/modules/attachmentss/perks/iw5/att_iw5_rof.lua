-- MW3's Rapid Fire attachment (1.25x fire rate, wider hip spread).
ATTACHMENT.Base = "att_perk"
ATTACHMENT.Name = "Rapid Fire (MW3)"
ATTACHMENT.Description = "Increases rate of fire by 25%, at the cost of wider hip-fire spread."
ATTACHMENT.Icon = Material("mwc/icons/mw3_shared/weapon_attachment_rof.png")
ATTACHMENT.SourceGame = "iw5"
ATTACHMENT.GameExclusive = true

local BaseClass = MWC_GetAttachmentBaseClass(ATTACHMENT.Base)

function ATTACHMENT:Stats(weapon)
    BaseClass.Stats(self, weapon)
    weapon.Primary.RPM = math.Round(weapon.Primary.RPM * 1.25)
    if weapon.IWSpread then
        weapon.IWSpread = table.Copy(weapon.IWSpread)
        for _, k in ipairs({"Stand", "Ducked", "Prone"}) do
            if weapon.IWSpread[k] then
                weapon.IWSpread[k] = {weapon.IWSpread[k][1] * 1.15, weapon.IWSpread[k][2] * 1.15}
            end
        end
    end
end
