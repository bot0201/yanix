# 接收端（@s = 目标玩家）：标记弹出对话框并提示
tag @s add tpa_dialog

execute \
    if score @s tpa_req_type matches 1 \
    run tellraw @s [{"text":"[TPA] ","color":"gold"},{"selector":"@a[tag=tpa_requester_marker]","color":"yellow"},{"text":" 请求传送到你身边","color":"white"}]

execute \
    if score @s tpa_req_type matches 2 \
    run tellraw @s [{"text":"[TPA] ","color":"gold"},{"selector":"@a[tag=tpa_requester_marker]","color":"yellow"},{"text":" 请求你传送到他身边","color":"white"}]
