# 接收端（@s = 目标玩家）写入请求状态
scoreboard players operation @s tpaen_req_from = #tpaen_requester db
scoreboard players operation @s tpaen_req_type = #tpaen_type db
scoreboard players set @s tpaen_req_timer 1200