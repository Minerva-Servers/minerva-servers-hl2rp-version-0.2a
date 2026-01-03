local PLUGIN = PLUGIN

PLUGIN.name = "Minerva Servers Spawner Library"
PLUGIN.description = ""
PLUGIN.author = "Riggs"

ix.spawner = ix.spawner or {}
ix.spawner.active = {}
ix.spawner.config = {
    ["rp_minerva_city17_snow"] = {
        ["npc_zombie"] = {
            max = 6,
            delay = 60,
            spawns = {
                {
                    pos = Vector(2335.6171875, 2701.5229492188, -306.02481079102),
                    ang = Angle(0, -131.89595031738, 0),
                },
                {
                    pos = Vector(2301.5498046875, 1119.2648925781, -317.37701416016),
                    ang = Angle(0, 112.17190551758, 0),
                },
                {
                    pos = Vector(-1390.1793212891, 1236.7740478516, -127.96875),
                    ang = Angle(0, 138.71212768555, 0),
                },
            }
        },
    }
}

ix.util.Include("sv_plugin.lua")