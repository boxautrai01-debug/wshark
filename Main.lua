-- WSHARK HUB v0.2
-- Main module

local WSHARK = {}

WSHARK.Version = "0.2"
WSHARK.Name = "WSHARK HUB"

WSHARK.Config = {
    AutoFarm = false,
    AutoQuest = false,
    AutoRaid = false,
    RaceV4 = false,
    Notifications = true
}

function WSHARK:SetToggle(name, value)
    if self.Config[name] == nil then
        warn("[WSHARK] Toggle không tồn tại:", name)
        return
    end

    self.Config[name] = value

    print("[WSHARK]", name, value and "ON" or "OFF")
end

function WSHARK:GetConfig()
    return self.Config
end

function WSHARK:Init()
    print("================================")
    print("       WSHARK HUB v0.2")
    print("       System Loaded")
    print("================================")
end

return WSHARK
