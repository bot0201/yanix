# ========================================
# main:mode/init - 模式切换系统初始化
# 四个目标模式：空岛 / PVE / 模拟经营 / 职业战争
# ========================================

# 模式切换 trigger（qm「切换模式」对话框使用）
scoreboard objectives add mode_skyblock trigger
scoreboard objectives add mode_pve trigger
scoreboard objectives add mode_mining trigger
scoreboard objectives add mode_job trigger