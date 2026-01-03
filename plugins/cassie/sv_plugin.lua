local PLUGIN = PLUGIN

util.AddNetworkString("ixCassieOpenMenu")
util.AddNetworkString("ixCassieTeleportToSitRoom")

net.Receive("ixCassieTeleportToSitRoom", function(len, ply)
    if not ( ply:IsAdmin() ) then
        return
    end

    local vector = net.ReadVector()
    ply:SetPos(vector)
end)