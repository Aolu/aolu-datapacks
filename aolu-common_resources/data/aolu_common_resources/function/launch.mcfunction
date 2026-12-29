forceload add 0 0

$execute positioned 0.0 0.0 0.0 positioned ^ ^ ^$(v) summon minecraft:area_effect_cloud run tag @s add motion_dummy
data modify entity @s Motion set from entity @e[tag=motion_dummy,limit=1] Pos
data modify entity @s Owner set from entity @n[tag=projectile_owner] UUID
kill @e[tag=motion_dummy]
tag @e remove projectile_owner