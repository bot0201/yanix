# 接收端（@s = 目标玩家）：标记弹出对话框并提示
tag @s add tpaen_dialog

execute \
    if score @s tpaen_req_type matches 1 \
    run tellraw @s [{"text":"[TPA] ","color":"gold"},{"selector":"@a[tag=tpaen_requester_marker]","color":"yellow"},{"text":" requests to teleport to you","color":"white"}]

execute \
    if score @s tpaen_req_type matches 2 \
    run tellraw @s [{"text":"[TPA] ","color":"gold"},{"selector":"@a[tag=tpaen_requester_marker]","color":"yellow"},{"text":" requests you to teleport to them","color":"white"}]