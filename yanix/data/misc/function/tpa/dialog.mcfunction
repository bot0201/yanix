# ========================================
# TPA 对话框显示（由 run_per_2_tick 的 server 身份调用，规避 /dialog 权限问题）
# ========================================

# 接收请求对话框
execute \
    as @a[tag=tpa_dialog] \
    run function misc:tpa/dialog_receive

# 主菜单对话框
execute \
    if entity @a[tag=tpa_menu_dialog] \
    run dialog show @a[tag=tpa_menu_dialog] misc:tpa_menu
tag @a[tag=tpa_menu_dialog] remove tpa_menu_dialog
