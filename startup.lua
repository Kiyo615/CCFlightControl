
print('Booting...')
print('Deleting previously stored file...')
fs.delete("gimbal.lua")
print('Loading gimbal...')
local url = "https://raw.githubusercontent.com/Kiyo615/CCFlightControl/refs/heads/mainDev/gimbal.lua?t=" .. os.epoch("utc")
shell.run("wget", url, "gimbal.lua")
shell.run("gimbal.lua")