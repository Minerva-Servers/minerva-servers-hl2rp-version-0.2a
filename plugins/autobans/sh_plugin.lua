local PLUGIN = PLUGIN

PLUGIN.name = "Automatic Bans"
PLUGIN.author = "Riggs"
PLUGIN.description = "Automatically bans players who are in the plugin ban list."
PLUGIN.readme = [[
    This plugin automatically bans players who are in the plugin ban list, if they are not already banned ingame.
    Configuration can be found in sv_plugin.lua
]]
PLUGIN.schema = "Any"

ix.util.Include("sv_plugin.lua")