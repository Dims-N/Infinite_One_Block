# Portal Breaker: reward when mining an Enchanting Table + cooldown tick (works in all dimensions)
execute if score @s gb_mine_ench matches 1.. run function gridblock:ultimate_pickaxe/reward
execute if score @s gb_pb_cd matches 1.. run scoreboard players remove @s gb_pb_cd 1

# The End is intentionally vanilla: do not generate or repair a GridBlock line there.
execute if dimension minecraft:the_end run return 0

# every tick: repair anything broken within reach
scoreboard players operation #k gb = #repair_k gb
function gridblock:scan

# a new world bakes its spawn at y=-63 (below the grid); the first time we ever
# see a player, if they're below the grid drop them onto the guaranteed spawn
# column (8,8) - a real lattice point - then tag them so building below y=0 later
# never triggers this again
execute unless entity @s[tag=gb_init] run function gridblock:init_player

# periodically: extend the grid into newly loaded area
execute if score #timer gb matches 0 run function gridblock:generate

# Re-apply biome data every 10 ticks, while this player's chunks are loaded.
execute if score #timer gb matches 0 run function gridblock:biome_tick

# Announce Nether biome zone transitions and Overworld distance milestones.
execute if score #timer gb matches 0 run function gridblock:milestone_tick
