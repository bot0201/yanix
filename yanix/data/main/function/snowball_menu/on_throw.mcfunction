# ========================================
# main:snowball_menu/on_throw - 处理被投掷的菜单雪球
# 需 as 菜单雪球实体并 at @s 执行
# 投掷者即生成点附近最近玩家：为其补发雪球并请求打开菜单，随后销毁投掷物
# ========================================
execute \
    as @p[distance=..4] \
    run function main:snowball_menu/trigger

kill @s