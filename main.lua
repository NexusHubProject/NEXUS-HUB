
local Nexus = {}

Nexus.Config = {
    Name = "NEXUS HUB",
    Version = "1.0",
    Theme = "Purple",
    Background = "Black"
}

function Nexus:GetInfo()
    return self.Config.Name .. " v" .. self.Config.Version
end

print(Nexus:GetInfo())

return Nexus
