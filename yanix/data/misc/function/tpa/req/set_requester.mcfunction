# 请求端（@s = 请求者）写入外发状态
scoreboard players operation @s tpa_tp_to = #tpa_target db
scoreboard players set @s tpa_req_timer 1200
