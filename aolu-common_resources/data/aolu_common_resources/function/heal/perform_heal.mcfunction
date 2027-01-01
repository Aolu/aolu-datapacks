attribute @s max_health modifier remove heal_mod
$attribute @s max_health modifier add heal_mod $(health_mod) add_value
effect give @s[type=!#undead] instant_health 1 100
effect give @s[type=#undead] instant_damage 1 100