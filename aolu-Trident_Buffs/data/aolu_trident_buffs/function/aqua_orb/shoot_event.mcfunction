
execute at @a if score @p cr.uuid_sum = @s cr.owner_uuid_sum run tag @p add aolu_tb_orb_owner

execute as @e at @s on attacker if entity @s[type=minecraft:player,tag=aolu_tb_orb_owner] run tag @n add aolu_tb_targ
execute as @e at @s on target if entity @s[tag=aolu_tb_orb_owner] run tag @n add aolu_tb_targ
execute as @a[tag=aolu_tb_orb_owner] on attacker run tag @s add aolu_tb_targ
execute at @e if score @n cr.uuid_sum = @s cr.owner_uuid_sum run tag @n add aolu_tb_ignore
execute at @e if score @n cr.owner_uuid_sum = @s cr.owner_uuid_sum run tag @n add aolu_tb_ignore

data modify storage aolu:trident_buffs v set value 1.5

tag @a[tag=aolu_tb_orb_owner] add projectile_owner
execute if entity @s[tag=!aolu_tb_orb_powered] positioned ~ ~.5 ~ facing entity @e[limit=1,sort=random,tag=!aolu_tb_ignore,tag=!aolu_tb_aqua_orb,tag=aolu_tb_targ,type=!#aolu_trident_buffs:ignore] eyes run function aolu_trident_buffs:aqua_orb/shoot
execute if entity @s[tag=aolu_tb_orb_powered] positioned ~ ~.5 ~ facing entity @e[limit=2,sort=random,tag=!aolu_tb_ignore,tag=!aolu_tb_aqua_orb,tag=aolu_tb_targ,type=!#aolu_trident_buffs:ignore] eyes run function aolu_trident_buffs:aqua_orb/shoot

#execute as @e[type=trident,tag=aolu_tb_orb_trident] if data entity @s {inGround:1b} if score @s cr.owner_uuid_sum = @n cr.owner_uuid_sum at @s run function aolu_trident_buffs:trident/impact

tag @e remove aolu_tb_targ
tag @e remove aolu_tb_ignore
tag @a remove aolu_tb_orb_owner
