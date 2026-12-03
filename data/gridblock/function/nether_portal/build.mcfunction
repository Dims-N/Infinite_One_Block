# Build the fixed Nether Portal directly beside the first Nether one-block (8, 0, 8).
# Portal frame sits at X=6, Y=0..4, Z=7..10 (facing +X toward the line),
# with obsidian footing at X=7, Y=0, Z=8..9 touching the starting netherrack at (8, 0, 8).
setblock 8 0 8 minecraft:netherrack strict
fill 6 0 7 6 4 10 minecraft:obsidian replace
fill 6 1 8 6 3 9 minecraft:nether_portal[axis=z] replace
fill 7 0 8 7 0 9 minecraft:obsidian replace
fill 5 0 8 5 0 9 minecraft:obsidian replace
fill 7 1 8 7 3 9 minecraft:air replace
fill 8 1 8 8 3 8 minecraft:air replace
