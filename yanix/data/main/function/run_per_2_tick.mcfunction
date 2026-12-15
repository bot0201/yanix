# ========================================
# run_per_2_tick - 每 2 tick 执行 (0.1s)
# 放置不需要每 tick 的常规逻辑
# 以下逻辑已拆分至子文件以便维护
# ========================================

# PVE 模块全部逻辑（无 PVE 玩家时跳过）
execute \
    if entity @a[tag=gaming_pve] \
    run function pve:tick_2

# 职业技能处理
function job:tick

# 职业技能击杀成就检查（有玩家在 kitbattle 时才执行）
execute \
    in minecraft:kitbattle \
    if entity @a[limit=1] \
    run function job:advancement/condition/check_kills/main

# 饰品 trigger 处理
function accessories:trigger_handler

# 箱子菜单物品拿取检测分发
function qm:take_detect

# 快捷菜单 trigger 处理
function qm:trigger_handler

# 模式切换 trigger 处理
function main:mode/handle

# 模拟经营卖矿 trigger 处理
function mining_adventure:sell/trigger_handler

# 模拟经营 - 建筑附属 tick 钩子
function #mining_adventure:affiliated/tick

# 空岛生存
function skyblock:tick
function skyblock:mode/dialog

# ========================================
# 对话框请求处理 (server 身份, /dialog 需要权限)
# ========================================
function pve:gun/attach/menu
function pve:gun/attach/menu_scope
function pve:gun/attach/menu_muzzle
function pve:gun/attach/menu_grip
function pve:gun/attach/menu_mag
function pve:gun/attach/list
function accessories:shop/dialog
function mining_adventure:power/dialog
function mining_adventure:house/dialog
function mining_adventure:sell/dialog
function main:snowball_menu/dialog
function main:snowball_menu/trigger_handler
function main:version/trigger_handler
function main:mode/dialog_show

# TPA 系统：对话框与请求超时
function misc:tpa/dialog
function misc:tpa/timeout

# 附属数据包 API：每 2 tick 钩子
function #main:affiliated/tick_2