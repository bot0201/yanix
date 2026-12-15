# ========================================
# run_per_1_tick - 每 tick 执行
# 放置需要即时响应的逻辑
# ========================================

# 破片手雷物理引擎（无手雷实体时跳过）
execute \
    if entity @e[type=marker,tag=grenade,limit=1] \
    run function pve:grenade/tick

# 磁吸炸弹物理引擎（无磁吸炸弹实体时跳过）
execute \
    if entity @e[type=marker,tag=magnetic_bomb,limit=1] \
    run function pve:magnetic_bomb/tick

# 模拟经营 - 电力系统
function mining_adventure:power/tick

# 快捷菜单（qm）- 手持 qm 时钟召唤/回收箱子菜单
function qm:tick

# 菜单雪球 - 检测投掷（using_item 对雪球不生效，改为检测投掷物实体）
function main:snowball_menu/detect

# 附属数据包 API：每 tick 钩子
function #main:affiliated/tick_1