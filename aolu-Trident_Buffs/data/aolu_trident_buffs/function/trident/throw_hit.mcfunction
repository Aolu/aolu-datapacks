advancement revoke @s only aolu_trident_buffs:trident_thrown_hit
playsound block.bubble_column.upwards_inside master @a ~ ~ ~ 1 1.5
playsound item.trident.riptide_3 master @a ~ ~ ~ .5 1.5
playsound item.trident.riptide_1 master @a ~ ~ ~ .5 1.5
attribute @s attack_damage modifier add trident_throw_buff 0.5 add_multiplied_total

scoreboard players set @s aolu_tb_throw_buff 100
scoreboard players add @s aolu_tb_throw_buff_stacks 0
execute if score @s aolu_tb_throw_buff_stacks matches ..2 run scoreboard players add @s aolu_tb_throw_buff_stacks 1