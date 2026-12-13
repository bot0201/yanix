# ========================================
# qm:refresh_hub_bg_child（宏）
# 填充 hub 箱子菜单单格背景板；非 hub 物品先弹出避免覆盖丢失
# 需 as 箱子矿车实体执行；参数：slot → 槽位编号（0~26）
# ========================================
$execute \
    if items entity @s container.$(slot) * \
    unless items entity @s container.$(slot) *[custom_data~{menu:"hub"}] \
    run function qm:chest/drop_slot_entity {slot:$(slot)}
$item replace entity @s container.$(slot) with minecraft:light_gray_stained_glass_pane[\
    minecraft:custom_data={\
        menu:"hub",\
        ui:1\
    },\
    minecraft:item_name="背景板",\
    minecraft:tooltip_display={hide_tooltip:true}\
]