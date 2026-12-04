# 直接把错误的tpa trigger项拉回
execute \
    as @a \
    unless score @s tpa_first matches 0..1 \
    run scoreboard players set @s tpa_first 0
