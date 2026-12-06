# 请求者身份（@s）执行：校验并建立请求

# 记录请求者 UID
execute \
    store result score #tpa_requester db \
    run scoreboard players get @s uid

# 校验：不能向自己请求
execute \
    if score #tpa_requester db = #tpa_target db \
    run tellraw @s {"text":"不能向自己发送传送请求！","color":"red"}
execute \
    if score #tpa_requester db = #tpa_target db \
    run return 0

# 校验：目标必须在线
tag @a remove tpa_target_player
execute \
    as @a \
    if score @s uid = #tpa_target db \
    run tag @s add tpa_target_player
execute \
    unless entity @p[tag=tpa_target_player] \
    run tellraw @s {"text":"找不到该 UID 的在线玩家！","color":"red"}
execute \
    unless entity @p[tag=tpa_target_player] \
    run return 0

# 校验：目标没有待处理请求
execute \
    store result score #tpa_target_busy db \
    if entity @a[tag=tpa_target_player,scores={tpa_req_from=1..}]
execute \
    if score #tpa_target_busy db matches 1 \
    run tellraw @s {"text":"对方正忙，请稍后再试！","color":"red"}
execute \
    if score #tpa_target_busy db matches 1 \
    run return 0

# 校验：请求者没有外发请求
execute \
    if score @s tpa_tp_to matches 1.. \
    run tellraw @s {"text":"你已有待处理的传送请求！","color":"red"}
execute \
    if score @s tpa_tp_to matches 1.. \
    run return 0

# 建立请求：写入接收端与请求端状态
tag @s add tpa_requester_marker
execute \
    as @p[tag=tpa_target_player] \
    run function misc:tpa/req/set_receiver
function misc:tpa/req/set_requester
execute \
    as @p[tag=tpa_target_player] \
    run function misc:tpa/req/notify

# 清理临时数据
tag @a remove tpa_target_player
tag @a remove tpa_requester_marker
scoreboard players set #tpa_requester db 0
scoreboard players set #tpa_target db 0
scoreboard players set #tpa_target_busy db 0
scoreboard players set #tpa_type db 0
