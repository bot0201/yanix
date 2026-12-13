# 请求端（@s）目标离线则清理外发状态
function lib:tools/match_uid {objective:"tpaen_tp_to", tag:"tpaen_target_player"}

execute \
    unless entity @p[tag=tpaen_target_player] \
    run tellraw @s {"text":"The player you requested is offline, your request has been cancelled!","color":"red"}
execute \
    unless entity @p[tag=tpaen_target_player] \
    run scoreboard players set @s tpaen_tp_to 0
execute \
    unless entity @p[tag=tpaen_target_player] \
    run scoreboard players set @s tpaen_req_timer 0

tag @a remove tpaen_target_player
scoreboard players set #tpaen_target db 0