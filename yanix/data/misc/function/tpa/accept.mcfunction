# 接收端（@s）接受请求
scoreboard players set @s tpaccept 0

# 读取并匹配请求者
function lib:tools/match_uid {objective:"tpa_req_from", tag:"tpa_requester_player"}

# 请求者已离线：清理并结束
execute \
    unless entity @p[tag=tpa_requester_player] \
    run tellraw @s {"text":"对方已离线，请求已失效！","color":"red"}
execute \
    unless entity @p[tag=tpa_requester_player] \
    run function misc:tpa/clear_request
execute \
    unless entity @p[tag=tpa_requester_player] \
    run return 0

# 按请求类型执行传送
execute \
    if score @s tpa_req_type matches 1 \
    run function misc:tpa/accept_tpa
execute \
    if score @s tpa_req_type matches 2 \
    run function misc:tpa/accept_tpahere

# 清理请求状态
function misc:tpa/clear_request
