# ========================================
# English TPA - 初始化
# 由 #main:affiliated/init 调用（yanix 全部核心模块 init 之后）
# ========================================

# 注册为可切换启用的附属包（默认禁用，通过雪球菜单「附属包」启用）
function main:affiliated/pack/register {id:"tpa_english"}

# 注册玩家触发器（供 /trigger 使用）
function main:affiliated/trigger/register {objective:"tpaen_tpa"}
function main:affiliated/trigger/register {objective:"tpaen_tpahere"}
function main:affiliated/trigger/register {objective:"tpaen_menu"}
function main:affiliated/trigger/register {objective:"tpaen_accept"}
function main:affiliated/trigger/register {objective:"tpaen_deny"}
function main:affiliated/trigger/register {objective:"tpaen_cancel"}
function main:affiliated/trigger/register {objective:"tpaen_back"}

# 状态计分板（dummy）
scoreboard objectives add tpaen_tp_to dummy
scoreboard objectives add tpaen_req_from dummy
scoreboard objectives add tpaen_req_type dummy
scoreboard objectives add tpaen_req_timer dummy