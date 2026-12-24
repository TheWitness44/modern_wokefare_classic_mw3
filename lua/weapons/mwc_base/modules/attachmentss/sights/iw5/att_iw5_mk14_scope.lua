-- MW3's MK14 scope: the scope of MW3's scoped MK14 (m14ebr_scoped_silenced_warlord), built from its own models (Saluki:
-- viewmodel_m14_sp_iw5's and weapon_m14_sp_iw5's meshes on tag_m14_scope; CoDTools/mwc_mw3_mk14_20261009), through
-- the shared 3x+ optic pipeline. It bonemerges onto the MK14's tag_m14_scope; other hosts use
-- SWEP.UniversalSightMounts.att_iw5_mk14_scope = {Bone, Position, Angles, Bodygroups, AimPos} (the root is MW3's tag
-- frame: x forward, z up). The lens plug (c_iw5_mk14_scope_hide) is a disc over the eyepiece glass in the root's frame,
-- and the reticle hangs off the model's "reticle" attachment at the eyepiece centre.
ATTACHMENT.Base = "att_optic"
-- the same 15-degree sniper zoom as the Ghosts L115 scope, so its nominal power and Variable Zoom Lens stages too
ATTACHMENT.Magnification = 6
ATTACHMENT.GhostsVariableZoomFOVs = {25, 15, 8}
ATTACHMENT.Name = "MK14 Scope"
ATTACHMENT.Description = "Factory scope of the MK14."
ATTACHMENT.Model = Model("models/weapons/mwc/c_iw5_mk14_scope.mdl")
ATTACHMENT.WorldModel = Model("models/weapons/mwc/w_iw5_mk14_scope.mdl")
-- MW3 has no attachment icon of its own for the MK14's scope: its scope attachment's (weapon_attachment_zoom_scope)
ATTACHMENT.Icon = Material("mwc/icons/iw5_attach_scope.png")

-- it clamps on with its own rings, so no rail mount (the MK14's "sight" bodygroup is the red dot's mount)
ATTACHMENT.Bodygroups = {}
ATTACHMENT.AttachmentBodygroups = {}

-- The eye on the MK14: MW3's own viewmodel_m14ebr_scope_ads_up end less the iron sight's (ads_motion.lua), its
-- sight line kept, with the eye 4 units behind the eyepiece like the pack's other scopes (MW3 brings it to 1 and
-- shows its overlay instead of the lens). Being class-level, it also skips the auto-align.
ATTACHMENT.AimPos = Vector(-0.0065, -1.0602, -1.0147)
ATTACHMENT.AimAng = Angle(0, 0, 0)

-- fAdsZoomFov 15 (the scoped MK14's WeaponCompleteDef)
ATTACHMENT.Optic = {
    HideModel = Model("models/weapons/mwc/c_iw5_mk14_scope_hide.mdl"),
    LensHideMaterial = Material("models/mwc/iw5_mk14_scope/lens_rt"),
    -- the model has none; att_optic skips it
    LensBodygroup = "lens",
    FOV = 15,
    Thermal = false,
    HideWeapon = false
}

-- MW3's overlay (scope_overlay_iw5_1024): a clear circle 0.79 of the texture's half-width, black beyond. Size fits the
-- circle to the eyepiece (0.645 across the glass's radius) at the 4-unit eye relief, a little under so MW3's black
-- vignette shows inside the lens: 200 * r * (d + 100) / (0.79 * d) * 0.95. Surround carries the black past the
-- texture's edge.
ATTACHMENT.Reticle = {
    Material = Material("models/mwc/iw5_mk14_scope/overlay"),
    Size = 4030,
    Color = Color(255, 255, 255, 255),
    Attachment = "reticle",
    Surround = Color(0, 0, 0, 255)
}

-- the 2D overlay (mwc_scopes, the client's mwc_cl_scope_2d): MW3's own (scope_overlay_us_iw5), 480 x 480 of the
-- game's 640 x 480 screen (MW3's weapon files carry that overlay size)
ATTACHMENT.Overlay2D = {Width = 480, Height = 480, Layers = {{Material = "models/mwc/iw5_mk14_scope/overlay"}}}

local BaseClass = MWC_GetAttachmentBaseClass(ATTACHMENT.Base)

-- MW3 has separate c_ and w_ attachment models, where mg_base reuses Model in third person. The w_ model only fits
-- bonemerged on an MW3 world model; VElement hosts keep the c_ model their mount was measured on.
function ATTACHMENT:PostInitModels(weapon)
    BaseClass.PostInitModels(self, weapon)
    if CLIENT and self.VElement == nil and IsValid(self.m_TpModel) and self.WorldModel ~= nil then
        self.m_TpModel:SetModel(self.WorldModel)
    end
end

-- MW3's zoom: fAdsZoomFov 15 as an absolute FOV, as the pack's other scopes take theirs, and its 360 ms
-- iAdsTransInTime against the rifle's 300 for both directions; ViewModelFovMultiplier sets how close the eyepiece
-- sits at full ADS (the pack's scope recipe)
function ATTACHMENT:Stats(weapon)
    BaseClass.Stats(self, weapon)
    weapon.Animations.Ads_In.Fps = weapon.Animations.Ads_In.Fps * 300 / 360
    weapon.Animations.Ads_Out.Fps = weapon.Animations.Ads_Out.Fps * 300 / 360
    weapon.Zoom.ViewModelFovMultiplier = weapon.Zoom.ViewModelFovMultiplier * 0.5
    weapon.Zoom.GhostsADSFOV = self.Optic.FOV
    weapon.Zoom.FovMultiplier = self.Optic.FOV / 65
    -- the scoped MK14's idle (m14ebr_scoped_silenced_warlord): aimed 20 at speed 1.5 from full ADS on, and no
    -- crouched or prone factor (mwc_breath)
    if weapon.IWIdle then
        weapon.IWIdle.Ads.Amount, weapon.IWIdle.Ads.Speed = 20, 1.5
        weapon.IWIdle.CrouchFactor, weapon.IWIdle.ProneFactor = 1, 1
        weapon.IWIdle.AdsLerp = {Start = 0, Time = 0}
    end
    weapon.Zoom.CanHoldBreath = true
end
