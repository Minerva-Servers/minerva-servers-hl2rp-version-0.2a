ITEM.name = "Corpse Bag"
ITEM.description = "A bag which can be used to dispose bodies."
ITEM.model = "models/bodybags/bodybag_01.mdl"
ITEM.category = "Miscellaneous"
ITEM.width = 2
ITEM.height = 1

ITEM.iconCam = {
    pos = Vector(0, 0, 200),
    ang = Angle(90, 0, 0),
    fov = 29.79
}

ITEM.functions.Use = {
    name = "Dispose",
    icon = "icon16/box.png",
    OnRun = function(item)
        local ply = item.player
        local char = ply:GetCharacter()

        local trace = ply:GetEyeTrace()
        if ( IsValid(trace.Entity) and trace.Entity:GetClass() == "prop_ragdoll" and trace.HitPos:Distance(ply:GetShootPos()) <= 96 ) then
            local hitEnt = trace.Entity
            hitEnt:EmitSound("minerva/global/ammopack.mp3", 70)
            ply:SetAction("Disposing Body...", 3)
            ply:DoStaredAction(hitEnt, function()
                hitEnt:EmitSound("minerva/global/clothingequip.mp3", 70)
                hitEnt:StopSound("minerva/global/ammopack.mp3")
                hitEnt:Remove()
                item:Remove()
                char:GetInventory():Add("filledcorpsebag")
            end, 3, function()
                hitEnt:StopSound("minerva/global/ammopack.mp3")
                ply:SetAction()
            end)
        else
            ply:Notify("You are not aiming close enough to a body!")
        end

        return false
    end,
}