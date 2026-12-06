execute \
    unless score #tpa_expire_time db matches 1.. \
    run return fail

execute \
    store result score #tpa_now db \
    run time query gametime

execute \
    if score #tpa_now db >= #tpa_expire_time db \
    run function tpa:_do_timeout

scoreboard players reset #tpa_now db
