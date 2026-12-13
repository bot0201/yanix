# 接收端（@s）接受请求

# 读取并匹配请求者
function lib:tools/match_uid {objective:"tpaen_req_from", tag:"tpaen_requester_player"}

# 请求者已离线：清理并结束
execute \
    unless entity @p[tag=tpaen_requester_player] \
    run tellraw @s {"text":"That player is offline, the request has expired!","color":"red"}
execute \
    unless entity @p[tag=tpaen_requester_player] \
    run function tpa_english:clear_request
execute \
    unless entity @p[tag=tpaen_requester_player] \
    run return 0

# 按请求类型执行传送
execute \
    if score @s tpaen_req_type matches 1 \
    run function tpa_english:accept_tpa
execute \
    if score @s tpaen_req_type matches 2 \
    run function tpa_english:accept_tpahere

# 清理请求状态
function tpa_english:clear_request