# 清除背包中的商店饰品标记物品
clear @s minecraft:glass[minecraft:custom_data~{buy:"astronaut_helmet"}]
clear @s minecraft:lead[minecraft:custom_data~{buy:"mysterious_goggles"}]
clear @s minecraft:glass[minecraft:custom_data~{buy:"mysterious_goggles"}]
clear @s minecraft:writable_book[minecraft:custom_data~{buy:"dialog"}]

# 检查是否已拥有
$execute \
    if score @s $(owns_score) matches 1 \
    run tellraw @s [{"text":"你已拥有$(item_name)！","color":"red"}]
$execute \
    if score @s $(owns_score) matches 1 \
    run return fail

# 检查绿宝石余额
execute \
    store result score #shop db \
    run clear @s minecraft:emerald 0
execute \
    unless score #shop db matches 3.. \
    run tellraw @s [{"text":"绿宝石不足！需要 3 个绿宝石","color":"red"}]
execute \
    unless score #shop db matches 3.. \
    run return fail

# 扣除 3 个绿宝石
clear @s minecraft:emerald 3

# 发放饰品
$scoreboard players set @s $(owns_score) 1
$tellraw @s [\
    {"text":"购买成功！","color":"green"},\
    {"text":" 你获得了 ","color":"white"},\
    {"text":"$(item_name)","color":"$(color)"}\
 ]
playsound minecraft:entity.player.levelup player @s ~ ~ ~ 1 1

$advancement revoke @s only $(advancement)

# debug 通知（持有 d_debug_acc / a_debug 标签者可见）
$function lib:tools/show_debug {\
    module:"acc",\
    module_full_name:"\"饰品\"",\
    content:"\"玩家购买了 $(item_name)\""\
}
