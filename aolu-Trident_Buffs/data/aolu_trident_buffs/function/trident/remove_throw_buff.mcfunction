attribute @s attack_damage modifier remove trident_throw_buff
playsound block.conduit.deactivate master @a ~ ~ ~ .5 2
scoreboard players set @s aolu_tb_throw_buff 0
scoreboard players set @s aolu_tb_throw_buff_stacks 0
execute if predicate aolu_trident_buffs:holding_trident run title @s actionbar [{"color":"blue","text":"("},{"color":"aqua","text":""},{"color":"dark_gray","text":"●●●"},{"color":"blue","text":")"}]