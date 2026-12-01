# ========================================
# 饰品商店 - 箱子菜单掉落物（地面）拿取检测
# 需 as 掉落物实体执行；检测到商品标记后为最近玩家触发购买/对话框，并销毁标记掉落物
# ========================================

# 购买标记物品 → 触发对应购买（最近玩家）
execute \
    if items entity @s contents *[custom_data~{buy:"astronaut_helmet"}] \
    at @s as @p[distance=..4] \
    run function accessories:shop/buy_astronaut_helmet

execute \
    if items entity @s contents *[custom_data~{buy:"mysterious_goggles"}] \
    at @s as @p[distance=..4] \
    run function accessories:shop/buy_mysterious_goggles

# 对话框入口 → 打开饰品商店对话框（最近玩家）
execute \
    if items entity @s contents *[custom_data~{buy:"dialog"}] \
    at @s as @p[distance=..4] \
    run function accessories:shop/buy_dialog

# 销毁已识别的标记掉落物，避免每 2 tick 重复触发
execute \
    if items entity @s contents *[custom_data~{buy:"astronaut_helmet"}] \
    run kill @s
execute \
    if items entity @s contents *[custom_data~{buy:"mysterious_goggles"}] \
    run kill @s
execute \
    if items entity @s contents *[custom_data~{buy:"dialog"}] \
    run kill @s