# ========================================
# main:mode/dialog_show - 模式相关对话框显示
# 由 run_per_2_tick (server 身份) 调用，规避 /dialog 权限问题
# ========================================
execute \
    as @a[tag=request_mode_menu] \
    run function main:mode/dialog_show_mode_menu

execute \
    as @a[tag=request_job_gui] \
    run function main:mode/dialog_show_job_gui