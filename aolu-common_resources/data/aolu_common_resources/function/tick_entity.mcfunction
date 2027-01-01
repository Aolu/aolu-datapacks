# Generated with MC-Build

execute if data entity @s Owner run function aolu_common_resources:zzz/0

#execute on owner as @n run function aolu_common_resources:zzz/0

execute if entity @s[tag=cr.matched_player] run tag @s remove cr.matched_player
execute if entity @s[tag=cr.matched_entity] run tag @s remove cr.matched_entity

data modify entity @n[type=minecraft:allay] Brain set from entity @s UUID

execute if score @s cr.heal matches 0 run attribute @s max_health modifier remove heal_mod
execute if score @s cr.heal matches 1.. run function aolu_common_resources:heal/setup