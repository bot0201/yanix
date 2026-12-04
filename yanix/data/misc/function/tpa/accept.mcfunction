# 接收端（@s）接受请求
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
