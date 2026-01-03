local PANEL = {}

function PANEL:Init()
    self:SetSize(800, 600)
    self:SetTitle("Cassie Menu")
    self:Center()
    self:MakePopup()

    self.sheet = self:Add("DPropertySheet")
    self.sheet:Dock(FILL)

    local playerMenu = self:Add("ixCassiePlayerMenu")
    playerMenu.cassieMenu = self
    
    local adminRoomMenu = self:Add("ixCassieAdminRoomMenu")
    adminRoomMenu.cassieMenu = self
    
    self.sheet:AddSheet("Players", playerMenu)
    self.sheet:AddSheet("Admin Room", adminRoomMenu)

    ix.cassie.menuPanel = self
end

vgui.Register("ixCassieMenu", PANEL, "DFrame")