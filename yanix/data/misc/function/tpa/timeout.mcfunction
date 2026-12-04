# ========================================
# 请求超时与状态清理（由 run_per_2_tick 调用）
# 计时器每 2 tick 减 2（等价每 tick 减 1），1200 ≈ 60 秒
# ========================================

# 接收端超时倒计时
execute \
    as @a[scores={tpa_req_from=1..}] \
    run scoreboard players remove @s tpa_req_timer 2

# 超时过期
execute \
    as @a[scores={tpa_req_from=1..,tpa_req_timer=..0}] \
    run function misc:tpa/timeout_expire

# 清理指向离线目标的外发请求
execute \
    as @a[scores={tpa_tp_to=1..}] \
    run function misc:tpa/check_target_online
