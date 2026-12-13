# 清理接收端（@s）与对应请求端的请求状态
scoreboard players set @s tpaen_req_from 0
scoreboard players set @s tpaen_req_type 0
scoreboard players set @s tpaen_req_timer 0

execute \
    as @p[tag=tpaen_requester_player] \
    run scoreboard players set @s tpaen_tp_to 0
execute \
    as @p[tag=tpaen_requester_player] \
    run scoreboard players set @s tpaen_req_timer 0

tag @a remove tpaen_requester_player
scoreboard players set #tpaen_requester db 0