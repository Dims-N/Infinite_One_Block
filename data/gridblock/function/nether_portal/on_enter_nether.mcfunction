# Triggered whenever a player enters the Nether from the Overworld.
advancement revoke @s only gridblock:enter_nether

# Ensure the fixed portal beside (8, 0, 8) is loaded and built before relocating.
execute in minecraft:the_nether run forceload add 0 0 15 15
execute in minecraft:the_nether run function gridblock:nether_portal/build

# If vanilla generated a floating portal away from (7, 1, 8), remove it and move the player to the fixed portal.
execute in minecraft:the_nether positioned 7.5 1.0 8.5 unless entity @s[distance=..8] at @s run function gridblock:nether_portal/relocate

execute in minecraft:the_nether run forceload remove 0 0 15 15
