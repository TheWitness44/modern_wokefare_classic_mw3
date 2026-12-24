AddCSLuaFile()

-- MW3's M320 40mm grenade (gl_mp's projectile block, read from MW3's common_mp fastfile): Ghosts' launcher grenade
-- scheme with MW3's numbers, which match it but for the impact: launched at 2400 units/s with 10 upward, armed past 375
-- units (the weapon passes that as Projectile.ArmTime; before it, a hit is a dud doing gl_mp's 135 damage), then a
-- 300-unit blast falling from 110 at the centre to 25 at the edge. The shell is MW3's projectile_m203grenade
-- (models/weapons/mwc/m320_grenade.mdl).
ENT.Base = "mg_ghosts_gl_grenade"
ENT.Spawnable = false
ENT.Model = Model("models/weapons/mwc/m320_grenade.mdl")
ENT.ExplosionRadius = 300
ENT.ImpactDamage = 135
-- MW3's grenade_explode aliases aren't in the common_mp the pack reads: MW2's aliases of the same names (and MW2's
-- projDudSound, grenade_bounce_flesh), from the IW4 Player Mechanics' table, stand in for MW3's
ENT.ExplosionAliasPrefix = "grenade_explode_"
ENT.DudSound = "grenade_bounce_flesh"
