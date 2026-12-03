# Special unbreakable / no-drop blocks: drop the exact block item and remove it.
execute if block ~ ~ ~ minecraft:end_portal_frame run summon item ~ ~ ~ {Item:{id:"minecraft:end_portal_frame",count:1}}
execute if block ~ ~ ~ minecraft:end_portal_frame run setblock ~ ~ ~ minecraft:air replace
execute if block ~ ~ ~ minecraft:bedrock run summon item ~ ~ ~ {Item:{id:"minecraft:bedrock",count:1}}
execute if block ~ ~ ~ minecraft:bedrock run setblock ~ ~ ~ minecraft:air replace
execute if block ~ ~ ~ minecraft:barrier run summon item ~ ~ ~ {Item:{id:"minecraft:barrier",count:1}}
execute if block ~ ~ ~ minecraft:barrier run setblock ~ ~ ~ minecraft:air replace
execute if block ~ ~ ~ minecraft:reinforced_deepslate run summon item ~ ~ ~ {Item:{id:"minecraft:reinforced_deepslate",count:1}}
execute if block ~ ~ ~ minecraft:reinforced_deepslate run setblock ~ ~ ~ minecraft:air replace
execute if block ~ ~ ~ minecraft:spawner run summon item ~ ~ ~ {Item:{id:"minecraft:spawner",count:1}}
execute if block ~ ~ ~ minecraft:spawner run setblock ~ ~ ~ minecraft:air replace
execute if block ~ ~ ~ minecraft:trial_spawner run summon item ~ ~ ~ {Item:{id:"minecraft:trial_spawner",count:1}}
execute if block ~ ~ ~ minecraft:trial_spawner run setblock ~ ~ ~ minecraft:air replace
execute if block ~ ~ ~ minecraft:vault run summon item ~ ~ ~ {Item:{id:"minecraft:vault",count:1}}
execute if block ~ ~ ~ minecraft:vault run setblock ~ ~ ~ minecraft:air replace
execute if block ~ ~ ~ minecraft:command_block run summon item ~ ~ ~ {Item:{id:"minecraft:command_block",count:1}}
execute if block ~ ~ ~ minecraft:command_block run setblock ~ ~ ~ minecraft:air replace
execute if block ~ ~ ~ minecraft:repeating_command_block run summon item ~ ~ ~ {Item:{id:"minecraft:repeating_command_block",count:1}}
execute if block ~ ~ ~ minecraft:repeating_command_block run setblock ~ ~ ~ minecraft:air replace
execute if block ~ ~ ~ minecraft:chain_command_block run summon item ~ ~ ~ {Item:{id:"minecraft:chain_command_block",count:1}}
execute if block ~ ~ ~ minecraft:chain_command_block run setblock ~ ~ ~ minecraft:air replace
execute if block ~ ~ ~ minecraft:structure_block run summon item ~ ~ ~ {Item:{id:"minecraft:structure_block",count:1}}
execute if block ~ ~ ~ minecraft:structure_block run setblock ~ ~ ~ minecraft:air replace
execute if block ~ ~ ~ minecraft:jigsaw run summon item ~ ~ ~ {Item:{id:"minecraft:jigsaw",count:1}}
execute if block ~ ~ ~ minecraft:jigsaw run setblock ~ ~ ~ minecraft:air replace
execute if block ~ ~ ~ minecraft:budding_amethyst run summon item ~ ~ ~ {Item:{id:"minecraft:budding_amethyst",count:1}}
execute if block ~ ~ ~ minecraft:budding_amethyst run setblock ~ ~ ~ minecraft:air replace
execute if block ~ ~ ~ minecraft:light run summon item ~ ~ ~ {Item:{id:"minecraft:light",count:1}}
execute if block ~ ~ ~ minecraft:light run setblock ~ ~ ~ minecraft:air replace
execute if block ~ ~ ~ minecraft:end_portal run setblock ~ ~ ~ minecraft:air replace
execute if block ~ ~ ~ minecraft:end_gateway run setblock ~ ~ ~ minecraft:air replace

# If it was one of the special blocks above, it is now air; play sound and stop.
execute if block ~ ~ ~ minecraft:air run return run playsound minecraft:block.amethyst_block.break player @a[distance=..12] ~ ~ ~ 0.8 1.4

# Any other block: destroy instantly and drop its normal item(s).
setblock ~ ~ ~ minecraft:air destroy
