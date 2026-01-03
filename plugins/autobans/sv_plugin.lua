local PLUGIN = PLUGIN

PLUGIN.banMessage = "You have been hardbanned from this server."
PLUGIN.bans = {
    ["STEAM_0:0:0000000"] = true,
}

function PLUGIN:PlayerAuthed(ply, steamid)
    if ( self.bans[steamid] ) then
        ply:Kick(self.banMessage)

        for k, v in pairs(player.GetAll()) do
            if ( v:IsAdmin() ) then
                v:ChatNotify(ply:Nick() .. " tried to join, but was hardbanned.")
            end
        end
    end
end