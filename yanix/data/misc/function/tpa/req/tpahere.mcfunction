# 读取目标 UID，标记类型 2（tpahere），进入统一请求流程
scoreboard players set #tpa_type db 2
execute \
    store result score #tpa_target db \
    run scoreboard players get @s tpahere
scoreboard players set @s tpahere 0

function misc:tpa/req/setup
