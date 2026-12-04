# ========================================
# TPA 系统初始化
# 由 misc:init 调用
# ========================================

# 玩家触发类（供 /trigger 使用）
scoreboard objectives add tpa trigger
scoreboard objectives add tpahere trigger
scoreboard objectives add tpa_menu trigger
scoreboard objectives add tpaccept trigger
scoreboard objectives add tpacancel trigger
scoreboard objectives add back trigger

# 状态类（dummy）
scoreboard objectives add tpa_tp_to dummy
scoreboard objectives add tpa_req_from dummy
scoreboard objectives add tpa_req_type dummy
scoreboard objectives add tpa_req_timer dummy

# 在玩家列表(list)栏显示 UID
scoreboard objectives setdisplay list uid
