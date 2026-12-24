-- MW3 Akimbo attachment (uses mwc_iw4/akimbo.lua dual-wield system).
ATTACHMENT.Base = "att_iw4_none_akimbo"
ATTACHMENT.Name = "Akimbo (MW3)"
ATTACHMENT.Description = "Hip fire two weapons independently. Disables aiming down sights."
ATTACHMENT.Icon = Material("mwc/icons/mw3_shared/weapon_attachment_akimbo.png")
ATTACHMENT.GhostsFamily = "iw4_akimbo"

local BaseClass = MWC_GetAttachmentBaseClass(ATTACHMENT.Base)

local function scaleSpread(weapon, akimbo, single)
    for stance, range in pairs(akimbo) do
        local own, base = weapon.IWSpread[stance], single[stance]
        if own and base then
            for i = 1, 2 do own[i] = own[i] * range[i] / base[i] end
        end
    end
end

function ATTACHMENT:Stats(weapon)
    BaseClass.Stats(self, weapon)
    weapon.Akimbo = true
    local akimbo = weapon.AkimboStats
    if not akimbo then return end
    local single = weapons.GetStored(weapon.ClassName)
    if akimbo.IWSpread and weapon.IWSpread and single and single.IWSpread then
        weapon.IWSpread = table.Copy(weapon.IWSpread)
        scaleSpread(weapon, akimbo.IWSpread, single.IWSpread)
    end
    if akimbo.MaxAmmo and weapon.Primary.MaxAmmo and single and single.Primary.MaxAmmo then
        weapon.Primary.MaxAmmo = math.Round(weapon.Primary.MaxAmmo * akimbo.MaxAmmo / single.Primary.MaxAmmo)
    end
    for field, value in pairs(akimbo.IWMotion or {}) do
        weapon.IWMotion[field] = table.Copy(value)
    end
end
