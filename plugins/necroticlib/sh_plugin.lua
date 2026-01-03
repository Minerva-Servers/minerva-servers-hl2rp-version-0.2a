local PLUGIN = PLUGIN

PLUGIN.name = "Minerva Servers Necrotic Library"
PLUGIN.description = ""
PLUGIN.author = "Riggs"

ix.necrotic = ix.necrotic or {}

ix.necrotic.config = {
    spawns = {
        ["rp_minerva_city17_snow"] = {
            {
                pos = Vector(2354.9733886719, 2438.8015136719, -207.96875),
                ang = Angle(0, 137.62385559082, 0),
            },
            {
                pos = Vector(3813.2719726563, 2590.7468261719, -313.26736450195),
                ang = Angle(0, -180, 0),
            },
            {
                pos = Vector(3488.0654296875, 4409.7866210938, -409.42297363281),
                ang = Angle(0, -89.672309875488, 0),
            },
        }
    }
}

ix.anim.playerZombie = {
	normal = {
		[ACT_MP_STAND_IDLE] = {ACT_HL2MP_IDLE_ZOMBIE, ACT_HL2MP_IDLE_ZOMBIE},
		[ACT_MP_CROUCH_IDLE] = {ACT_HL2MP_IDLE_CROUCH_ZOMBIE, ACT_HL2MP_IDLE_CROUCH_ZOMBIE},
		[ACT_MP_WALK] = {ACT_HL2MP_WALK_ZOMBIE_01, ACT_HL2MP_WALK_ZOMBIE_01},
		[ACT_MP_CROUCHWALK] = {ACT_HL2MP_WALK_CROUCH_ZOMBIE_01, ACT_HL2MP_WALK_CROUCH_ZOMBIE_01},
		[ACT_MP_RUN] = {ACT_HL2MP_RUN_ZOMBIE, ACT_HL2MP_RUN_ZOMBIE},
		[ACT_LAND] = {ACT_RESET, ACT_RESET},
		attack = ACT_GMOD_GESTURE_RANGE_ZOMBIE,
	},
}

ix.anim.SetModelClass("models/player/zombie_classic.mdl", "playerZombie")
ix.anim.SetModelClass("models/player/zombie_soldier.mdl", "playerZombie")

ALWAYS_RAISED["ix_zombie_claws"] = true

local PLAYER = FindMetaTable("Player")

function PLAYER:IsNecrotic()
    return self:Team() == FACTION_NECROTIC
end

ix.util.Include("cl_plugin.lua")
ix.util.Include("sv_plugin.lua")

if ( CLIENT ) then
    function PLUGIN:RenderScreenspaceEffects()
        local colorModify = {}

        if ( LocalPlayer():IsNecrotic() ) then
            colorModify["$pp_colour_addr"] = 0.02
            colorModify["$pp_colour_mulr"] = 0.5
            colorModify["$pp_colour_mulg"] = 0.1
            colorModify["$pp_colour_mulb"] = 0.1
            colorModify["$pp_colour_colour"] = 0.3
            colorModify["$pp_colour_brightness"] = -0.05
            colorModify["$pp_colour_contrast"] = 1.2
        else
            colorModify["$pp_colour_addr"] = 0
            colorModify["$pp_colour_mulr"] = 0
            colorModify["$pp_colour_mulg"] = 0
            colorModify["$pp_colour_mulb"] = 0
            colorModify["$pp_colour_colour"] = 1
            colorModify["$pp_colour_brightness"] = 0
            colorModify["$pp_colour_contrast"] = 1
        end
        
        DrawColorModify(colorModify)
    end
end