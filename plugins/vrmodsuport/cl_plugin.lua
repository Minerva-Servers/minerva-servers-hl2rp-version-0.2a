local PLUGIN = PLUGIN

vrmod.AddInGameMenuItem("Helix Menu", 1, 1, function()
    if ( IsValid(LocalPlayer()) and LocalPlayer():Alive() and LocalPlayer():GetCharacter() ) then
        if ( IsValid(ix.vrmenu) ) then
            ix.vrmenu:Remove()
            ix.vrmenu = nil
        else
            ix.vrmenu = vgui.Create("ixMenu")
        end
    end
end)

vrmod.AddInGameMenuItem("Helix Chat", 2, 2, function()
    if ( IsValid(LocalPlayer()) and LocalPlayer():Alive() and LocalPlayer():GetCharacter() ) then
        if ( IsValid(ix.vrchat) ) then
            ix.vrchat:Remove()
            ix.vrchat = nil
        else
            ix.vrchat = vgui.Create("ixChatbox")
            ix.vrchat:SetupTabs(util.JSONToTable(ix.option.Get("chatTabs", "")))
            ix.vrchat:SetupPosition(util.JSONToTable(ix.option.Get("chatPosition", "")))
        end
    end
end)

hook.Add("VRMod_Input", "ixVRModInput", function(ActionName, State)
    if ( vrmod.IsPlayerInVR(LocalPlayer()) ) and ( tostring(ActionName) == "boolean_secondaryfire" ) then
        gui.InternalMousePressed(MOUSE_RIGHT)
    end
end)