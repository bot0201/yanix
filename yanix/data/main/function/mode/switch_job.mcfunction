# 切换到职业战争：退出当前模式 → 传送到职业战争维度 → 请求职业选择 GUI
function main:mode/exit
tag @s add gaming_job
execute in minecraft:kitbattle run tp @s 0 85 0
tag @s add request_job_gui