scoreboard players operation @s gb_biome_zone = #zone gb
title @s times 10 45 15

execute if score #zone gb matches 1 unless entity @s[tag=gb_lang_id] run title @s subtitle {text:"Nether Zone 1/5",color:"gray"}
execute if score #zone gb matches 1 if entity @s[tag=gb_lang_id] run title @s subtitle {text:"Zona Nether 1/5",color:"gray"}
execute if score #zone gb matches 1 run title @s title {text:"Crimson Forest",color:"red",bold:true}

execute if score #zone gb matches 2 unless entity @s[tag=gb_lang_id] run title @s subtitle {text:"Nether Zone 2/5 • Enderman Territory!",color:"gray"}
execute if score #zone gb matches 2 if entity @s[tag=gb_lang_id] run title @s subtitle {text:"Zona Nether 2/5 • Tempat Enderman!",color:"gray"}
execute if score #zone gb matches 2 run title @s title {text:"Warped Forest",color:"aqua",bold:true}

execute if score #zone gb matches 3 unless entity @s[tag=gb_lang_id] run title @s subtitle {text:"Nether Zone 3/5",color:"gray"}
execute if score #zone gb matches 3 if entity @s[tag=gb_lang_id] run title @s subtitle {text:"Zona Nether 3/5",color:"gray"}
execute if score #zone gb matches 3 run title @s title {text:"Soul Sand Valley",color:"gold",bold:true}

execute if score #zone gb matches 4 unless entity @s[tag=gb_lang_id] run title @s subtitle {text:"Nether Zone 4/5",color:"gray"}
execute if score #zone gb matches 4 if entity @s[tag=gb_lang_id] run title @s subtitle {text:"Zona Nether 4/5",color:"gray"}
execute if score #zone gb matches 4 run title @s title {text:"Basalt Deltas",color:"gray",bold:true}

execute if score #zone gb matches 5 unless entity @s[tag=gb_lang_id] run title @s subtitle {text:"Nether Zone 5/5",color:"gray"}
execute if score #zone gb matches 5 if entity @s[tag=gb_lang_id] run title @s subtitle {text:"Zona Nether 5/5",color:"gray"}
execute if score #zone gb matches 5 run title @s title {text:"Nether Wastes",color:"dark_red",bold:true}

execute if score #zone gb matches 6 run title @s subtitle {text:"Netherite Block & Blaze Spawner!",color:"yellow"}
execute if score #zone gb matches 6 unless entity @s[tag=gb_lang_id] run title @s title {text:"End of the Nether Line",color:"gold",bold:true}
execute if score #zone gb matches 6 if entity @s[tag=gb_lang_id] run title @s title {text:"Akhir Jalur Nether",color:"gold",bold:true}

playsound minecraft:block.note_block.chime player @s ~ ~ ~ 0.8 1.2
