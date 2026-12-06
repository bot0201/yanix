execute \
    unless score @s tpa_waiting matches 1 \
    run tellraw @s [{"text":"你没有待处理的请求","color":"red"}]
execute \
    unless score @s tpa_waiting matches 1 \
    run return fail

execute \
    as @a[tag=tpa_target_marked] \
    run tellraw @s [\
        {"text":"请求者已取消传送请求","color":"yellow"}\
    ]

tellraw @s [{"text":"请求已取消","color":"green"}]

tag @s remove tpa_waiting
scoreboard players reset @s tpa_waiting
scoreboard players reset @s tpa_target_id
execute \
    as @a \
    run tag @s remove tpa_target_marked
scoreboard players reset #tpa_waiter_id db
scoreboard players reset #tpa_target_id db
scoreboard players reset #tpa_expire_time db
