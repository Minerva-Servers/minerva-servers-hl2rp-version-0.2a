local PANEL = {}

function PANEL:Init()
    self:Dock(FILL)

    if ( game.GetMap() == "rp_minerva_city17_snow" ) then
        local button = self:Add("ixMenuButton")
        button:SetText("Sit Room 1")
        button:SetTall(40)
        button:Dock(TOP)
        button.DoClick = function(this)
            net.Start("ixCassieTeleportToSitRoom")
                net.WriteVector(Vector(256.65194702148, 7617.9301757813, -675.96875))
            net.SendToServer()
        end

        local button = self:Add("ixMenuButton")
        button:SetText("Sit Room 2")
        button:SetTall(40)
        button:Dock(TOP)
        button.DoClick = function(this)
            net.Start("ixCassieTeleportToSitRoom")
                net.WriteVector(Vector(253.53684997559, 7104.4750976563, -675.96875))
            net.SendToServer()
        end
    end
end

vgui.Register("ixCassieAdminRoomMenu", PANEL, "DScrollPanel")