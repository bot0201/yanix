# ========================================
# main:snowball_menu/detect - 检测投掷出的菜单雪球
# 由 run_per_1_tick 每 tick 调用
# 说明：using_item 成就对雪球（即时投掷物）不生效，故改为检测投掷后生成的 snowball 实体
# ========================================
execute \
    as @e[type=snowball,nbt={Item:{components:{"minecraft:custom_data":{snowball_menu:1}}}}] \
    at @s \
    run function main:snowball_menu/on_throw