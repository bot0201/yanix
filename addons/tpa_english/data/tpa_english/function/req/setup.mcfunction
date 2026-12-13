# 请求者身份（@s）执行：校验并建立请求

# 记录请求者 UID
execute \
    store result score #tpaen_requester db \
    run scoreboard players get @s uid

# 校验：不能向自己请求
execute \
    if score #tpaen_requester db = #tpaen_target db \
    run tellraw @s {"text":"You cannot send a teleport request to yourself!","color":"red"}
execute \
    if score #tpaen_requester db = #tpaen_target db \
    run return 0

# 校验：目标必须在线
tag @a remove tpaen_target_player
execute \
    as @a \
    if score @s uid = #tpaen_target db \
    run tag @s add tpaen_target_player
execute \
    unless entity @p[tag=tpaen_target_player] \
    run tellraw @s {"text":"No online player found with that UID!","color":"red"}
execute \
    unless entity @p[tag=tpaen_target_player] \
    run return 0

# 校验：目标没有待处理请求
execute \
    store result score #tpaen_target_busy db \
    if entity @a[tag=tpaen_target_player,scores={tpaen_req_from=1..}]
execute \
    if score #tpaen_target_busy db matches 1 \
    run tellraw @s {"text":"That player is busy, please try again later!","color":"red"}
execute \
    if score #tpaen_target_busy db matches 1 \
    run return 0

# 校验：请求者没有外发请求
execute \
    if score @s tpaen_tp_to matches 1.. \
    run tellraw @s {"text":"You already have a pending teleport request!","color":"red"}
execute \
    if score @s tpaen_tp_to matches 1.. \
    run return 0

# 建立请求：写入接收端与请求端状态
tag @s add tpaen_requester_marker
execute \
    as @p[tag=tpaen_target_player] \
    run function tpa_english:req/set_receiver
function tpa_english:req/set_requester
execute \
    as @p[tag=tpaen_target_player] \
    run function tpa_english:req/notify

# 清理临时数据
tag @a remove tpaen_target_player
tag @a remove tpaen_requester_marker
scoreboard players set #tpaen_requester db 0
scoreboard players set #tpaen_target db 0
scoreboard players set #tpaen_target_busy db 0
scoreboard players set #tpaen_type db 0