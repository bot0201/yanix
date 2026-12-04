# ========================================
# TPA trigger 分发（每 3 tick，由 run_per_3_tick 调用）
# 1. 启用所有 trigger 目标
# 2. 单次 @a 扫描分发到子处理
# ========================================

scoreboard players enable @a tpa
scoreboard players enable @a tpahere
scoreboard players enable @a tpa_menu
scoreboard players enable @a tpaccept
scoreboard players enable @a tpacancel
scoreboard players enable @a back

execute \
    as @a \
    run function misc:tpa/trigger_handler_child
