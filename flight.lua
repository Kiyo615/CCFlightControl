--declare 
local proto = "gimbal_protocol"
local monitor 
local data 
local north = vector.new(0,0,-1)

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
    local gim_posx, gim_posy, gim_posz = data[1], data[2], data[3]
    local angx, angy = data[4], data[5]
    -- pull computer location 
    local posx, posy, posz = gps.locate()
    -- do math for heading and velocity?
    local dx = gim_posx - posx
    local dy = gim_posy - posy
    local dz = gim_posz - posz
    local vehicle = vector.new(dx, 0, dz)
    vehicle = vehicle:normalize()
    local dot = north:dot(vehicle)
    local cross = north:cross(vehicle)
    local det = -cross.y
    local heading = math.atan2(det,dot)
    heading = (math.deg(heading) + 360) % 360
    
    -- display it to monitor 
    monitor.clear()
    monitor.setCursorPos(1,1)
    monitor.write(("pos: %.0f %.0f %.0f"):format(posx, posy, posz))
    monitor.setCursorPos(1, 2)
    monitor.write(("ang: %.1f %.1f"):format(angx, angy))
    monitor.setCursorPos(1, 3)
    monitor.write(("heading: %.f\176"):format(heading))
end