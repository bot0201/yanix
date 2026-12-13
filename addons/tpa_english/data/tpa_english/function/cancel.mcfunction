# 请求端（@s）取消外发请求

# 读取目标并匹配
function lib:tools/match_uid {objective:"tpaen_tp_to", tag:"tpaen_target_player"}

# 清理接收端状态并通知
execute \
    as @p[tag=tpaen_target_player] \
    run tellraw @s {"text":"The requester cancelled their teleport request!","color":"gray"}
execute \
    as @p[tag=tpaen_target_player] \
    run scoreboard players set @s tpaen_req_from 0
execute \
    as @p[tag=tpaen_target_player] \
    run scoreboard players set @s tpaen_req_type 0
execute \
    as @p[tag=tpaen_target_player] \
    run scoreboard players set @s tpaen_req_timer 0

# 清理请求端状态
scoreboard players set @s tpaen_tp_to 0
scoreboard players set @s tpaen_req_timer 0

tag @a remove tpaen_target_player
scoreboard players set #tpaen_target db 0