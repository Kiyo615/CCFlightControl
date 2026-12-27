
print('Booting...')
print('Deleting previously stored file...')
fs.delete("gimbal.lua")
print('Loading gimbal...')
shell.run("wget https://raw.githubusercontent.com/Kiyo615/CCFlightControl/refs/heads/mainDev/gimbal.lua gimbal.lua")
shell.run("gimbal.lua")