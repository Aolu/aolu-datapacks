function aolu_common_resources:launch with storage aolu:trident_buffs
data merge entity @s {Tags:["aolu_tb_p","aolu_tb_tur_proj"],SoundEvent:"entity.player.splash.high_speed",pickup: 0b,NoGravity:1b,damage:3,CustomNameVisible:0b,CustomName:'"Aqua Orb Water Bolt"'}
execute if entity @n[distance=..1,tag=aolu_tb_orb_powered] run data modify entity @s PierceLevel set value 2b
execute if entity @n[distance=..1,tag=aolu_tb_orb_powered] run data modify entity @s damage set value 3
execute if entity @n[distance=..1,tag=aolu_tb_orb_powered] run data modify entity @s SoundEvent set value "minecraft:entity.guardian.hurt_land"
