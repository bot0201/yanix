# 类型 1（tpa）：请求者传送到接收者
# 请求者先记录返回点，再传送
execute \
    as @p[tag=tpa_requester_player] \
    run function misc:tpa/back/set
tp @p[tag=tpa_requester_player] @s
tellraw @p[tag=tpa_requester_player] {"text":"对方已接受你的传送请求！","color":"green"}
