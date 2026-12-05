# 读取目标 UID，标记类型 1（tpa），进入统一请求流程
scoreboard players set #tpa_type db 1
execute \
    store result score #tpa_target db \
    run scoreboard players get @s tpa
scoreboard players set @s tpa 0

function misc:tpa/req/setup
