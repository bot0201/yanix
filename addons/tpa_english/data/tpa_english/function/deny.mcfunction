# 接收端（@s）拒绝请求

# 读取并匹配请求者
function lib:tools/match_uid {objective:"tpaen_req_from", tag:"tpaen_requester_player"}

# 通知双方
execute \
    as @p[tag=tpaen_requester_player] \
    run tellraw @s {"text":"Your teleport request was denied!","color":"red"}
tellraw @s {"text":"You denied the teleport request.","color":"yellow"}

function tpa_english:clear_request