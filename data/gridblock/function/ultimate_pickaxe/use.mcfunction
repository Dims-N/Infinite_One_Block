advancement revoke @s only gridblock:use_portal_breaker
execute if score @s gb_pb_cd matches 1.. run return 0
scoreboard players set @s gb_pb_cd 4
scoreboard players set #rc_step gb 20
execute anchored eyes positioned ^ ^ ^0.25 run function gridblock:ultimate_pickaxe/raycast
