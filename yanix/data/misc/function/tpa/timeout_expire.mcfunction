# 接收端（@s）请求超时：通知双方并清理
execute \
    store result score #tpa_requester db \
    run scoreboard players get @s tpa_req_from
tag @a remove tpa_requester_player
execute \
    as @a \
    if score @s uid = #tpa_requester db \
    run tag @s add tpa_requester_player

execute \
    as @p[tag=tpa_requester_player] \
    run tellraw @s {"text":"你的传送请求已超时！","color":"gray"}
tellraw @s {"text":"收到的传送请求已超时！","color":"gray"}

function misc:tpa/clear_request
