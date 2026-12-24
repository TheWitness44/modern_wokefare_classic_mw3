-- Base attachment for MW3 weapons whose own model carries a built-in weapon flashlight (G18 sight rail,
-- USP .45, MP7, FMG9 carry handle, XM25). Fitted by default in its own slot (RenderWithoutModel = true); the flashlight key toggles it.
require("mwc_utils")

ATTACHMENT.Base = "att_laser"
ATTACHMENT.Name = "Weapon Flashlight"
ATTACHMENT.Description = "Built-in weapon flashlight. Press the flashlight key to toggle it on and off."
ATTACHMENT.Icon = Material("mwc/attachments/icons/laser/icon_attachment_laser01.vmt")
ATTACHMENT.RenderWithoutModel = true

ATTACHMENT.BuiltinFlashlightOffset = Vector(0, 0, 0)
ATTACHMENT.BuiltinFlashlightBone = nil
ATTACHMENT.BuiltinFlashlightLeftBone = "lgun_tag_flash"
ATTACHMENT.RequireSight = false
ATTACHMENT.RequireNoSight = false

ATTACHMENT.Flashlight = {
    FlashlightMaterial = Material("effects/flashlight001.vmt"),
    Color = Color(255, 255, 255, 255),
    Attachment = "muzzle"
}
ATTACHMENT.LightFlags = {"FlashlightOn"}
ATTACHMENT.LightModes = {{"FlashlightOn"}}

if SERVER then return end

local ZERO_ANG = Angle(0, 0, 0)
local BaseClass = MWC_GetAttachmentBaseClass(ATTACHMENT.Base)

local function isDepthPass(flags)
    flags = flags or STUDIO_RENDER
    return bit.band(flags, STUDIO_SSAODEPTHTEXTURE) ~= 0 or bit.band(flags, STUDIO_SHADOWDEPTHTEXTURE) ~= 0
end

local function cleanupLeft(att)
    if IsValid(att.m_BuiltinLeftProjTex) then
        att.m_BuiltinLeftProjTex:Remove()
        att.m_BuiltinLeftProjTex = nil
    end
    if IsValid(att.m_BuiltinLeftParticle) then
        att.m_BuiltinLeftParticle:StopEmissionAndDestroyImmediately()
        att.m_BuiltinLeftParticle = nil
    end
end

local function cleanup(att)
    if IsValid(att.m_BuiltinProjTex) then
        att.m_BuiltinProjTex:Remove()
        att.m_BuiltinProjTex = nil
    end
    if IsValid(att.m_BuiltinParticle) then
        att.m_BuiltinParticle:StopEmissionAndDestroyImmediately()
        att.m_BuiltinParticle = nil
    end
    cleanupLeft(att)
end

local function updateProj(att, proj, weapon, pos, ang, brightness)
    if att.UpdateFlashlightProj then
        att:UpdateFlashlightProj(proj, weapon, pos, ang, brightness)
    else
        proj:SetBrightness(brightness)
        proj:SetPos(pos + ang:Forward() * -3)
        proj:SetAngles(ang)
        proj:Update()
    end
end

