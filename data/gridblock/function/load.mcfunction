# --- config ---------------------------------------------------------------
scoreboard objectives add gb dummy
scoreboard objectives add gb_mine_ench minecraft.mined:minecraft.enchanting_table
scoreboard objectives add gb_pb_cd dummy
scoreboard objectives add gb_biome_zone dummy
scoreboard objectives add gb_ow_mile dummy

# Y level of the line (0 leaves the whole world below it free to build in)
scoreboard players set #gy gb 0
# the line runs at a fixed X, starting at this Z and extending into +Z
scoreboard players set #lx gb 8
scoreboard players set #lz0 gb 8
# repair pass half-size, in steps (4 => +/-8 blocks, covers creative reach)
scoreboard players set #repair_k gb 4
# generation pass half-size, in steps (32 => +/-64 blocks ahead/behind)
scoreboard players set #gen_k gb 32
# ticks between generation passes
scoreboard players set #gen_period gb 10
# --------------------------------------------------------------------------

# spacing = 3 (1 block, 2 air)
scoreboard players set #space gb 3
scoreboard players set #two gb 2

# /random seeds its sequences from the world seed; rolled once, then persisted
# in the scoreboard so the layout stays fixed for the lifetime of the world
execute unless score #salt gb matches -2147483648.. store result score #salt gb run random value 0..1000000 gridblock:salt

# hash constants for non-linear 32-bit avalanche mixer (no periodicity/looping)
scoreboard players set #hc1 gb 374761393
scoreboard players set #hc2 gb 668265263
scoreboard players set #hc3 gb 1103515245
scoreboard players set #hc4 gb 1664525
scoreboard players set #hshift gb 65536
scoreboard players set #neg1 gb -1

scoreboard players set #timer gb 0

# a full generation pass is a few tens of thousands of commands
gamerule max_command_sequence_length 1000000
gamerule respawn_radius 0
setworldspawn 8 1 8

function gridblock:palette
data modify storage gridblock:overworld list set from storage gridblock:blocks list
function gridblock:nether_palettes
execute store result score #n gb run data get storage gridblock:blocks list

# make sure the spawn block exists before anyone lands on it
scoreboard players set #x gb 8
scoreboard players set #z gb 8
execute positioned 8.0 0.0 8.0 run function gridblock:place

# Pre-build the fixed Nether Portal beside (8, 0, 8) so Overworld portals link to it naturally.
execute in minecraft:the_nether run forceload add 0 0 15 15
execute in minecraft:the_nether run function gridblock:nether_portal/build
execute in minecraft:the_nether run forceload remove 0 0 15 15

# Apply actual biome data to the Overworld and Nether path regions.
function gridblock:apply_biomes
