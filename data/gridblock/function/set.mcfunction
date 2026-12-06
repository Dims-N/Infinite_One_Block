$setblock ~ ~ ~ $(block) strict
# Trigger a sky-light update in the same chunk section without disturbing falling blocks at ~ ~ ~
execute if block ~ ~2 ~ minecraft:air run setblock ~ ~2 ~ minecraft:barrier replace
execute if block ~ ~2 ~ minecraft:barrier run setblock ~ ~2 ~ minecraft:air replace
