# All the things that need to happen on load or /reload

scoreboard objectives add aolu_tb_static_timer dummy
scoreboard objectives add aolu_tb_deaths deathCount

scoreboard objectives add aolu_tb_turret_firerate dummy
scoreboard objectives add aolu_tb_turret_lifetime dummy
scoreboard objectives add aolu_tb_turret_shoot_delay dummy
scoreboard objectives add aolu_tb_orb_cooldown dummy
scoreboard objectives add aolu_tb_throw_buff dummy
scoreboard objectives add aolu_tb_deal_damage minecraft.custom:minecraft.damage_dealt

scoreboard objectives add aolu_tp_xp1 dummy
scoreboard objectives add aolu_tp_yp1 dummy
scoreboard objectives add aolu_tp_zp1 dummy

scoreboard objectives add aolu_tp_xp2 dummy
scoreboard objectives add aolu_tp_yp2 dummy
scoreboard objectives add aolu_tp_zp2 dummy

scoreboard objectives add aolu_tb_splash_damage dummy
scoreboard players add #trident_buffs aolu_tb_splash_damage 0
execute if score #trident_buffs aolu_tb_splash_damage matches 0 run scoreboard players set #trident_buffs aolu_tb_splash_damage 6

tellraw @a [{"color":"blue","text":"["},{"color":"white","text":"Trident Buffs"},{"color":"blue","text":"]"},{"color":"white","text":": "},{"color":"white","text":"Loaded!"}]

scoreboard objectives add aolu_tb_airborne dummy