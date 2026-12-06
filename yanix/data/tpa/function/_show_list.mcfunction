tag @s add tpa_list_viewer
tellraw @s [\
    {"text":"===== 在线玩家列表 =====","color":"gold","bold":true}\
]

function tpa:_show_lines

tag @s remove tpa_list_viewer
