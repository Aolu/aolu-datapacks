tag @s add aolu_tb_landed

execute store result storage aolu_tb splash_damage int 1 run scoreboard players get #trident_buffs aolu_tb_splash_damage

tag @e[distance=..3,type=!#aolu_trident_buffs:ignore] add aolu_tb_splash_target
execute at @e if score @s cr.owner_uuid_sum = @n cr.uuid_sum run tag @n remove aolu_tb_splash_target
execute at @e if score @s cr.owner_uuid_sum = @n cr.owner_uuid_sum run tag @n remove aolu_tb_splash_target


execute at @a if score @s cr.owner_uuid_sum = @p cr.uuid_sum run tag @p add aolu_tb_impact
execute at @e[type=!#aolu_trident_buffs:ignore,distance=..3,tag=aolu_tb_splash_target] run function aolu_trident_buffs:trident/splash_damage with storage aolu_tb
execute at @a if score @s cr.owner_uuid_sum = @p cr.uuid_sum run tag @s remove aolu_tb_impact

playsound entity.generic.splash master @a ~ ~ ~ 1 1

particle minecraft:falling_water ~ ~ ~ 1.5 0 1.5 1 100
particle minecraft:dust_plume ~ ~ ~ 1.5 0 1.5 .1 50

