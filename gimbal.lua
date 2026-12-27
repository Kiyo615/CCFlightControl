local ID_master 
local proto = "gimbal_protocol"
local gimbal 
local data 

local function init()
    -- open the modem
    peripheral.find("modem", rednet.open)
    if not rednet.isOpen() then
        error("No modem found", 0)
    end
    -- find gimbal sensor
    gimbal = peripheral.find("gimbal_sensor")
    if not gimbal then 
        error("No gimbal_sensor found", 0)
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
    -- get location 
    posx, posy, posz = gps.locate()
    -- get angles 
    angles = gimbal.getAngles() 
    angx, angy = angles[1], angles[2]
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