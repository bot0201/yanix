# 类型 1（tpa）：请求者传送到接收者
tp @p[tag=tpa_requester_player] @s
tellraw @p[tag=tpa_requester_player] {"text":"对方已接受你的传送请求！","color":"green"}