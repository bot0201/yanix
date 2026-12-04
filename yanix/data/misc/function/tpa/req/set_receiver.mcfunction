# 接收端（@s = 目标玩家）写入请求状态
scoreboard players operation @s tpa_req_from = #tpa_requester db
scoreboard players operation @s tpa_req_type = #tpa_type db
scoreboard players set @s tpa_req_timer 1200
