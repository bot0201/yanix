$execute \
    as @a \
    if score @s uid matches $(uid) \
    run function misc:tpa/trigger/first/notice_and_tag
