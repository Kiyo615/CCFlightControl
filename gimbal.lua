local ID_master = 0
local proto = "gimbal_protocol"
local gimbal = 0
local data = 0

local function init()
    -- open the modem
    peripheral.find("modem", rednet.open)
    if rednet.isOpen() ~= true then
        return 1
    end
    -- identify master
    ID_master = rednet.lookup(proto)
    if ID_master == nil then
        return 1
    end
    -- find gimbal sensor
    local gimbal = peripheral.find("gimbal_sensor")
    if gimbal == nil then 
        return 1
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
    angx, angy = gimbal.getAngles() 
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
end

return 1