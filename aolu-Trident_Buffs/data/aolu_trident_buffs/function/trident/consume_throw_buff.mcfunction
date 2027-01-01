execute if score @s aolu_tb_throw_buff_stacks matches 1 run effect give @s absorption 3 0
execute if score @s aolu_tb_throw_buff_stacks matches 2 run effect give @s absorption 4 1
execute if score @s aolu_tb_throw_buff_stacks matches 3 run effect give @s absorption 5 2

playsound item.trident.throw master @a ~ ~ ~ .5 1.5
playsound item.spear.hit master @a ~ ~ ~ 2 1
playsound entity.player.attack.crit master @a ~ ~ ~ 1 1
function aolu_trident_buffs:trident/remove_throw_buff