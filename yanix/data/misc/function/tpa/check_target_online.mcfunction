# 请求端（@s）目标离线则清理外发状态
execute \
    store result score #tpa_target db \
    run scoreboard players get @s tpa_tp_to
tag @a remove tpa_target_player
execute \
    as @a \
    if score @s uid = #tpa_target db \
    run tag @s add tpa_target_player

execute \
    unless entity @p[tag=tpa_target_player] \
    run scoreboard players set @s tpa_tp_to 0
execute \
    unless entity @p[tag=tpa_target_player] \
    run scoreboard players set @s tpa_req_timer 0

tag @a remove tpa_target_player
scoreboard players set #tpa_target db 0
