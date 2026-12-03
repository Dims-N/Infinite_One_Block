# Biome zone announcements (Nether) and distance milestones (Overworld).
execute store result score #mz gb run data get entity @s Pos[2]

execute if dimension minecraft:overworld run function gridblock:milestone_overworld
execute if dimension minecraft:the_nether run function gridblock:milestone_nether
