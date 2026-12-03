execute unless block ~ ~ ~ minecraft:air unless block ~ ~ ~ minecraft:cave_air unless block ~ ~ ~ minecraft:void_air unless block ~ ~ ~ minecraft:water unless block ~ ~ ~ minecraft:lava run return run function gridblock:ultimate_pickaxe/remove_target
scoreboard players remove #rc_step gb 1
execute if score #rc_step gb matches 1.. positioned ^ ^ ^0.25 run function gridblock:ultimate_pickaxe/raycast
