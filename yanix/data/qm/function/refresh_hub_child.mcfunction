# ========================================
# qm:refresh_hub_child - 填充快捷菜单 hub 箱子（切换模式 / 饰品菜单）
# 需 as 箱子矿车实体执行
# ========================================

# ---- 背景板 ----
function qm:refresh_hub_bg_child {slot:0}
function qm:refresh_hub_bg_child {slot:1}
function qm:refresh_hub_bg_child {slot:2}
function qm:refresh_hub_bg_child {slot:3}
function qm:refresh_hub_bg_child {slot:4}
function qm:refresh_hub_bg_child {slot:5}
function qm:refresh_hub_bg_child {slot:6}
function qm:refresh_hub_bg_child {slot:7}
function qm:refresh_hub_bg_child {slot:8}
function qm:refresh_hub_bg_child {slot:9}
function qm:refresh_hub_bg_child {slot:10}
function qm:refresh_hub_bg_child {slot:12}
function qm:refresh_hub_bg_child {slot:13}
function qm:refresh_hub_bg_child {slot:14}
function qm:refresh_hub_bg_child {slot:16}
function qm:refresh_hub_bg_child {slot:17}
function qm:refresh_hub_bg_child {slot:18}
function qm:refresh_hub_bg_child {slot:19}
function qm:refresh_hub_bg_child {slot:20}
function qm:refresh_hub_bg_child {slot:21}
function qm:refresh_hub_bg_child {slot:22}
function qm:refresh_hub_bg_child {slot:23}
function qm:refresh_hub_bg_child {slot:24}
function qm:refresh_hub_bg_child {slot:25}
function qm:refresh_hub_bg_child {slot:26}

# ---- slot 11: 切换游玩模式 ----
execute \
    if items entity @s container.11 * \
    unless items entity @s container.11 *[custom_data~{menu:"hub"}] \
    run function qm:chest/drop_slot_entity {slot:11}
item replace entity @s container.11 with \
    minecraft:compass[\
        minecraft:custom_data={menu:"hub",action:"mode"},\
        minecraft:item_name={"text":"切换游玩模式","color":"gold","italic":false},\
        minecraft:lore=[\
            {"text":"点击选择要进入的模式","color":"gray","italic":false}\
        ]\
    ]

# ---- slot 15: 饰品菜单 ----
execute \
    if items entity @s container.15 * \
    unless items entity @s container.15 *[custom_data~{menu:"hub"}] \
    run function qm:chest/drop_slot_entity {slot:15}
item replace entity @s container.15 with \
    minecraft:iron_helmet[\
        minecraft:custom_data={menu:"hub",action:"accessories"},\
        minecraft:item_name={"text":"饰品菜单","color":"aqua","italic":false},\
        minecraft:lore=[\
            {"text":"点击打开饰品商店","color":"gray","italic":false}\
        ]\
    ]