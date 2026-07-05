dofile_once( "data/scripts/lib/utilities.lua" )

-- init.lua
-- This script initializes the NoitaMaterialTemplate mod

local MOD_ID = "NoitaMaterialTemplate"
local MATERIALS_FILE = "mods/" .. MOD_ID .. "/files/materials/custom_materials.xml"

-- 1. Register the custom materials (must happen during mod init).
ModMaterialsFileAdd( MATERIALS_FILE )

-- 2. Register the material's display name, otherwise flasks show "empty flask".
local content = ModTextFileGetContent( "data/translations/common.csv" )
content = content .. [[
mat_mattemplate_liquid,Rainbow Water,,,,,,,,,,,,,
]]
content = content:gsub( "\r", "" )
content = content:gsub( "\n+", "\n" )
ModTextFileSetContent( "data/translations/common.csv", content )

-- The color variants defined in custom_materials.xml. The flask cycles through
-- them once per second: each color applies a different effect on contact.
local COLOR_VARIANTS = {
	"mattemplate_liquid_c1", -- red    -> fire
	"mattemplate_liquid_c2", -- orange -> berserk
	"mattemplate_liquid_c3", -- yellow -> radioactive
	"mattemplate_liquid_c4", -- green  -> healing
	"mattemplate_liquid_c5", -- blue   -> wet
	"mattemplate_liquid_c6", -- purple -> teleportation
}
local CYCLE_INTERVAL_FRAMES = 60 -- Noita runs at 60 fps, so 60 frames ~= 1 second
local FILL_AMOUNT = 1000 -- same amount as a water potion (see data/scripts/items/potion_water.lua)

local flask_entity = nil
local color_index = 1
local needs_fill = false

-- Fill (or refill) the flask with a single color variant. Removing everything
-- first lets us swap the color; re-adding FILL_AMOUNT keeps it a normal potion.
local function set_flask_color( entity, material_name )
	RemoveMaterialInventoryMaterial( entity, "" )
	AddMaterialInventoryMaterial( entity, material_name, FILL_AMOUNT )
end

-- True once the flask has been picked up (it then has a parent: the inventory).
-- On the ground it is its own root entity.
local function is_picked_up( entity )
	return EntityGetRootEntity( entity ) ~= entity
end

function OnPlayerSpawned( player_entity ) -- this runs when player entity has been created
	local x, y = EntityGetTransform( player_entity )

	-- Spawn an empty glass flask in front of the player. We fill it one frame
	-- later (see OnWorldPostUpdate): filling right after EntityLoad, before the
	-- entity is fully committed to the world, does not reliably take.
	flask_entity = EntityLoad( "data/entities/items/pickup/potion_empty.xml", x + 12, y )
	color_index = 1
	needs_fill = true
end

function OnWorldPostUpdate() -- this runs every frame after the world updates
	if flask_entity == nil then return end

	-- Stop everything if the flask was destroyed (thrown, broken, ...).
	if not EntityGetIsAlive( flask_entity ) then
		flask_entity = nil
		return
	end

	-- Deferred initial fill, now that the entity is fully created.
	if needs_fill then
		needs_fill = false
		set_flask_color( flask_entity, COLOR_VARIANTS[color_index] )
		return
	end

	-- Once picked up, stop cycling: the flask becomes a normal, finite potion of
	-- whatever color it currently holds (no more infinite refilling).
	if is_picked_up( flask_entity ) then return end

	if GameGetFrameNum() % CYCLE_INTERVAL_FRAMES ~= 0 then return end

	color_index = color_index % #COLOR_VARIANTS + 1
	set_flask_color( flask_entity, COLOR_VARIANTS[color_index] )
end
