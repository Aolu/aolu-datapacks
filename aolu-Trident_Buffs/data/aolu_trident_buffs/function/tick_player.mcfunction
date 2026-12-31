execute if predicate aolu_trident_buffs:holding_trident run item modify entity @s weapon.mainhand aolu_trident_buffs:max_durability
execute if predicate aolu_trident_buffs:holding_trident_offhand run item modify entity @s weapon.offhand aolu_trident_buffs:max_durability
execute as @e[type=item,distance=..5] run data merge entity @s[nbt={Item:{id:"minecraft:trident"}}] {Item:{components:{"minecraft:max_damage":750}}}
execute if predicate aolu_trident_buffs:holding_trident run function aolu_trident_buffs:check_airborne
execute if score @s aolu_tb_orb_cooldown matches 1.. run scoreboard players remove @s aolu_tb_orb_cooldown 1
execute if score @s aolu_tb_throw_buff matches 1.. run function aolu_trident_buffs:trident/tick_buff
execute if score @s aolu_tb_throw_buff matches 1 run function aolu_trident_buffs:trident/remove_throw_buff
execute if score @s aolu_tb_deal_damage matches 1.. run scoreboard players set @s aolu_tb_deal_damage 0