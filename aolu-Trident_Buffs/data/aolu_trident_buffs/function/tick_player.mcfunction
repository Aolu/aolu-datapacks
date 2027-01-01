execute if predicate aolu_trident_buffs:holding_trident run item modify entity @s weapon.mainhand aolu_trident_buffs:max_durability
execute if predicate aolu_trident_buffs:holding_trident_offhand run item modify entity @s weapon.offhand aolu_trident_buffs:max_durability
execute as @e[type=item,distance=..5] run data merge entity @s[nbt={Item:{id:"minecraft:trident"}}] {Item:{components:{"minecraft:max_damage":750}}}
execute if predicate aolu_trident_buffs:holding_trident run function aolu_trident_buffs:check_airborne
execute if score @s aolu_tb_orb_cooldown matches 1.. run scoreboard players remove @s aolu_tb_orb_cooldown 1
execute if score @s aolu_tb_throw_buff matches 1.. run function aolu_trident_buffs:trident/tick_buff
execute if score @s aolu_tb_throw_buff matches 0 if score @s aolu_tb_throw_buff_stacks matches 1.. run function aolu_trident_buffs:trident/remove_throw_buff

# tempest buff

execute if score @s aolu_tb_throw_buff_stacks matches 0 if predicate aolu_trident_buffs:holding_trident_offhand run item modify entity @s weapon.offhand aolu_trident_buffs:remove_enchant
execute if score @s aolu_tb_throw_buff_stacks matches 1 if predicate aolu_trident_buffs:holding_trident_offhand run item modify entity @s weapon.offhand aolu_trident_buffs:add_enchant_1
execute if score @s aolu_tb_throw_buff_stacks matches 2 if predicate aolu_trident_buffs:holding_trident_offhand run item modify entity @s weapon.offhand aolu_trident_buffs:add_enchant_2
execute if score @s aolu_tb_throw_buff_stacks matches 3 if predicate aolu_trident_buffs:holding_trident_offhand run item modify entity @s weapon.offhand aolu_trident_buffs:add_enchant_3

execute if score @s aolu_tb_throw_buff_stacks matches 0 if predicate aolu_trident_buffs:holding_trident run item modify entity @s weapon.mainhand aolu_trident_buffs:remove_enchant
execute if score @s aolu_tb_throw_buff_stacks matches 1 if predicate aolu_trident_buffs:holding_trident run item modify entity @s weapon.mainhand aolu_trident_buffs:add_enchant_1
execute if score @s aolu_tb_throw_buff_stacks matches 2 if predicate aolu_trident_buffs:holding_trident run item modify entity @s weapon.mainhand aolu_trident_buffs:add_enchant_2
execute if score @s aolu_tb_throw_buff_stacks matches 3 if predicate aolu_trident_buffs:holding_trident run item modify entity @s weapon.mainhand aolu_trident_buffs:add_enchant_3
