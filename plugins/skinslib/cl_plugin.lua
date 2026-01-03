local PLUGIN = PLUGIN

function PLUGIN:CreateMenuButtons(tabs)
    local ply, char = LocalPlayer(), LocalPlayer():GetCharacter()

    if not ( IsValid(ply) and ply:Alive() ) then
        return
    end
    
    if ( ply:IsArrested() ) then
        return
    end
    
    if not ( string.find(ply:GetModel(), "/hl2rp/") ) then
        return
    end

    tabs["skins"] = {
        Create = function(info, container)
            local char = ply:GetCharacter()

            container.selectedSkin = 0

            local updateButton = container:Add("ixMenuButton")
            updateButton:Dock(BOTTOM)
            updateButton:SetText("Update")
            updateButton:SetContentAlignment(5)
            updateButton:SizeToContents()
            updateButton.DoClick = function(self)
                net.Start("ixUpdateSkin")
                    net.WriteUInt(container.selectedSkin or 0, 8)
                    net.WriteUInt(container.selectedHands or 0, 8)
                    net.WriteUInt(container.selectedGlasses or 0, 8)
                net.SendToServer()
            end

            local leftPanel = container:Add("Panel")
            leftPanel:Dock(LEFT)
            leftPanel:SetWide(container:GetWide() / 1.5)

            local scroller = leftPanel:Add("DScrollPanel")
            scroller:Dock(FILL)

            local model = char:GetData("originalModel", table.Random(ix.faction.Get(FACTION_CITIZEN).models))

            local label = scroller:Add("ixLabel")
            label:Dock(TOP)
            label:SetText("Skins")
            label:SetFont("ixBigFont")
            label:SizeToContents()
            label:SetContentAlignment(5)

            for i = 0, LocalPlayer():SkinCount() - 1 do
                local button = scroller:Add("ixMenuButton")
                button:Dock(TOP)
                button:SetText("Skin "..i)
                button:SetFont("ixMenuButtonHugeFont")
                button:SetContentAlignment(5)
                button:SetTall(100)
                button.DoClick = function(self)
                    container.selectedSkin = i

                    if ( container.model ) then
                        container.model:SetModel(model, container.selectedSkin or 0)

                        local ent = container.model.Entity
                        if ( ent ) then
                            ent:SetBodygroup(3, container.selectedHands or 0)
                            ent:SetBodygroup(6, container.selectedGlasses or 0)
                        end
                    end
                end

                button.buttonModel = button:Add("ixSpawnIcon")
                button.buttonModel:Dock(LEFT)
                button.buttonModel:SetWide(button:GetTall())
                button.buttonModel:SetModel(model, i)
            end

            local label = scroller:Add("ixLabel")
            label:Dock(TOP)
            label:SetText("Hand Bodygroups")
            label:SetFont("ixBigFont")
            label:SizeToContents()
            label:SetContentAlignment(5)

            for i = 0, LocalPlayer():GetBodygroupCount(3) - 1 do
                local button = scroller:Add("ixMenuButton")
                button:Dock(TOP)
                button:SetText("Hands "..i)
                button:SetFont("ixMenuButtonHugeFont")
                button:SetContentAlignment(5)
                button:SetTall(100)
                button.DoClick = function(self)
                    container.selectedHands = i

                    if ( container.model ) then
                        container.model:SetModel(model, container.selectedSkin or 0)

                        local ent = container.model.Entity
                        if ( ent ) then
                            ent:SetBodygroup(3, container.selectedHands or 0)
                            ent:SetBodygroup(6, container.selectedGlasses or 0)
                        end
                    end
                end

                button.buttonModel = button:Add("ixSpawnIcon")
                button.buttonModel:Dock(LEFT)
                button.buttonModel:SetWide(button:GetTall())
                button.buttonModel:SetModel(model)
                
                local ent = button.buttonModel.Entity
                if ( ent ) then
                    ent:SetBodygroup(3, i)
                end
            end

            local label = scroller:Add("ixLabel")
            label:Dock(TOP)
            label:SetText("Glasses Bodygroups")
            label:SetFont("ixBigFont")
            label:SizeToContents()
            label:SetContentAlignment(5)

            for i = 0, LocalPlayer():GetBodygroupCount(6) - 1 do
                local button = scroller:Add("ixMenuButton")
                button:Dock(TOP)
                button:SetText("Glasses "..i)
                button:SetFont("ixMenuButtonHugeFont")
                button:SetContentAlignment(5)
                button:SetTall(100)
                button.DoClick = function(self)
                    container.selectedGlasses = i

                    if ( container.model ) then
                        container.model:SetModel(model, container.selectedSkin or 0)

                        local ent = container.model.Entity
                        if ( ent ) then
                            ent:SetBodygroup(3, container.selectedHands or 0)
                            ent:SetBodygroup(6, container.selectedGlasses or 0)
                        end
                    end
                end

                button.buttonModel = button:Add("ixSpawnIcon")
                button.buttonModel:Dock(LEFT)
                button.buttonModel:SetWide(button:GetTall())
                button.buttonModel:SetModel(model)
                
                local ent = button.buttonModel.Entity
                if ( ent ) then
                    ent:SetBodygroup(6, i)
                end
            end
            
            container.model = container:Add("ixModelPanel")
            container.model:Dock(FILL)
            container.model:SetModel(LocalPlayer():GetModel(), LocalPlayer():GetSkin() or 0)
            container.model:SetFOV(ScreenScale(16))
        end,
    }
end