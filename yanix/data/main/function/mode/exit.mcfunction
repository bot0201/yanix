# ========================================
# main:mode/exit - 自动退出当前模式
# 移除所有模式标签、职业战争职业技能/状态标签、PVE 战斗状态标签
# 需 as 玩家执行
# ========================================

# ---- 模式标签（供好友系统等全局判断使用） ----
tag @s remove gaming_skyblock
tag @s remove gaming_mining
tag @s remove gaming_job

# ---- PVE 战斗状态标签（复用 PVE 自身清理逻辑，避免重复维护） ----
# 该函数同时移除 gaming_pve 标签
function pve:start_game/remove_tags_per_player

# ---- 职业战争职业技能标签 ----
tag @s remove classic_soilder
tag @s remove archer
tag @s remove mage
tag @s remove healer
tag @s remove assassin
tag @s remove assassin_fighting
tag @s remove demolition
tag @s remove demolition_fighting

# ---- 职业战争技能瞬态状态标签（切模式后残留会导致冷却显示/隐身/传送弓异常） ----
tag @s remove skill_fearless_cd
tag @s remove invisible
tag @s remove no_invisible
tag @s remove will_tp

# ---- 职业战争技能瞬态分数 ----
scoreboard players reset @s used_bow
scoreboard players reset @s skill_fearless_cd
scoreboard players reset @s skill_fearless_cd_seconds