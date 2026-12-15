# 按 trigger 分发到对应模式切换逻辑，并消费 trigger
execute \
    if score @s mode_skyblock matches 1.. \
    run function main:mode/switch_skyblock
execute \
    if score @s mode_skyblock matches 1.. \
    run scoreboard players set @s mode_skyblock 0

execute \
    if score @s mode_pve matches 1.. \
    run function main:mode/switch_pve
execute \
    if score @s mode_pve matches 1.. \
    run scoreboard players set @s mode_pve 0

execute \
    if score @s mode_mining matches 1.. \
    run function main:mode/switch_mining
execute \
    if score @s mode_mining matches 1.. \
    run scoreboard players set @s mode_mining 0

execute \
    if score @s mode_job matches 1.. \
    run function main:mode/switch_job
execute \
    if score @s mode_job matches 1.. \
    run scoreboard players set @s mode_job 0