# Clean up the auto-generated floating portal at the player's arrival spot,
# then teleport the player onto the obsidian ledge beside the first netherrack (8, 0, 8).
fill ~-3 ~-2 ~-3 ~3 ~5 ~3 minecraft:air replace minecraft:nether_portal
fill ~-3 ~-2 ~-3 ~3 ~5 ~3 minecraft:air replace minecraft:obsidian
tp @s 7.5 1.0 8.5 0 0
