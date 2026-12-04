# tpa请求
execute \
    as @a \
    unless score @s tpa_first matches ..-1 \
    run function misc:tpa/trigger/first/start
