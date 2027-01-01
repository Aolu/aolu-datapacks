

execute unless score @s cr.owner_uuid_sum = @p cr.uuid_sum run data merge entity @s {pickup: 0b}
execute if score @s cr.owner_uuid_sum = @p cr.uuid_sum run data merge entity @s {pickup: 1b}

execute if entity @s[tag=aolu_tb_tur_proj] run data merge entity @s {pickup:0b} 

execute if entity @s[tag=!aolu_tb_vel] store result entity @s Motion[0] double 0.01 run data get entity @s Motion[0] 140
execute if entity @s[tag=!aolu_tb_vel] store result entity @s Motion[1] double 0.01 run data get entity @s Motion[1] 140
execute if entity @s[tag=!aolu_tb_vel] store result entity @s Motion[2] double 0.01 run data get entity @s Motion[2] 140
tag @s add aolu_tb_vel

execute if data entity @s[tag=!aolu_tb_landed,tag=!aolu_tb_tur_proj] {inGround:1b} run function aolu_trident_buffs:trident/impact
execute if entity @s[tag=aolu_tb_tur_proj] if data entity @s {inGround:1b} run kill @s
function aolu_trident_buffs:static_status/tick

execute if data entity @s[tag=!aolu_tb_struck] {inGround:0b} run tag @s add aolu_tb_struck
execute if data entity @s[tag=!aolu_tb_struck] {inGround:0b} run scoreboard players set @s aolu_tb_static_timer 0

execute if entity @s[tag=aolu_tb_orb_trident] at @s run function aolu_trident_buffs:trident/orb_trident
