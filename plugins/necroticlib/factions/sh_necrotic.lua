FACTION.name = "Necrotic"
FACTION.description = "The Necrotic was once a Human, but still is a human. They are being possessed by a Headcrab mounted on their head, the person underneath the headcrab is very much alive. Although the headcrab is taking control of the human which makes them unable to resist the new Host. Necrotics are commonly found near packs of 3 or more, they are always found in the depths of the Sewers and sometimes in the outlands. There is multiple versions of these Necrotics. These Necrotics have no fear and simpaphy for it's enemies, which are basically anyone who is not their kind."
FACTION.color = Color(120, 20, 20)
FACTION.isDefault = true

FACTION.models = {
    "models/player/zombie_classic.mdl",
}

FACTION.bodyGroups = {
    ["headcrab1"] = 1,
}

FACTION.xp = 200

FACTION.rationItems = {}
FACTION.rationMoney = 0

FACTION.superAdminOnly = false

function FACTION:OnSpawn(ply)
    local spawns = ix.necrotic.config.spawns[game.GetMap()]
    if ( spawns ) then
        local randomSpawn = table.Random(spawns)
        ply:SetPos(randomSpawn.pos)
        ply:SetAngles(randomSpawn.ang)
    end

    timer.Simple(0, function()
        if not ( IsValid(ply) and ply:GetCharacter() ) then
            return
        end

        ply:GetCharacter():SetName("Zombie")

        ply:SetHealth(200)
        ply:SetMaxHealth(200)
        
        ply:StripWeapons()
        ply:Give("ix_zombie_claws")
        ply:SelectWeapon("ix_zombie_claws")
    end)
end

FACTION_NECROTIC = FACTION.index