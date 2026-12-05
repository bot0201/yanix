# 请求端（@s）目标离线则清理外发状态
function lib:tools/match_uid {objective:"tpa_tp_to", tag:"tpa_target_player"}

execute \
    unless entity @p[tag=tpa_target_player] \
    run tellraw @s {"text":"对方已离线，你的传送请求已失效！","color":"red"}
execute \
    unless entity @p[tag=tpa_target_player] \
    run scoreboard players set @s tpa_tp_to 0
execute \
    unless entity @p[tag=tpa_target_player] \
    run scoreboard players set @s tpa_req_timer 0

tag @a remove tpa_target_player
scoreboard players set #tpa_target db 0
