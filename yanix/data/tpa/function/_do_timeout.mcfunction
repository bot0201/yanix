execute \
    as @a[tag=tpa_waiting] \
    run tellraw @s [\
        {"text":"传送请求已超时","color":"red"}\
    ]

execute \
    as @a \
    run tag @s remove tpa_waiting
execute \
    as @a \
    run tag @s remove tpa_target_marked
scoreboard players reset @a tpa_waiting
scoreboard players reset @a tpa_target_id
scoreboard players reset #tpa_waiter_id db
scoreboard players reset #tpa_target_id db
scoreboard players reset #tpa_expire_time db
