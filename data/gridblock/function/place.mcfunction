# Dimension-aware palette selection, followed by the original deterministic hash.
# The Nether path has a deliberate ending: Netherite Block, then a Blaze Spawner.
# Nothing is generated beyond the spawner.
execute if dimension minecraft:the_nether if score #z gb matches 1010 run return run setblock ~ ~ ~ minecraft:netherite_block strict
execute if dimension minecraft:the_nether if score #z gb matches 1013 run return run setblock ~ ~ ~ minecraft:spawner{SpawnData:{entity:{id:"minecraft:blaze"}},Delay:20,MinSpawnDelay:200,MaxSpawnDelay:800,SpawnCount:4,MaxNearbyEntities:6,RequiredPlayerRange:16,SpawnRange:4} strict
execute if dimension minecraft:the_nether if score #z gb matches 1014.. run return 0

execute if dimension minecraft:the_nether run function gridblock:prepare_nether_palette
execute unless dimension minecraft:the_nether run data modify storage gridblock:blocks list set from storage gridblock:overworld list
execute unless dimension minecraft:the_nether store result score #n gb run data get storage gridblock:blocks list
# Spawn footing: grass block in Overworld, netherrack in Nether.
execute if score #x gb matches 8 if score #z gb matches 8 if dimension minecraft:the_nether run return run setblock ~ ~ ~ minecraft:netherrack strict
execute if score #x gb matches 8 if score #z gb matches 8 unless dimension minecraft:the_nether run return run setblock ~ ~ ~ minecraft:grass_block strict
scoreboard players operation #h gb = #x gb
scoreboard players operation #h gb %= #hm gb
scoreboard players operation #t gb = #z gb
scoreboard players operation #t gb %= #hm gb
scoreboard players operation #h gb *= #hm gb
scoreboard players operation #h gb += #t gb

scoreboard players operation #h gb %= #hp gb
scoreboard players operation #h gb += #salt gb
scoreboard players operation #h gb %= #hp gb
scoreboard players operation #h gb *= #hk1 gb
scoreboard players add #h gb 12345
scoreboard players operation #h gb %= #hp gb
scoreboard players operation #h gb *= #hk2 gb
scoreboard players add #h gb 6789
scoreboard players operation #h gb %= #hp gb

scoreboard players operation #h gb %= #n gb
execute store result storage gridblock:tmp args.i int 1 run scoreboard players get #h gb
function gridblock:pick with storage gridblock:tmp args
function gridblock:set with storage gridblock:tmp args
