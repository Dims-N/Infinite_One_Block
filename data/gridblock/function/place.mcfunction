# Dimension-aware palette selection, followed by the original deterministic hash.
# The Nether path has a deliberate ending: Netherite Block, then a Blaze Spawner.
# Nothing is generated beyond the spawner.
execute if dimension minecraft:the_nether if score #z gb matches 1010 run return run setblock ~ ~ ~ minecraft:netherite_block strict
execute if dimension minecraft:the_nether if score #z gb matches 1013 run return run setblock ~ ~ ~ minecraft:spawner{SpawnData:{entity:{id:"minecraft:blaze"}},Delay:20,MinSpawnDelay:200,MaxSpawnDelay:800,SpawnCount:4,MaxNearbyEntities:6,RequiredPlayerRange:16,SpawnRange:4} strict
execute if dimension minecraft:the_nether if score #z gb matches 1014.. run return 0

execute if dimension minecraft:the_nether run function gridblock:prepare_nether_palette
execute unless dimension minecraft:the_nether run data modify storage gridblock:blocks list set from storage gridblock:overworld list
execute unless dimension minecraft:the_nether store result score #n gb run data get storage gridblock:blocks list
# Spawn footing: grass block in Overworld, netherrack in Nether (no strict so spawn chunk lights up properly).
execute if score #x gb matches 8 if score #z gb matches 8 if dimension minecraft:the_nether run return run setblock ~ ~ ~ minecraft:netherrack replace
execute if score #x gb matches 8 if score #z gb matches 8 unless dimension minecraft:the_nether run return run setblock ~ ~ ~ minecraft:grass_block replace

# Non-linear 32-bit avalanche hash of (#x, #z, #salt) so blocks never loop or repeat patterns
scoreboard players operation #h gb = #z gb
scoreboard players operation #h gb *= #hc1 gb
scoreboard players operation #t gb = #x gb
scoreboard players operation #t gb *= #hc2 gb
scoreboard players operation #h gb += #t gb
scoreboard players operation #h gb += #salt gb

# Round 1: fold high 16 bits into low bits and multiply
scoreboard players operation #t gb = #h gb
scoreboard players operation #t gb /= #hshift gb
scoreboard players operation #h gb += #t gb
scoreboard players operation #h gb *= #hc3 gb
scoreboard players add #h gb 1013904223

# Round 2: second avalanche pass
scoreboard players operation #t gb = #h gb
scoreboard players operation #t gb /= #hshift gb
scoreboard players operation #h gb += #t gb
scoreboard players operation #h gb *= #hc4 gb
scoreboard players add #h gb 12345

# Ensure non-negative before modulo #n
execute if score #h gb matches ..-1 run scoreboard players operation #h gb *= #neg1 gb
execute if score #h gb matches ..-1 run scoreboard players set #h gb 0
scoreboard players operation #h gb %= #n gb
execute store result storage gridblock:tmp args.i int 1 run scoreboard players get #h gb
function gridblock:pick with storage gridblock:tmp args
function gridblock:set with storage gridblock:tmp args
