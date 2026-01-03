local PLUGIN = PLUGIN

function PLUGIN:CreateMenuButtons(tabs)
    local ply = LocalPlayer()

    if not ( IsValid(ply) and ply:Alive() ) then
        return
    end
    
    if ( ply:IsArrested() ) then
        return
    end

    tabs["Factions"] = {
        Create = function(info, container)
            local char = ply:GetCharacter()

            container.selectedFaction = nil

            local factionBecomeButton = container:Add("ixMenuButton")
            factionBecomeButton:Dock(BOTTOM)
            factionBecomeButton:SetText("Become Faction")
            factionBecomeButton:SetContentAlignment(5)
            factionBecomeButton:SizeToContents()
            factionBecomeButton.DoClick = function(self)
                net.Start("ixFactionMenuBecome")
                    net.WriteUInt(container.selectedFaction, 8)
                net.SendToServer()
            end
            factionBecomeButton.Think = function(self)
                if ( container.selectedFaction and ply:GetXP() >= container.selectedFactionXP ) then
                    factionBecomeButton:SetText("Become Faction")
                    factionBecomeButton:SetEnabled(true)
                else
                    factionBecomeButton:SetText("Select a Faction")
                    factionBecomeButton:SetEnabled(false)
                end
            end

            local leftPanel = container:Add("DScrollPanel")
            leftPanel:Dock(LEFT)
            leftPanel:SetWide(container:GetWide() / 1.5)

            for k, v in pairs(ix.faction.indices) do
                if ( v.bDontShow ) then
                    continue
                end

                if ( v.adminOnly and not ply:IsAdmin() ) then
                    continue
                end

                if ( v.superAdminOnly and not ply:IsSuperAdmin() ) then
                    continue
                end

                local model = tostring(table.Random(v.models)) or ply:GetModel()
                if ( string.find(model, "/hl2rp/") ) then
                    model = char:GetData("originalModel", table.Random(ix.faction.Get(v.index).models))
                end

                local factionButton = leftPanel:Add("ixMenuButton")
                factionButton:Dock(TOP)
                factionButton:SetText(tostring(v.name))
                factionButton:SetContentAlignment(8)
                factionButton:SetSize(container:GetWide() / 2, 200)
                if ( ply:GetXP() >= v.xp ) then
                    factionButton:SetTextColor(v.color)
                    factionButton:SetBackgroundColor(Color(0, 255, 0))
                else
                    factionButton:SetTextColor(v.color)
                    factionButton:SetBackgroundColor(Color(255, 0, 0))
                end
                factionButton.DoClick = function(self)
                    container.selectedFaction = k
                    container.selectedFactionXP = v.xp

                    if ( container.factionModel ) then
                        container.factionModel:SetModel(model)

                        if ( v.bodyGroups and IsValid(container.factionModel.Entity) ) then
                            for k, value in pairs(v.bodyGroups) do
                                local index = container.factionModel.Entity:FindBodygroupByName(k)

                                if ( index > -1 ) then
                                    container.factionModel.Entity:SetBodygroup(index, value)
                                end
                            end
                        end
                    end
                end

                factionButton.Think = function(this)
                    if ( v.donatorOnly and ply:IsDonator() ) then
                        this:SetEnabled(true)
                    elseif ( v.donatorOnly and not ply:IsDonator() ) then
                        this:SetEnabled(false)
                    end

                    if ( this.factionButtonText ) then
                        this.factionButtonText:SetFontInternal("ixSmallLightFont")
                    end
                end

                factionButton.factionButtonModel = factionButton:Add("ixSpawnIcon")
                factionButton.factionButtonModel:Dock(LEFT)
                factionButton.factionButtonModel:SetWide(factionButton:GetWide() / 4)
                factionButton.factionButtonModel:SetModel(model)

                if ( v.bodyGroups and IsValid(factionButton.factionButtonModel.Entity) ) then
                    for k, value in pairs(v.bodyGroups) do
                        local index = factionButton.factionButtonModel.Entity:FindBodygroupByName(k)

                        if ( index > -1 ) then
                            factionButton.factionButtonModel.Entity:SetBodygroup(index, value)
                        end
                    end
                end
                
                -- add a label to the button to show the xp cost of the faction
                local factionButtonLabel = factionButton:Add("DLabel")
                factionButtonLabel:Dock(RIGHT)
                factionButtonLabel:DockMargin(0, 0, 10, 0)
                factionButtonLabel:SetText(tostring(v.xp))
                if ( ply:GetXP() >= v.xp ) then
                    factionButtonLabel:SetTextColor(Color(0, 200, 0))
                else
                    factionButtonLabel:SetTextColor(Color(200, 0, 0))
                end
                factionButtonLabel:SetFont("ixMenuButtonFont")
                factionButtonLabel:SetContentAlignment(5)
                factionButtonLabel:SetWide(factionButton:GetWide() / 4)
                
                factionButton.factionButtonText = factionButton:Add("RichText")
                factionButton.factionButtonText:SetText(v.description)
                factionButton.factionButtonText:Dock(FILL)
                factionButton.factionButtonText:DockMargin(0, 35, 0, 0)
                factionButton.factionButtonText:SetVerticalScrollbarEnabled(false)
                factionButton.factionButtonText:SetMouseInputEnabled(false)
            end
            
            container.factionModel = container:Add("ixModelPanel")
            container.factionModel:Dock(FILL)
            container.factionModel:SetModel("")
            container.factionModel:SetFOV(ScreenScale(16))
        end,
    }
end