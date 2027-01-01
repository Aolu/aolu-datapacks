execute summon minecraft:arrow run function aolu_trident_buffs:aqua_orb/projectile_setup

execute if entity @s[tag=!aolu_tb_orb_powered] run playsound minecraft:block.mud.break master @a ~ ~ ~ .8 0

execute if entity @s[tag=aolu_tb_orb_powered] run playsound entity.guardian.hurt master @a ~ ~ ~ .8 1.5
execute if entity @s[tag=aolu_tb_orb_powered] run playsound minecraft:entity.guardian.attack master @a ~ ~ ~ 1 1.5
execute if entity @s[tag=aolu_tb_orb_powered] run playsound minecraft:entity.guardian.attack master @a ~ ~ ~ 1 1.5

data modify entity @s NoAI set value 1b
execute unless predicate aolu_trident_buffs:riding run tp @s ~ ~-.5 ~ ~ ~
data modify entity @s NoAI set value 0b
