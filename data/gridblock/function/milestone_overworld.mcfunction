# Reset Nether biome zone tracker while in Overworld so entering Nether announces again.
scoreboard players set @s gb_biome_zone 0

# Distance from spawn (Z=8), announce every 100 blocks reached for the first time.
scoreboard players operation #dist gb = #mz gb
scoreboard players operation #dist gb -= #lz0 gb
scoreboard players set #hundred gb 100
scoreboard players operation #mile gb = #dist gb
scoreboard players operation #mile gb /= #hundred gb

execute unless score @s gb_ow_mile matches 0.. run scoreboard players set @s gb_ow_mile 0
execute if score #mile gb matches 1.. if score #mile gb > @s gb_ow_mile run function gridblock:milestone_overworld_announce
