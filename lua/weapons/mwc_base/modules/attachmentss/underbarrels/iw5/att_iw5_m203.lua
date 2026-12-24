-- MW3's M203 underbarrel 40mm grenade launcher (viewmodel_m203 / weapon_m203).
ATTACHMENT.Base = "att_underbarrel_gl"
ATTACHMENT.Name = "M203 (MW3)"
ATTACHMENT.Description = "An underbarrel 40mm grenade launcher. The underbarrel key switches to it."
ATTACHMENT.Model = Model("models/weapons/mwc/c_iw5_m203.mdl")
ATTACHMENT.WorldModel = Model("models/weapons/mwc/w_iw5_m203.mdl")
ATTACHMENT.Icon = Material("mwc/icons/mw3_shared/weapon_attachment_m203.png")
ATTACHMENT.SourceGame = "iw5"
ATTACHMENT.GameExclusive = true
ATTACHMENT.GhostsFamily = "m203"
ATTACHMENT.Bodygroups = {bottom = 1}
ATTACHMENT.AttachmentBodygroups = {}

local BaseClass = MWC_GetAttachmentBaseClass(ATTACHMENT.Base)

local AMMO, CLIP, SPARE = "SMG1_Grenade", 1, 1
local SPEED, ARM_DISTANCE = 2400, 375
local FIRE_TIME = 0.3

function ATTACHMENT:Stats(weapon)
    BaseClass.Stats(self, weapon)
    local times = weapon.GhostsUnderbarrelFireTime
    weapon.Secondary.Automatic = false
    weapon.Secondary.Ammo = AMMO
    weapon.Secondary.ClipSize = CLIP
    weapon.Secondary.RPM = 60 / (times and times.m203 or FIRE_TIME)
    weapon.Secondary.Sound = Sound("mwc_iw5.m203.fire")
end

function ATTACHMENT:PostProcess(weapon)
    BaseClass.PostProcess(self, weapon)
    local secondary = weapon.Secondary
    secondary.Bullet = nil
    secondary.Projectile = {Class = "mg_m320_grenade", Speed = SPEED, ArmTime = ARM_DISTANCE / SPEED}
    secondary.Cone = {Hip = 0, Increase = 0, Max = 0}
    secondary.TranslateAnimations = {
        Holster = "Underbarrel_Holster", Draw = "Underbarrel_Draw", Equip = "Underbarrel_Draw",
        Inspect = "Underbarrel_Idle", Inspect_Empty = "Underbarrel_Idle",
        Sprint_In = "Underbarrel_Sprint_In", Sprint_Loop = "Underbarrel_Sprint_Loop",
        Sprint_Out = "Underbarrel_Sprint_Out", Underbarrel_Fire = "Underbarrel_Fire"
    }
    local owner = weapon:GetOwner()
    if SERVER and weapon.m_IW5Underbarrel ~= self.ClassName and IsValid(owner) and owner.GiveAmmo ~= nil then
        weapon.m_IW5Underbarrel = self.ClassName
        weapon:SetClip2(CLIP)
        if not weapon.m_M203AmmoGiven then
            owner:GiveAmmo(SPARE, AMMO)
            weapon.m_M203AmmoGiven = true
        end
    end
end

function ATTACHMENT:PostInitModels(weapon)
    if CLIENT and IsValid(self.m_TpModel) and self.WorldModel ~= nil then
        self.m_TpModel:SetModel(self.WorldModel)
    end
end
