scoreboard players operation @p uid = #uid_highest db
scoreboard players add #uid_highest db 1
spawnpoint @p -38 71 0
tp @p 38 71 0

# 在此处添加新手礼包或玩家方面的初始化
tag @s add no_build

# UID 提示：按住 Tab 查看玩家列表，名字右侧数字即 UID
tellraw @s {"text":"[提示] 按住 Tab 键显示玩家列表，名字右侧的数字就是 UID","color":"aqua"}
