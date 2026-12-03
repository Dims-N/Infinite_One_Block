# Determine current Nether biome zone along +Z.
execute if score #mz gb matches ..207 run scoreboard players set #zone gb 1
execute if score #mz gb matches 208..407 run scoreboard players set #zone gb 2
execute if score #mz gb matches 408..607 run scoreboard players set #zone gb 3
execute if score #mz gb matches 608..807 run scoreboard players set #zone gb 4
execute if score #mz gb matches 808..1009 run scoreboard players set #zone gb 5
execute if score #mz gb matches 1010.. run scoreboard players set #zone gb 6

execute unless score @s gb_biome_zone = #zone gb run function gridblock:milestone_nether_announce
