# 类型 2（tpahere）：接收者传送到请求者
# 接收者先记录返回点，再传送
function misc:tpa/back/set
tp @s @p[tag=tpa_requester_player]
tellraw @s {"text":"你已传送到对方身边！","color":"green"}
