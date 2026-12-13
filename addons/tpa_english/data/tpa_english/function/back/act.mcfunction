# 返回上一位置
execute \
    store result storage misc:tpa_temp uid int 1 \
    run scoreboard players get @s uid
function tpa_english:back/act_macro with storage misc:tpa_temp