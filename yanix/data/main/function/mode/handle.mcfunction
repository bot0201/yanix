# ========================================
# main:mode/handle - 模式切换 trigger 处理
# 由 run_per_2_tick 调用（server 身份，可 enable trigger）
# ========================================

# 启用四个模式 trigger
scoreboard players enable @a mode_skyblock
scoreboard players enable @a mode_pve
scoreboard players enable @a mode_mining
scoreboard players enable @a mode_job

# 分发到单玩家处理（at @s 保证后续维度传送/最近玩家选择正确）
execute \
    as @a \
    at @s \
    run function main:mode/handle_child