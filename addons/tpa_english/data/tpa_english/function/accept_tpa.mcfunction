# 类型 1（tpa）：请求者传送到接收者
# 请求者先记录返回点，再传送
execute \
    as @p[tag=tpaen_requester_player] \
    run function tpa_english:back/set
tp @p[tag=tpaen_requester_player] @s
tellraw @p[tag=tpaen_requester_player] {"text":"Your teleport request has been accepted!","color":"green"}