
# Five ordered Nether stretches along +Z.
# Crimson Forest 8-207 | Warped Forest 208-407 | Soul Sand Valley 408-607
# Basalt Deltas 608-807 | Nether Wastes 808-1007
execute if score #z gb matches ..207 run data modify storage gridblock:blocks list set from storage gridblock:crimson_forest list
execute if score #z gb matches 208..407 run data modify storage gridblock:blocks list set from storage gridblock:warped_forest list
execute if score #z gb matches 408..607 run data modify storage gridblock:blocks list set from storage gridblock:soul_sand_valley list
execute if score #z gb matches 608..807 run data modify storage gridblock:blocks list set from storage gridblock:basalt_deltas list
execute if score #z gb matches 808..1007 run data modify storage gridblock:blocks list set from storage gridblock:nether_wastes list
execute store result score #n gb run data get storage gridblock:blocks list
