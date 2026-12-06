execute \
    unless score #tpa pack_enabled matches 1 \
    run return fail

scoreboard players reset @a tpa_id
execute \
    as @a \
    run tag @s remove _tpa_assigned
scoreboard players set #tpa_counter db 0
function tpa:_assign_ids

function main:affiliated/trigger/handle {objective:"tpa_id_list", handler:"tpa:_show_list"}
function main:affiliated/trigger/handle {objective:"tpa_request", handler:"tpa:request"}
function main:affiliated/trigger/handle {objective:"tpa_accept", handler:"tpa:accept"}
function main:affiliated/trigger/handle {objective:"tpa_deny", handler:"tpa:deny"}
function main:affiliated/trigger/handle {objective:"tpa_cancel", handler:"tpa:cancel"}

function tpa:timeout
