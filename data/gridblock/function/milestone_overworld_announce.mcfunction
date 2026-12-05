scoreboard players operation @s gb_ow_mile = #mile gb
scoreboard players operation #dist_disp gb = #mile gb
scoreboard players operation #dist_disp gb *= #hundred gb
execute unless entity @s[tag=gb_lang_id] run title @s actionbar [{text:"Distance Milestone: ",color:"gold",bold:true},{score:{name:"#dist_disp",objective:"gb"},color:"yellow",bold:true},{text:" Blocks!",color:"gold",bold:true}]
execute if entity @s[tag=gb_lang_id] run title @s actionbar [{text:"Milestone Jarak: ",color:"gold",bold:true},{score:{name:"#dist_disp",objective:"gb"},color:"yellow",bold:true},{text:" Blok!",color:"gold",bold:true}]
playsound minecraft:entity.experience_orb.pickup player @s ~ ~ ~ 0.6 1.2
