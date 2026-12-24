-- MW3's M320 GLM underbarrel launcher (MW3 MP's gl_mp), built from MW3's own models (Saluki: viewmodel_m320 and
-- weapon_m320; CoDTools/mwc_mw3_mk14_20261009). It bonemerges onto the gun's tag_m320, whose slide and shell joints the
-- gun's own clips move: its GhostsAnimationSets.m320 holds the rifle's m14_gl clips while it's fitted, and the
-- launcher's own switch, shot and reload (mwc_ghosts_attachments.ConfigureAnimations). gl_mp gives one grenade loaded
-- and one spare (iMaxAmmo 1), a 300 ms shot, the grenade (mg_m320_grenade: 2400 units/s, 10 up, armed past 375) and the
-- launcher's kick (att_underbarrel_gl's); as with every mg_base underbarrel, it doesn't aim.
ATTACHMENT.Base = "att_underbarrel_gl"
ATTACHMENT.Name = "M320 GLM"
ATTACHMENT.Description = "An underbarrel 40mm grenade launcher. The underbarrel key switches to it."
ATTACHMENT.Model = Model("models/weapons/mwc/c_m320.mdl")
ATTACHMENT.WorldModel = Model("models/weapons/mwc/w_m320.mdl")
ATTACHMENT.Icon = Material("mwc/icons/iw5_attach_m320.png")
-- its clips exist only for MW3's guns
ATTACHMENT.SourceGame = "iw5"
ATTACHMENT.GameExclusive = true
ATTACHMENT.GhostsFamily = "m320"
-- the battle rifle's bipod folds away for it ("bottom" 1)
ATTACHMENT.Bodygroups = {bottom = 1}
ATTACHMENT.AttachmentBodygroups = {}

local BaseClass = MWC_GetAttachmentBaseClass(ATTACHMENT.Base)

local AMMO, CLIP, SPARE = "SMG1_Grenade", 1, 1
-- iProjectileSpeed, and iProjectileActivateDist as a time at that speed
local SPEED, ARM_DISTANCE = 2400, 375
-- gl_mp's iFireTime, for a gun without its own
local FIRE_TIME = 0.3

function ATTACHMENT:Stats(weapon)
    BaseClass.Stats(self, weapon)
    local times = weapon.GhostsUnderbarrelFireTime
    weapon.Secondary.Automatic = false
    weapon.Secondary.Ammo = AMMO
    weapon.Secondary.ClipSize = CLIP
    weapon.Secondary.RPM = 60 / (times and times.m320 or FIRE_TIME)
    weapon.Secondary.Sound = Sound("mwc_iw5.m320.fire")
end

-- The tables go on whole, on the weapon itself: a rebuild merges the stats into the old tables, so another
-- underbarrel's values would otherwise stay behind
function ATTACHMENT:PostProcess(weapon)
    BaseClass.PostProcess(self, weapon)
    local secondary = weapon.Secondary
    secondary.Bullet = nil
    secondary.Projectile = {Class = "mg_m320_grenade", Speed = SPEED, ArmTime = ARM_DISTANCE / SPEED}
    secondary.Cone = {Hip = 0, Increase = 0, Max = 0}
    -- the animations while the launcher is up; the fire task's "Underbarrel_Fire" goes through this too, hence its
    -- identity entry
    secondary.TranslateAnimations = {
        Holster = "Underbarrel_Holster", Draw = "Underbarrel_Draw", Equip = "Underbarrel_Draw",
        Inspect = "Underbarrel_Idle", Inspect_Empty = "Underbarrel_Idle",
        Sprint_In = "Underbarrel_Sprint_In", Sprint_Loop = "Underbarrel_Sprint_Loop",
        Sprint_Out = "Underbarrel_Sprint_Out", Underbarrel_Fire = "Underbarrel_Fire"
    }

    -- loaded when it's fitted, with the spare once per weapon
    local owner = weapon:GetOwner()
    if SERVER and weapon.m_IW5Underbarrel ~= self.ClassName and IsValid(owner) and owner.GiveAmmo ~= nil then
        weapon.m_IW5Underbarrel = self.ClassName
        weapon:SetClip2(CLIP)
        if not weapon.m_M320AmmoGiven then
            owner:GiveAmmo(SPARE, AMMO)
            weapon.m_M320AmmoGiven = true
        end
    end
end

-- MW3 has separate view and world models, where mg_base reuses Model in third person
function ATTACHMENT:PostInitModels(weapon)
    if CLIENT and IsValid(self.m_TpModel) and self.WorldModel ~= nil then
        self.m_TpModel:SetModel(self.WorldModel)
    end
end
