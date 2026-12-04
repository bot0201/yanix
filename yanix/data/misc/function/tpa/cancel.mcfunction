# 请求端（@s）取消外发请求
scoreboard players set @s tpacancel 0

# 读取目标并匹配
execute \
    store result score #tpa_target db \
    run scoreboard players get @s tpa_tp_to
tag @a remove tpa_target_player
execute \
    as @a \
    if score @s uid = #tpa_target db \
    run tag @s add tpa_target_player

# 清理接收端状态并通知
execute \
    as @p[tag=tpa_target_player] \
    run tellraw @s {"text":"对方取消了传送请求！","color":"gray"}
execute \
    as @p[tag=tpa_target_player] \
    run scoreboard players set @s tpa_req_from 0
execute \
    as @p[tag=tpa_target_player] \
    run scoreboard players set @s tpa_req_type 0
execute \
    as @p[tag=tpa_target_player] \
    run scoreboard players set @s tpa_req_timer 0

# 清理请求端状态
scoreboard players set @s tpa_tp_to 0
scoreboard players set @s tpa_req_timer 0

tag @a remove tpa_target_player
scoreboard players set #tpa_target db 0
