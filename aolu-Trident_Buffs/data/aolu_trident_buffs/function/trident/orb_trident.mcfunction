execute if predicate aolu_trident_buffs:has_passenger if data entity @s {inGround:1b} run data merge entity @s {pickup: 0b}
execute unless predicate aolu_trident_buffs:has_passenger if data entity @s {inGround:0b} if score @s cr.owner_uuid_sum = @p cr.uuid_sum run data merge entity @s {pickup: 1b}
