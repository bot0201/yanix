$execute \
    if entity @s[tag=$(holding_tag)] \
    if items entity @s weapon.offhand minecraft:ender_eye[minecraft:custom_data~{gun:"$(gun_id)"}] \
    if score @s $(mag_score) matches $(mag_max).. \
    unless score @s attach_mag = #mag_extended const \
    run tellraw @s {"text":"你的弹匣是满的...","color":"red"}
$execute \
    if entity @s[tag=$(holding_tag)] \
    if items entity @s weapon.offhand minecraft:ender_eye[minecraft:custom_data~{gun:"$(gun_id)"}] \
    if score @s $(mag_score) matches $(mag_max).. \
    unless score @s attach_mag = #mag_extended const \
    run tellraw @s {"text":"你的弹匣是满的...","color":"red"}
$execute \
    if entity @s[tag=$(holding_tag)] \
    if items entity @s weapon.offhand minecraft:ender_eye[minecraft:custom_data~{gun:"$(gun_id)"}] \
    if score @s $(mag_score) matches $(mag_max_extended).. \
    if score @s attach_mag = #mag_extended const \
    run tellraw @s {"text":"你的弹匣是满的...","color":"red"}
$execute \
    if entity @s[tag=$(holding_tag)] \
    if items entity @s weapon.offhand minecraft:ender_eye[minecraft:custom_data~{gun:"$(gun_id)"}] \
    unless score @s $(mag_score) matches $(mag_max).. \
    unless score @s $(bullet_score) matches ..0 \
    unless score @s attach_mag = #mag_extended const \
    run function $(reload_handler)
$execute \
    if entity @s[tag=$(holding_tag)] \
    if items entity @s weapon.offhand minecraft:ender_eye[minecraft:custom_data~{gun:"$(gun_id)"}] \
    unless score @s $(mag_score) matches $(mag_max_extended).. \
    unless score @s $(bullet_score) matches ..0 \
    if score @s attach_mag = #mag_extended const \
    run function $(reload_handler)
