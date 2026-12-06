execute \
    as @a \
    run tellraw @a[tag=tpa_list_viewer] [\
        {"text":"  ID: ","color":"gray"},\
        {"score":{"name":"@s","objective":"tpa_id"},"color":"gold"},\
        {"text":"  ","color":"white"},\
        {"selector":"@s","color":"aqua"}\
    ]
