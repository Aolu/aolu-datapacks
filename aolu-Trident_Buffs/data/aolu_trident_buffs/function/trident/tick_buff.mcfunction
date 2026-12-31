scoreboard players remove @s aolu_tb_throw_buff 1
execute if score @s aolu_tb_deal_damage matches 1.. run function aolu_trident_buffs:trident/consume_throw_buff

particle minecraft:ominous_spawning ~ ~1 ~ .3 .5 .3 .1 2