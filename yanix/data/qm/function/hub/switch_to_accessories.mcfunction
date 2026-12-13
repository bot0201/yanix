# ========================================
# qm:hub/switch_to_accessories - 将附近 hub 箱子切换为饰品箱子
# 需 as 玩家执行；先清空 hub 物品避免掉落物误触发，再切换标签
# ========================================

# 清空 hub 箱子物品（避免旧 hub 物品被弹出为掉落物重复触发）
execute \
    at @s \
    as @e[type=chest_minecart,tag=qm_hub,limit=1,distance=..8] \
    run function qm:hub/clear_items

# 标签从 qm_hub 切换为 qm_accessories
execute \
    at @s \
    run tag @e[type=chest_minecart,tag=qm_hub,limit=1,distance=..8] add qm_accessories
execute \
    at @s \
    run tag @e[type=chest_minecart,tag=qm_hub,limit=1,distance=..8] remove qm_hub