$execute \
    if data storage misc:tpa back_$(uid) \
    run function tpa_english:back/tp with storage misc:tpa back_$(uid)
$execute \
    unless data storage misc:tpa back_$(uid) \
    run tellraw @s {"text":"You have no return point yet!","color":"red"}