# 读取目标 UID，标记类型 1（tpa），进入统一请求流程
scoreboard players set #tpaen_type db 1
execute \
    store result score #tpaen_target db \
    run scoreboard players get @s tpaen_tpa

function tpa_english:req/setup