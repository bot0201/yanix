# ========================================
# English TPA - 对话框显示（由 tick_enabled 的 server 身份调用，规避 /dialog 权限问题）
# ========================================

# 接收请求对话框
execute \
    as @a[tag=tpaen_dialog] \
    run function tpa_english:dialog_receive

# 主菜单对话框
execute \
    if entity @a[tag=tpaen_menu_dialog] \
    run dialog show @a[tag=tpaen_menu_dialog] tpa_english:tpa_menu
tag @a[tag=tpaen_menu_dialog] remove tpaen_menu_dialog