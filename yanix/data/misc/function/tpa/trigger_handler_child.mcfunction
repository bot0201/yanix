# 请求：传送到对方
execute \
    if score @s tpa matches 1.. \
    run function misc:tpa/req/tpa

# 请求：对方传送到自己
execute \
    if score @s tpahere matches 1.. \
    run function misc:tpa/req/tpahere

# 打开主菜单
execute \
    if score @s tpa_menu matches 1.. \
    run function misc:tpa/menu_open

# 接受 / 拒绝（由 dialog 按钮写入）
execute \
    if score @s tpaccept matches 1.. \
    run function misc:tpa/accept
execute \
    if score @s tpaccept matches ..-1 \
    run function misc:tpa/deny

# 取消外发请求
execute \
    if score @s tpacancel matches 1.. \
    run function misc:tpa/cancel

# 返回上一位置
execute \
    if score @s back matches 1.. \
    run function misc:tpa/back/act
