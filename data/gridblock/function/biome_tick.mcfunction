# Re-apply biome data around the player's currently loaded position (64x28x64 area).
# Keeps nearby mob-spawning platforms (24+ blocks away) inside the real biome.
execute store result score #by gb run data get entity @s Pos[1]
execute store result score #biomez gb run data get entity @s Pos[2]

scoreboard players operation #by1 gb = #by gb
scoreboard players remove #by1 gb 14
scoreboard players operation #by2 gb = #by gb
scoreboard players add #by2 gb 13

# Clamp Y to valid dimension bounds (Overworld: -64..319, Nether: 0..255)
execute if dimension minecraft:overworld if score #by1 gb matches ..-65 run scoreboard players set #by1 gb -64
execute if dimension minecraft:overworld if score #by1 gb matches -64 run scoreboard players set #by2 gb -37
execute if dimension minecraft:overworld if score #by2 gb matches 320.. run scoreboard players set #by2 gb 319
execute if dimension minecraft:overworld if score #by2 gb matches 319 run scoreboard players set #by1 gb 292

execute if dimension minecraft:the_nether if score #by1 gb matches ..-1 run scoreboard players set #by1 gb 0
execute if dimension minecraft:the_nether if score #by1 gb matches 0 run scoreboard players set #by2 gb 27
execute if dimension minecraft:the_nether if score #by2 gb matches 256.. run scoreboard players set #by2 gb 255
execute if dimension minecraft:the_nether if score #by2 gb matches 255 run scoreboard players set #by1 gb 228

execute store result storage gridblock:tmp biome.y1 int 1 run scoreboard players get #by1 gb
execute store result storage gridblock:tmp biome.y2 int 1 run scoreboard players get #by2 gb

execute if dimension minecraft:overworld run data modify storage gridblock:tmp biome.biome set value "minecraft:plains"
execute if dimension minecraft:the_nether if score #biomez gb matches ..207 run data modify storage gridblock:tmp biome.biome set value "minecraft:crimson_forest"
execute if dimension minecraft:the_nether if score #biomez gb matches 208..407 run data modify storage gridblock:tmp biome.biome set value "minecraft:warped_forest"
execute if dimension minecraft:the_nether if score #biomez gb matches 408..607 run data modify storage gridblock:tmp biome.biome set value "minecraft:soul_sand_valley"
execute if dimension minecraft:the_nether if score #biomez gb matches 608..807 run data modify storage gridblock:tmp biome.biome set value "minecraft:basalt_deltas"
execute if dimension minecraft:the_nether if score #biomez gb matches 808.. run data modify storage gridblock:tmp biome.biome set value "minecraft:nether_wastes"

function gridblock:fill_biome_quad with storage gridblock:tmp biome
