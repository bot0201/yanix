# 接收端（@s）请求超时：通知双方并清理
function lib:tools/match_uid {objective:"tpa_req_from", tag:"tpa_requester_player"}

execute \
    as @p[tag=tpa_requester_player] \
    run tellraw @s {"text":"你的传送请求已超时！","color":"gray"}
tellraw @s {"text":"收到的传送请求已超时！","color":"gray"}

function misc:tpa/clear_request
