local PLUGIN = PLUGIN

util.AddNetworkString("ixCombineTerminalOpen")
util.AddNetworkString("ixCombineTerminalSync")
util.AddNetworkString("ixCombineTerminalMarkBOL")
util.AddNetworkString("ixCombineTerminalMarkDefunct")
util.AddNetworkString("ixCombineTerminalMarkInformant")
util.AddNetworkString("ixCombineTerminalUnmarkInformant")

net.Receive("ixCombineTerminalMarkBOL", function(len, ply)
    if not ( ply:IsCombine() and ply:IsCombineCommand() ) then
        return
    end

    local target = net.ReadEntity()
    local reason = net.ReadString()

    target:GetCharacter():SetBol(true)
    target:GetCharacter():SetBolReason(reason)

    ply:Notify("Successfully marked "..target:Nick().." as a BOL.")
end)

net.Receive("ixCombineTerminalMarkDefunct", function(len, ply)
    if not ( ply:IsCombine() and ply:IsCombineCommand() ) then
        return
    end

    local target = net.ReadEntity()

    target:GetCharacter():SetDefunct(true)

    ply:Notify("Successfully marked "..target:Nick().." as Defunct.")
end)

net.Receive("ixCombineTerminalMarkInformant", function(len, ply)
    if not ( ply:IsCombine() and ply:IsCombineCommand() ) then
        return
    end

    local target = net.ReadEntity()

    target:GetCharacter():SetInformant(true)

    ply:Notify("Successfully marked "..target:Nick().." as an Informant.")
end)

net.Receive("ixCombineTerminalUnmarkInformant", function(len, ply)
    if not ( ply:IsCombine() and ply:IsCombineCommand() ) then
        return
    end

    local target = net.ReadEntity()

    target:GetCharacter():SetInformant(false)

    ply:Notify("Successfully unmarked "..target:Nick().." from Informant.")
end)

function PLUGIN:PlayerSpawn(ply)
end

function PLUGIN:DoPlayerDeath(ply, attacker)
    if not ( ply:IsCombine() ) then
        ply:GetCharacter():SetBol(false)
        ply:GetCharacter():SetBolReason(nil)
        ply:GetCharacter():SetDefunct(false)
        ply:GetCharacter():SetInformant(false)
        
        return
    end
end