# ========================================
# run_per_3_tick - 每 3 tick 执行 (0.15s)
# 放置低频逻辑
# ========================================

# 箱子菜单系统（附近无玩家时跳过）
execute \
    positioned -10 69 -9 \
    if entity @a[distance=..16] \
    run function qm:tick_3

# 移动箱子菜单 (qm 箱子矿车) 刷新
function qm:refresh_mobile

# 成就授予（仅首次执行）
execute \
    unless score #advancement_granted db matches 1 \
    run function main:advancement/give_advancement
execute \
    unless score #advancement_granted db matches 1 \
    run scoreboard players set #advancement_granted db 1

# ----------
# 杂项
# ----------

# 玩家在线时间
function misc:online_time/online_time

# 注册
function main:users/reg_check

# 扫地机
function lib:fast_func/toggle_item_cleaner/handler

# 附属数据包 API：每 3 tick 钩子
function #main:affiliated/tick_3

# 处理TPA trigger
function misc:tpa/trigger_handler
