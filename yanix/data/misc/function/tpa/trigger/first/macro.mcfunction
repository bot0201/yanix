execute \
    as @a \
    if score @s uid matches 1 \
    run function misc:tpa/trigger/first/notice_and_tag
