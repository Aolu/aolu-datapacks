
execute store result score #current_health cr.heal run data get entity @s Health
execute store result score #max_health cr.heal run attribute @s max_health get

execute if score #current_health cr.heal = #max_health cr.heal run scoreboard players set @s cr.heal 0
execute if score #current_health cr.heal = #max_health cr.heal run return fail

scoreboard players set #m1 cr.heal -1
scoreboard players operation #health_dif cr.heal = #max_health cr.heal
scoreboard players operation #health_dif cr.heal -= #current_health cr.heal
scoreboard players operation #health_dif cr.heal *= #m1 cr.heal
scoreboard players operation #health_dif cr.heal += @s cr.heal


execute store result storage aolu:cr heal_amount int 1 run scoreboard players get @s cr.heal
execute store result storage aolu:cr health_mod int 1 run scoreboard players get #health_dif cr.heal

function aolu_common_resources:heal/perform_heal with storage aolu:cr

scoreboard players set @s cr.heal 0
