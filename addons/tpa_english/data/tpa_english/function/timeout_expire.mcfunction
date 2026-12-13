# 接收端（@s）请求超时：通知双方并清理
function lib:tools/match_uid {objective:"tpaen_req_from", tag:"tpaen_requester_player"}

execute \
    as @p[tag=tpaen_requester_player] \
    run tellraw @s {"text":"Your teleport request has timed out!","color":"gray"}
tellraw @s {"text":"The teleport request you received has timed out!","color":"gray"}

function tpa_english:clear_request