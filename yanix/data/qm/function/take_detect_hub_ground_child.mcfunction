# ========================================
# qm:take_detect_hub_ground_child - hub 菜单按钮拿取处理（掉落物形态）
# 需 as 掉落物实体执行；为最近玩家触发并销毁标记掉落物
# ========================================

# 「切换游玩模式」→ 请求模式选择对话框
execute \
    if items entity @s contents *[custom_data~{menu:"hub",action:"mode"}] \
    at @s as @p[distance=..4] \
    run tag @s add request_mode_menu

# 「饰品菜单」→ 将 hub 箱子切换为饰品箱子
execute \
    if items entity @s contents *[custom_data~{menu:"hub",action:"accessories"}] \
    at @s as @p[distance=..4] \
    run function qm:hub/switch_to_accessories

# 销毁已识别的 hub 掉落物，避免每 2 tick 重复触发
execute \
    if items entity @s contents *[custom_data~{menu:"hub"}] \
    run kill @s