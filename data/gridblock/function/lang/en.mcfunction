tag @s remove gb_lang_id
tellraw @s [{text:"[Infinite One Block] ",color:"gold",bold:true},{text:"Language set to English! ",color:"green"},{text:"[Switch to ID]",color:"gray",click_event:{action:"run_command",command:"/function gridblock:lang/id"}}]
