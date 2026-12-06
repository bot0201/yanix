## 此函数用于按 UID 匹配在线玩家并打标签
# 需要传参：as @s（UID 来源玩家）、objective宏（UID 来源计分板）、tag宏（匹配后打的标签）

$execute \
    store result score #lib_match_uid db \
    run scoreboard players get @s $(objective)

$tag @a remove $(tag)

$execute \
    as @a \
    if score @s uid = #lib_match_uid db \
    run tag @s add $(tag)

scoreboard players set #lib_match_uid db 0
