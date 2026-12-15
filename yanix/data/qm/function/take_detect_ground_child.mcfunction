# ========================================
# qm:take_detect_ground_child - 掉落物形态的菜单物品分发
# 需 as 掉落物实体执行；按物品携带的菜单类型标记分发到对应模块
# ========================================
execute \
    if items entity @s contents *[custom_data~{menu:"accessories"}] \
    run function accessories:shop/take_detect_ground_child

execute \
    if items entity @s contents *[custom_data~{menu:"hub"}] \
    run function qm:take_detect_hub_ground_child