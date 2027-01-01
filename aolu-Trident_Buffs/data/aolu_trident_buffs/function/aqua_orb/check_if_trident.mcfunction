#execute if entity @s[tag=!aolu_tb_landed,type=trident] unless predicate aolu_trident_buffs:has_passenger run function aolu_trident_buffs:aqua_orb/spawn
tag @s[type=trident] add aolu_tb_orb_trident

execute at @a if score @p cr.uuid_sum = @s cr.owner_uuid_sum run scoreboard players add @p aolu_tb_orb_cooldown 0
execute at @a if score @p cr.uuid_sum = @s cr.owner_uuid_sum if score @p aolu_tb_orb_cooldown matches 1.. run scoreboard players remove @p aolu_tb_orb_cooldown 5
execute at @a if score @p cr.uuid_sum = @s cr.owner_uuid_sum if score @p aolu_tb_orb_cooldown matches 1.. run return fail
execute at @a if score @p cr.uuid_sum = @s cr.owner_uuid_sum if score @p aolu_tb_orb_cooldown matches ..0 run scoreboard players set @p aolu_tb_orb_cooldown 100

execute positioned ~.1 ~ ~.1 if entity @s[type=player] summon allay run function aolu_trident_buffs:aqua_orb/spawn
execute positioned ~-.1 ~ ~.1 if entity @s[type=player] summon allay run function aolu_trident_buffs:aqua_orb/spawn
execute positioned ~.1 ~ ~-.1 if entity @s[type=player] summon allay run function aolu_trident_buffs:aqua_orb/spawn
execute positioned ~-.1 ~ ~-.1 if entity @s[type=player] summon allay run function aolu_trident_buffs:aqua_orb/spawn


execute if entity @s[type=trident,tag=!aolu_tb_landed] summon breeze run function aolu_trident_buffs:aqua_orb/spawn

#execute positioned ~.1 ~ ~.1 summon breeze run function aolu_trident_buffs:aqua_orb/spawn
#execute positioned ~-.1 ~ ~.1 summon breeze run function aolu_trident_buffs:aqua_orb/spawn
#execute positioned ~.1 ~ ~-.1 summon breeze run function aolu_trident_buffs:aqua_orb/spawn
#execute positioned ~-.1 ~ ~-.1 summon breeze run function aolu_trident_buffs:aqua_orb/spawn

