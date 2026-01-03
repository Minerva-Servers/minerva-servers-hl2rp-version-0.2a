local PANEL = {}

function PANEL:Init()
    self:Dock(FILL)
    self:SetMultiSelect(false)
    self:AddColumn("Steam ID")
    self:AddColumn("Steam Name")
    self:AddColumn("Roleplay Name")
    self:AddColumn("Entity ID")

    for k, v in pairs(player.GetAll()) do
        local playerLine = self:AddLine(v:SteamID(), v:SteamName(), v:Nick(), tostring(v))
        playerLine.player = v
    end

    self.OnRowRightClick = function(this, lineID, line)
        local dmenu = DermaMenu()

        dmenu:AddOption(L("viewProfile"), function()
            line.player:ShowProfile()
        end)

        dmenu:AddOption(L("copySteamID"), function()
            SetClipboardText(line.player:IsBot() and line.player:EntIndex() or line.player:SteamID())
        end)

        hook.Run("PopulateScoreboardPlayerMenu", line.player, dmenu)
        dmenu:Open()
    end
end

vgui.Register("ixCassiePlayerMenu", PANEL, "DListView")