function ATTACHMENT:Render(weapon, _, flags)
    if isDepthPass(flags) then return end

    local owner = weapon:GetOwner()
    local empActive = CurTime() < LocalPlayer():GetNWFloat("MW19_EMPEffect", CurTime())
    if empActive
        or (self.RequireSight and not weapon:GetSight())
        or (self.RequireNoSight and weapon:GetSight())
        or not weapon:HasFlag("FlashlightOn")
        or not IsValid(owner) or owner:FlashlightIsOn() or weapon:HasFlag("Holstering") then
        cleanup(self)
        return
    end

    local vm = weapon:GetViewModel()
    if not IsValid(vm) then
        cleanup(self)
        return
    end

    local muzId = mwc_utils.LookupAttachmentCached(vm, "muzzle")
    if type(muzId) ~= "number" then return end

    -- both guns' lenses are read before either is lit: lighting one (its glow's Render, its projector's Update) leaves
    -- the viewmodel's bones stale, and the next read rebuilds them without the akimbo pass, the left gun back where the
    -- right hand's clip parks it (the viewmodel's Draw rebuilds them with the pass after)
    local refPos, refAng
    if self.BuiltinFlashlightBone then
        local bone = vm:LookupBone(self.BuiltinFlashlightBone)
        local mat = bone and vm:GetBoneMatrix(bone)
        if not mat then return end
        refPos, refAng = mat:GetTranslation(), mat:GetAngles()
    else
        local muz = vm:GetAttachment(muzId)
        if not muz or not muz.Ang then return end
        refPos, refAng = muz.Pos, muz.Ang
    end

    local isAkimbo = weapon.IsAkimbo and weapon:IsAkimbo()
    local lm
    if isAkimbo then
        local lbone = vm:LookupBone(self.BuiltinFlashlightLeftBone or "lgun_tag_flash")
        lm = lbone and vm:GetBoneMatrix(lbone)
    end

    local pos = LocalToWorld(self.BuiltinFlashlightOffset, ZERO_ANG, refPos, refAng)
    local ang = refAng

    if not IsValid(self.m_BuiltinParticle) then
        local p = CreateParticleSystem(vm, "flashlight_mw19", PATTACH_POINT_FOLLOW, muzId)
        if IsValid(p) then
            p:StartEmission()
            p:SetShouldDraw(false)
            p:SetIsViewModelEffect(true)
            self.m_BuiltinParticle = p
        end
    end

    if IsValid(self.m_BuiltinParticle) then
        self.m_BuiltinParticle:SetControlPoint(1, pos + ang:Forward() * 0.25)
        self.m_BuiltinParticle:SetControlPointOrientation(1, ang:Forward(), ang:Right(), ang:Up())
        self.m_BuiltinParticle:Render()
    end

    if not IsValid(self.m_BuiltinProjTex) then
        local proj = ProjectedTexture()
        proj:SetFOV(50)
        proj:SetTexture("effects/flashlight001")
        self.m_BuiltinProjTex = proj
    end

    updateProj(self, self.m_BuiltinProjTex, weapon, pos, ang, isAkimbo and 0.7 or 1)

    if isAkimbo then
        if lm then
            local lang = lm:GetAngles()
            local lpos = LocalToWorld(self.BuiltinFlashlightOffset, ZERO_ANG, lm:GetTranslation(), lang)
            if not IsValid(self.m_BuiltinLeftParticle) then
                local lp = CreateParticleSystem(vm, "flashlight_mw19", PATTACH_POINT_FOLLOW, muzId)
                if IsValid(lp) then
                    lp:StartEmission()
                    lp:SetShouldDraw(false)
                    lp:SetIsViewModelEffect(true)
                    self.m_BuiltinLeftParticle = lp
                end
            end
            if IsValid(self.m_BuiltinLeftParticle) then
                self.m_BuiltinLeftParticle:SetControlPoint(1, lpos + lang:Forward() * 0.25)
                self.m_BuiltinLeftParticle:SetControlPointOrientation(1, lang:Forward(), lang:Right(), lang:Up())
                self.m_BuiltinLeftParticle:Render()
            end
            if not IsValid(self.m_BuiltinLeftProjTex) then
                local lproj = ProjectedTexture()
                lproj:SetFOV(50)
                lproj:SetTexture("effects/flashlight001")
                self.m_BuiltinLeftProjTex = lproj
            end
            updateProj(self, self.m_BuiltinLeftProjTex, weapon, lpos, lang, 0.7)
        else
            cleanupLeft(self)
        end
    else
        cleanupLeft(self)
    end
end

function ATTACHMENT:OnRemove(weapon)
    cleanup(self)
    BaseClass.OnRemove(self, weapon)
end
