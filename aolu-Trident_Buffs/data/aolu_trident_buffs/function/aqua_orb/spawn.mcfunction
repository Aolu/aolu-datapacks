
execute if entity @s[type=!allay] run ride @s mount @n[type=trident]

function aolu_common_resources:set_uuid
tag @s add aolu_tb_aqua_orb
scoreboard players operation @s cr.owner_uuid_sum = @n[type=player,distance=..1] cr.uuid_sum
scoreboard players operation @s cr.owner_uuid_sum = @n[type=trident,distance=..1] cr.owner_uuid_sum

effect give @s invisibility infinite 0 true
effect give @s resistance 1 5
effect give @s[type=allay] resistance infinite 10
effect give @s slowness infinite 10
effect give @s fire_resistance infinite

team add aolu_tb_orb
team modify aolu_tb_orb color blue
team join aolu_tb_orb

playsound minecraft:block.conduit.activate master @a ~ ~ ~ 1 1.6

data modify entity @s Motion[1] set value .15
execute if entity @s[type=allay] run data modify entity @s Motion[1] set value .75

execute if entity @s[type=!allay] run attribute @s scale base set .7
execute if entity @s[type=allay] run attribute @s scale base set 0
attribute @s max_health base set 4
execute if entity @s[type=!allay] run attribute @s gravity modifier add lowgrav -.975 add_multiplied_total
attribute @s minecraft:knockback_resistance base set 1
data modify entity @s Health set value 4
data modify entity @s CustomName set value "Aqua Orb"
data modify entity @s Silent set value 1b
data merge entity @s {DeathLootTable:"minecraft:empty"}
item replace entity @s[type=allay] weapon.mainhand with dirt
