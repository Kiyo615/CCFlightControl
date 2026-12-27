--declare 
local proto = "gimbal_protocol"
local monitor 
local data 

-- init
local function init()
    -- open the modem
    peripheral.find("modem", rednet.open)
    if not rednet.isOpen() then
        error("No modem found", 0)
    end
    rednet.host(proto,"master")

    -- find monitor sensor
    monitor = peripheral.find("monitor")
    if not monitor then 
        error("No monitor found", 0)
    end
    
    return 0 
end

-- main
init()
while true do
    -- read data ( recieve message )
    id, data = rednet.receive(proto, 1)
        -- posx, posy, posz, angx, angy
    if not data then 
        error("error to communicate with slave", 0)
    end
    local posx, posy, posz = data[1], data[2], data[3]
    local angx, angy = data[4], data[5]
    -- display it to monitor 
    monitor.clear()
    monitor.setCursorPos(1,1)
    monitor.write(("pos: %.0f %.0f %.0f"):format(posx, posy, posz))
    monitor.setCursorPos(1, 2)
    monitor.write(("ang: %.1f %.1f"):format(angx, angy))
end