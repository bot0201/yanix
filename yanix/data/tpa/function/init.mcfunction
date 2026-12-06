function main:affiliated/pack/register {id:"tpa"}

function main:affiliated/trigger/register {objective:"tpa_id_list"}
function main:affiliated/trigger/register {objective:"tpa_request"}
function main:affiliated/trigger/register {objective:"tpa_accept"}
function main:affiliated/trigger/register {objective:"tpa_deny"}
function main:affiliated/trigger/register {objective:"tpa_cancel"}

scoreboard objectives add tpa_id dummy
scoreboard objectives add tpa_waiting dummy
scoreboard objectives add tpa_target_id dummy

scoreboard objectives setdisplay list tpa_id
