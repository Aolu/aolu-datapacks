
#tag @s remove aolu_tb_orb_extend
#execute if entity @s[tag=aolu_tb_buffable_orb] as @e[type=trident,tag=aolu_tb_orb_trident] if score @s cr.owner_uuid_sum = @n cr.owner_uuid_sum run tag @n add aolu_tb_orb_extend

execute if score @s aolu_tb_turret_lifetime matches 1 if data entity @n[type=trident,distance=..1] {inGround:1b} run tag @s add aolu_tb_orb_powered

particle dripping_water ~ ~ ~ .1 .1 .1 0 1
particle bubble_column_up ~ ~ ~ .1 .1 .1 0 2
execute if entity @s[tag=aolu_tb_orb_powered] run particle glow ~ ~ ~ .1 .1 .1 0 1


#execute unless predicate aolu_trident_buffs:riding run tp @s ~ -1000 ~
#execute unless predicate aolu_trident_buffs:riding on passengers run kill @s
#execute unless predicate aolu_trident_buffs:riding run kill @s

scoreboard players set @s aolu_tb_turret_firerate 30
scoreboard players set @s[tag=aolu_tb_orb_powered] aolu_tb_turret_firerate 15

scoreboard players add @s aolu_tb_turret_lifetime 1
scoreboard players operation @s aolu_tb_turret_shoot_delay = @s aolu_tb_turret_lifetime
scoreboard players operation @s aolu_tb_turret_shoot_delay %= @s aolu_tb_turret_firerate

#execute anchored eyes if data entity @s {powered:1b} if score @s aolu_tb_turret_lifetime matches 360.. run function aolu_trident_buffs:aqua_orb/expire
#execute anchored eyes unless data entity @s {powered:1b} if score @s aolu_tb_turret_lifetime matches 160.. run function aolu_trident_buffs:aqua_orb/expire


execute if score @s aolu_tb_turret_shoot_delay matches 0 run function aolu_trident_buffs:aqua_orb/shoot_event


#execute if score @s aolu_tb_turret_lifetime matches 50 run data modify entity @s Motion[1] set value 1
execute anchored eyes if score @s[tag=!aolu_tb_orb_powered] aolu_tb_turret_lifetime matches 30.. run function aolu_trident_buffs:aqua_orb/expire
execute if predicate aolu_trident_buffs:riding anchored eyes if score @s[tag=aolu_tb_orb_powered] aolu_tb_turret_lifetime matches 200.. run function aolu_trident_buffs:aqua_orb/expire
execute unless predicate aolu_trident_buffs:riding anchored eyes if score @s[tag=aolu_tb_orb_powered] aolu_tb_turret_lifetime matches 60.. run function aolu_trident_buffs:aqua_orb/expire

execute at @e[distance=..2,type=!player] if score @n cr.owner_uuid_sum = @s cr.uuid_sum run kill @n
effect give @s[tag=aolu_tb_orb_powered] resistance infinite 2




#execute unless block ~ ~1 ~ air run data modify entity @s Motion[1] set value -.5
#execute unless block ~ ~-1 ~ air run data modify entity @s Motion[1] set value .5

