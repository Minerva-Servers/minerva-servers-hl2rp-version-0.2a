local PLUGIN = PLUGIN

PLUGIN.name = "Minerva Servers Combine Hud"
PLUGIN.description = ""
PLUGIN.author = "Riggs"

ix.blacklistedWords = ix.blacklistedWords or {}
ix.blacklistedWords.config = {
    "fag",
    "nigg",
}

if ( CLIENT ) then
    return
end

ix.log.AddType("blacklistedWord", function(ply, word, text)
    return "Blacklisted word found from user '"..ply:SteamName().." / "..ply:Nick().."', with the word '"..tostring(word).."' with the message being '"..tostring(text).."'. Prevented from sending!"
end, FLAG_WARNING)

function PLUGIN:PrePlayerMessageSend(ply, chatType, text)
    for k, v in pairs(ix.blacklistedWords.config) do
        if ( string.find(string.upper(text), string.upper(v)) ) then
            ix.log.Add(ply, "blacklistedWord", v, text)
            
            return false
        end
    end
end