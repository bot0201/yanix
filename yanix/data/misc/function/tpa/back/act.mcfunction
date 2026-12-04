# 返回上一位置
scoreboard players set @s back 0

execute \
    store result storage misc:tpa_temp uid int 1 \
    run scoreboard players get @s uid
function misc:tpa/back/act_macro with storage misc:tpa_temp
