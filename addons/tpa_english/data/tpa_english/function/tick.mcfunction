# ========================================
# English TPA - 每 2 tick 逻辑
# 由 #main:affiliated/tick_2 调用
# ========================================

# 附属包切换处理（必须无条件调用，否则禁用后无法重新启用）
function main:affiliated/pack/handle {id:"tpa_english", name:"English TPA"}

# 门控：仅在启用时运行业务逻辑
execute \
    if score #tpa_english pack_enabled matches 1 \
    run function tpa_english:tick_enabled