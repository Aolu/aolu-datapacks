execute store result score @s aolu_tb_airborne run data get entity @s OnGround

#execute store result score @s aolu_tb_airborne run data get entity @s Motion[1] 100

execute if score @s aolu_tb_airborne matches 1 unless predicate aolu_trident_buffs:jumping run item modify entity @s weapon.mainhand aolu_trident_buffs:grounded
execute if score @s aolu_tb_airborne matches 0 if predicate aolu_trident_buffs:jumping run item modify entity @s weapon.mainhand aolu_trident_buffs:airborne

#execute if score @s aolu_tb_airborne matches ..-10 if block ~ ~ ~ water run item modify entity @s weapon.mainhand aolu_trident_buffs:grounded
#execute if score @s aolu_tb_airborne matches ..-10 unless block ~ ~ ~ water run item modify entity @s weapon.mainhand aolu_trident_buffs:airborne

#execute unless predicate aolu_trident_buffs:jumping run item modify entity @s weapon.mainhand aolu_trident_buffs:grounded
#execute unless block ~ ~ ~ water if predicate aolu_trident_buffs:jumping run item modify entity @s weapon.mainhand aolu_trident_buffs:airborne

execute if block ~ ~ ~ water run item modify entity @s weapon.mainhand aolu_trident_buffs:grounded
execute if block ~ ~ ~ lava run item modify entity @s weapon.mainhand aolu_trident_buffs:grounded