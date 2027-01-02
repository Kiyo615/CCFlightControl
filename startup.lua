local base = "http://192.168.68.50:8000/"

local label = os.getComputerLabel()
if not label then
    error("No label set. Run: label set flight", 0)
end

local name = label .. ".lua"
print("Loading " .. name)

local res, err = http.get(base .. name)
if res then
    local code = res.readAll()
    res.close()
    local file = fs.open(name, "w")
    file.write(code)
    file.close()
    print("Updated " .. name)
else
    print("Download failed: " .. tostring(err))
    print("Using saved copy")
end

shell.run(name)