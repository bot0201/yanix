# 清理接收端（@s）与对应请求端的请求状态
scoreboard players set @s tpa_req_from 0
scoreboard players set @s tpa_req_type 0
scoreboard players set @s tpa_req_timer 0

execute \
    as @p[tag=tpa_requester_player] \
    run scoreboard players set @s tpa_tp_to 0
execute \
    as @p[tag=tpa_requester_player] \
    run scoreboard players set @s tpa_req_timer 0

tag @a remove tpa_requester_player
scoreboard players set #tpa_requester db 0
