$execute \
    if data storage misc:tpa back_$(uid) \
    run function misc:tpa/back/tp with storage misc:tpa back_$(uid)
$execute \
    unless data storage misc:tpa back_$(uid) \
    run tellraw @s {"text":"你还没有可返回的位置！","color":"red"}
