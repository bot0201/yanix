# ========================================
# qm:take_detect - 箱子菜单物品拿取检测分发
# 遍历玩家（背包）与掉落物（地面），按物品携带的菜单类型标记分发到对应模块
# 玩家左键点击菜单物品后物品会停留在光标上，关闭界面/按 Q 后落到地面，
# 因此除检测背包外还需检测掉落物形态
# ========================================
execute \
    as @a \
    run function qm:take_detect_child

execute \
    as @e[type=item] \
    run function qm:take_detect_ground_child