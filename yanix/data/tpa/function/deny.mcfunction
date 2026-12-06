execute \
    unless entity @s[tag=tpa_target_marked] \
    run tellraw @s [{"text":"没有待处理的传送请求","color":"red"}]
execute \
    unless entity @s[tag=tpa_target_marked] \
    run return fail

execute \
    as @a[tag=tpa_waiting] \
    run tellraw @s [\
        {"text":"你的传送请求被目标玩家拒绝了","color":"red"}\
    ]

tellraw @s [{"text":"已拒绝传送请求","color":"green"}]

scoreboard players reset @a tpa_waiting
scoreboard players reset @a tpa_target_id
execute \
    as @a \
    run tag @s remove tpa_waiting
execute \
    as @a \
    run tag @s remove tpa_target_marked
scoreboard players reset #tpa_waiter_id db
scoreboard players reset #tpa_target_id db
scoreboard players reset #tpa_expire_time db
