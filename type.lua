local ID_master 
local proto = "type_protocol"
local type 
local data 

local function init()
    -- open the modem
    peripheral.find("modem", rednet.open)
    if not rednet.isOpen() then
        error("No modem found", 0)
    end
    -- find type sensor
    type = peripheral.find("typewriter")
    if not type then 
        error("No typewriter found", 0)
    end
    -- identify master
    ID_master = rednet.lookup(proto)
    if not ID_master then
        error("Master computer ID not found", 0)
    end
    
    return 0 
end

--- main ---
-- run init
init()
while true do
    -- get input pressed
    posx, posy, posz = gps.locate()
    -- combine in struct 
    data = {
        posx,
        posy,
        posz,
        angx,
        angy}
    -- send data 
    rednet.send(ID_master, data, proto)
    -- repeat
    print(("pos: %.0f %.0f %.0f  ang: %.1f %.1f"):format(posx, posy, posz, angx, angy))
end

return 1