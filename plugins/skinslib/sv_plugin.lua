local PLUGIN = PLUGIN

util.AddNetworkString("ixUpdateSkin")

net.Receive("ixUpdateSkin", function(len, ply)
    local char = ply:GetCharacter()
    if not ( string.find(ply:GetModel(), "/hl2rp/") ) then
        return
    end

    ply:SetSkin(net.ReadUInt(8) or 0)
    ply:SetBodygroup(3, net.ReadUInt(8) or 0)
    ply:SetBodygroup(6, net.ReadUInt(8) or 0)
end)
