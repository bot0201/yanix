# ========================================
# qm:take_detect_hub_child - hub 菜单按钮拿取处理（背包形态）
# 需 as 玩家执行
# ========================================

# 「切换游玩模式」→ 请求模式选择对话框
execute \
    if items entity @s container.* *[custom_data~{menu:"hub",action:"mode"}] \
    run tag @s add request_mode_menu

# 「饰品菜单」→ 将 hub 箱子切换为饰品箱子
execute \
    if items entity @s container.* *[custom_data~{menu:"hub",action:"accessories"}] \
    run function qm:hub/switch_to_accessories

# 清理 hub 按钮物品（背景板由 take_detect_child 统一清理 ui:1）
clear @s *[custom_data~{menu:"hub",action:"mode"}]
clear @s *[custom_data~{menu:"hub",action:"accessories"}]