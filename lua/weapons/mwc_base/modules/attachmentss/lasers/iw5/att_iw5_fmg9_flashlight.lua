-- The FMG9 (MW3)'s built-in carry-handle flashlight (active on iron sights, including Akimbo; removed when an optic replaces the carry handle).
ATTACHMENT.Base = "att_iw5_builtin_flashlight"
ATTACHMENT.Name = "Carry-Handle Flashlight"
ATTACHMENT.Description = "The FMG9's built-in carry-handle flashlight. Press the flashlight key to toggle it on and off."
ATTACHMENT.RequireNoSight = true
ATTACHMENT.BuiltinFlashlightBone = "tag_sight_on"
ATTACHMENT.BuiltinFlashlightLeftBone = "lgun_tag_sight_on"

-- Front circular lens center of the carry-handle flashlight (sight_a.smd / lsight_a.smd) in tag_sight_on / lgun_tag_sight_on local space (+X forward, +Y left, +Z up).
ATTACHMENT.BuiltinFlashlightOffset = Vector(8.265, 0.000, -1.777)
