# ========================================
# English TPA - 启用后的每 2 tick 业务逻辑
# 仅在 pack_enabled = 1 时由 tpa_english:tick 调用
# ========================================

# 触发器分发（enable + 检测 + 路由，处理完后由 helper 自动重置）
function main:affiliated/trigger/handle {objective:"tpaen_tpa", handler:"tpa_english:req/tpa"}
function main:affiliated/trigger/handle {objective:"tpaen_tpahere", handler:"tpa_english:req/tpahere"}
function main:affiliated/trigger/handle {objective:"tpaen_menu", handler:"tpa_english:menu_open"}
function main:affiliated/trigger/handle {objective:"tpaen_accept", handler:"tpa_english:accept"}
function main:affiliated/trigger/handle {objective:"tpaen_deny", handler:"tpa_english:deny"}
function main:affiliated/trigger/handle {objective:"tpaen_cancel", handler:"tpa_english:cancel"}
function main:affiliated/trigger/handle {objective:"tpaen_back", handler:"tpa_english:back/act"}

# 对话框显示与请求超时
function tpa_english:dialog
function tpa_english:timeout