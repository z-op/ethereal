
-- storage tables

local old_biomes, old_decor = {}, {}

-- backup registered biomes

for key, def in pairs(core.registered_biomes) do
	old_biomes[key] = def
end

-- backup registered decorations

for key, def in pairs(core.registered_decorations) do
	old_decor[key] = def
end

-- clear current biome data

core.clear_registered_biomes()
core.clear_registered_decorations()
-- core.clear_registered_ores()

-- create list of default biomes to remove

local def_biomes = {
	["default:rainforest"] = 1,
	["default:rainforest_swamp"] = 1,
	["default:rainforest_ocean"] = 1,
	["default:rainforest_under"] = 1,
	["default:grassland"] = 1,
	["default:grassland_dunes"] = 1,
	["default:grassland_ocean"] = 1,
	["default:grassland_under"] = 1,
	["default:taiga"] = 1,
	["default:taiga_ocean"] = 1,
	["default:taiga_under"] = 1,
	["default:icesheet"] = 1,
	["default:icesheet_ocean"] = 1,
	["default:icesheet_under"] = 1,
	["default:snowy_grassland"] = 1,
	["default:snowy_grassland_ocean"] = 1,
	["default:snowy_grassland_under"] = 1,
	["default:desert"] = 1,
	["default:desert_ocean"] = 1,
	["default:desert_under"] = 1,
	["default:tundra"] = 1,
	["default:tundra_highland"] = 1,
	["default:tundra_beach"] = 1,
	["default:tundra_ocean"] = 1,
	["default:tundra_under"] = 1,
	["default:sandstone_desert"] = 1,
	["default:sandstone_desert_ocean"] = 1,
	["default:sandstone_desert_under"] = 1,
	["default:savanna"] = 1,
	["default:savanna_shore"] = 1,
	["default:savanna_ocean"] = 1,
	["default:savanna_under"] = 1,
	["default:cold_desert"] = 1,
	["default:cold_desert_ocean"] = 1,
	["default:cold_desert_under"] = 1,
	["default:coniferous_forest"] = 1,
	["default:coniferous_forest_dunes"] = 1,
	["default:coniferous_forest_ocean"] = 1,
	["default:coniferous_forest_under"] = 1,
	["default:deciduous_forest"] = 1,
	["default:deciduous_forest_shore"] = 1,
	["default:deciduous_forest_ocean"] = 1,
	["default:deciduous_forest_under"] = 1
}

-- only re-register biomes that aren't on the list

for key, def in pairs(old_biomes) do

	if not def_biomes[key] then core.register_biome(def) end
end

-- loop through decorations

for key, def in pairs(old_decor) do

	local can_add = true
	local new_biomes = {}

	if type(def.biomes) == "table" then

		-- loop through decoration biomes, only re-add one's not on above list
		for num, bio in pairs(def.biomes) do

			if not def_biomes[bio] then table.insert(new_biomes, bio) end
		end

		-- if no biomes are left on new list, do not re-add decoration
		if #new_biomes == 0 then can_add = false end

	elseif type(def.biomes) == "string" then

		if def_biomes[def.biomes] then
			can_add = false
		else
			new_biomes = {def.biomes} -- convert to table
		end

	elseif not def.biomes then new_biomes = nil end -- keep it nil for re-adding

	if can_add == true then

		def.biomes = new_biomes

		core.register_decoration(def)
	end
end
