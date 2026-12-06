scoreboard players add #tpa_counter db 1

execute \
    as @a[tag=!_tpa_assigned,limit=1] \
    run function tpa:_assign_one

execute \
    as @a[tag=!_tpa_assigned,limit=1] \
    run function tpa:_assign_ids
