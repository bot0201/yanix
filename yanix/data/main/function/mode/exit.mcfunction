# ========================================
# main:mode/exit - 自动退出当前模式
# 移除所有模式标签、职业战争职业技能标签、PVE 战斗状态标签
# 需 as 玩家执行
# ========================================

# ---- 模式标签（供好友系统等全局判断使用） ----
tag @s remove gaming_skyblock
tag @s remove gaming_pve
tag @s remove gaming_mining
tag @s remove gaming_job

# ---- 职业战争职业技能标签 ----
tag @s remove classic_soilder
tag @s remove archer
tag @s remove mage
tag @s remove healer
tag @s remove assassin
tag @s remove assassin_fighting
tag @s remove demolition
tag @s remove demolition_fighting

# ---- PVE 战斗状态标签（离开 PVE 时清理装填/射击残留状态） ----
tag @s remove reloading_m4a1
tag @s remove reloading_m1014
tag @s remove m1014_reload_cycle
tag @s remove reloading_awm
tag @s remove reloading_m2
tag @s remove shooting_m4a1
tag @s remove shooting_m1014
tag @s remove shooting_awm
tag @s remove shooting_m2
tag @s remove attach_consumed