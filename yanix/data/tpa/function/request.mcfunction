execute \
    if score @s tpa_waiting matches 1 \
    run tellraw @s [{"text":"你已有等待中的请求，请先取消","color":"red"}]
execute \
    if score @s tpa_waiting matches 1 \
    run return fail

execute \
    store result score #tpa_target_id db \
    run scoreboard players get @s tpa_request

execute \
    as @a \
    run tag @s remove tpa_target_marked
execute \
    as @a \
    if score @s tpa_id = #tpa_target_id db \
    run tag @s add tpa_target_marked

execute \
    unless entity @a[tag=tpa_target_marked] \
    run tellraw @s [{"text":"目标玩家不在线或编号无效","color":"red"}]
execute \
    unless entity @a[tag=tpa_target_marked] \
    run return fail

tag @s add tpa_waiting
scoreboard players set @s tpa_waiting 1
scoreboard players operation @s tpa_target_id = #tpa_target_id db
scoreboard players operation #tpa_waiter_id db = @s tpa_id

execute \
    store result score #tpa_expire_time db \
    run time query gametime
scoreboard players add #tpa_expire_time db 1200

tellraw @s [\
    {"text":"请求已发送给编号 ","color":"green"},\
    {"score":{"name":"#tpa_target_id","objective":"db"},"color":"gold"},\
    {"text":" 的玩家，请等待接受","color":"green"}\
]

execute \
    as @a[tag=tpa_target_marked] \
    run tellraw @s [\
        {"text":"[TPA] 玩家 ","color":"yellow"},\
        {"score":{"name":"#tpa_waiter_id","objective":"db"},"color":"gold"},\
        {"text":" 请求传送过来","color":"yellow"},\
        {"text":"\n","color":"white"},\
        {"text":"接受: ","color":"green","bold":true},\
        {"text":"/trigger tpa_accept set 1","color":"aqua"},\
        {"text":"    ","color":"white"},\
        {"text":"拒绝: ","color":"red","bold":true},\
        {"text":"/trigger tpa_deny set 1","color":"aqua"}\
    ]
