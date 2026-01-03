local PLUGIN = PLUGIN

PLUGIN.name = "VR Mod support"
PLUGIN.description = ""
PLUGIN.author = "Riggs"

if not ( vrmod ) then
    return
end

ix.util.Include("cl_plugin.lua")