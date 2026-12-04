## 调用点：misc:tpa/trigger/trigger_handler
## 用于：存储计分板，调用宏命令并存储宏命令是否成功

# 存储计分板至storage
execute \
    store result storage minecraft:queued_tpa_player_find uid int 1 \
    run scoreboard players get @s tpa
function misc:tpa/trigger/first/macro with storage minecraft:queued_tpa_player_find uid

# 检查是否成功
execute if data storage minecraft:queued_tpa_player_find result