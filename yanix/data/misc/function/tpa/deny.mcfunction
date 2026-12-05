# 接收端（@s）拒绝请求
scoreboard players set @s tpaccept 0

# 读取并匹配请求者
function lib:tools/match_uid {objective:"tpa_req_from", tag:"tpa_requester_player"}

# 通知双方
execute \
    as @p[tag=tpa_requester_player] \
    run tellraw @s {"text":"对方拒绝了你的传送请求！","color":"red"}
tellraw @s {"text":"你拒绝了传送请求！","color":"yellow"}

function misc:tpa/clear_request
