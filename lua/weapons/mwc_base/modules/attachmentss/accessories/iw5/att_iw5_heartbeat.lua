-- MW3's Heartbeat Sensor (viewmodel_heartbeat_iw5 / weapon_heartbeat_iw5).
require("mwc_heartbeat")

ATTACHMENT.Base = "att_accessory"
ATTACHMENT.Name = "Heartbeat Sensor (MW3)"
ATTACHMENT.Description = "A motion tracker mounted to the side of the weapon that pings nearby enemies."
ATTACHMENT.Model = Model("models/weapons/mwc/c_iw5_heartbeat.mdl")
ATTACHMENT.WorldModel = Model("models/weapons/mwc/w_iw5_heartbeat.mdl")
ATTACHMENT.Icon = Material("mwc/icons/mw3_shared/weapon_attachment_heartbeat.png")
ATTACHMENT.SourceGame = "iw5"
ATTACHMENT.GameExclusive = true
ATTACHMENT.Bodygroups = {}
ATTACHMENT.AttachmentBodygroups = {}

local BaseClass = MWC_GetAttachmentBaseClass(ATTACHMENT.Base)

function ATTACHMENT:Render(weapon, model, flags)
    BaseClass.Render(self, weapon)
    mwc_heartbeat.Draw(self, weapon, model, flags)
end

function ATTACHMENT:WorldModelRender(weapon)
end

function ATTACHMENT:PostInitModels(weapon)
    if CLIENT and IsValid(self.m_TpModel) and self.WorldModel ~= nil then
        self.m_TpModel:SetModel(self.WorldModel)
    end
end
