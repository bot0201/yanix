# 类型 2（tpahere）：接收者传送到请求者
# 接收者先记录返回点，再传送
function tpa_english:back/set
tp @s @p[tag=tpaen_requester_player]
tellraw @s {"text":"You have been teleported to the requester!","color":"green"}