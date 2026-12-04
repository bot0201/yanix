# 接收端（@s）拒绝请求
scoreboard players set @s tpaccept 0

# 读取并匹配请求者
execute \
    store result score #tpa_requester db \
    run scoreboard players get @s tpa_req_from
tag @a remove tpa_requester_player
execute \
    as @a \
    if score @s uid = #tpa_requester db \
    run tag @s add tpa_requester_player

# 通知双方
execute \
    as @p[tag=tpa_requester_player] \
    run tellraw @s {"text":"对方拒绝了你的传送请求！","color":"red"}
tellraw @s {"text":"你拒绝了传送请求！","color":"yellow"}

function misc:tpa/clear_request
