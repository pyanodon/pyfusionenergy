RECIPE{
    type = "recipe",
    name = "fusion-reactor-mk02",
    energy_required = 0.5,
    enabled = false,
    ingredients = {
        {type = "item", name = "fusion-reactor-mk01", amount = 1},
        {type = "item", name = "mixer-mk01",          amount = 1},
        {type = "item", name = "advanced-circuit",    amount = 50},
        {type = "item", name = "niobium-plate",       amount = 100},
        {type = "item", name = "super-alloy",         amount = 50},
    },
    results = {
        {type = "item", name = "fusion-reactor-mk02", amount = 1},
    },
}

if mods.pyrawores then
    RECIPE("fusion-reactor-mk02"):add_ingredient_unsafe{type = "item", name = "super-steel", amount = 100}:replace_ingredient_unsafe("mixer-mk01", "mixer-mk02")
end

if mods.pyhightech then
    RECIPE("fusion-reactor-mk02"):replace_ingredient_unsafe("advanced-circuit", "intelligent-unit")
end

ITEM{
    type = "item",
    name = "fusion-reactor-mk02",
    icon = "__pyfusionenergygraphics__/graphics/icons/fusion-reactor-mk02.png",
    icon_size = 64,
    flags = {},
    subgroup = "py-fusion-reactors",
    order = "a",
    place_result = "fusion-reactor-mk02",
    stack_size = 10,
}

ENTITY{
    type = "assembling-machine",
    name = "fusion-reactor-mk02",
    icon = "__pyfusionenergygraphics__/graphics/icons/fusion-reactor-mk02.png",
    icon_size = 64,
    flags = {"placeable-neutral", "player-creation"},
    minable = {mining_time = 0.5, result = "fusion-reactor-mk02"},
    fast_replaceable_group = "fusion-reactor",
    max_health = 300,
    corpse = "big-remnants",
    dying_explosion = "medium-explosion",
    collision_box = {{-4.8, -4.8}, {4.8, 4.8}},
    selection_box = {{-5.0, -5.0}, {5.0, 5.0}},
    use_mirroring = true,
    module_slots = 6,
    allowed_effects = {"speed", "productivity", "consumption", "pollution", "quality"},
    allowed_module_categories = {"productivity", "speed", "quality"},
    crafting_categories = {"fusion-02"},
    crafting_speed = 20,
    energy_source = {
        type = "electric",
        usage_priority = "secondary-input",
        emissions_per_minute = {
            pollution = 0.06,
        },
    },
    energy_usage = "40GW",
    graphics_set = {
        working_visualisations = {
            {
                north_position = {0.0, -0.58},
                west_position = {0.0, -0.58},
                south_position = {0.0, -0.58},
                east_position = {0.0, -0.58},
                animation = {
                    filename = "__pyfusionenergygraphics__/graphics/entity/fusion-reactor-mk02/on.png",
                    frame_count = 42,
                    line_length = 6,
                    width = 321,
                    height = 288,
                    animation_speed = 0.5,
                },
            },
        },
        animation = {
            layers = {
                {
                    filename = "__pyfusionenergygraphics__/graphics/entity/fusion-reactor-mk02/off.png",
                    priority = "high",
                    width = 321,
                    height = 361,
                    --apply_projection = false,
                    frame_count = 1,
                    shift = {0.0, -0.687},
                },
                {
                    filename = "__pyfusionenergygraphics__/graphics/entity/fusion-reactor-mk02/shadow.png",
                    priority = "low",
                    width = 339,
                    height = 361,
                    --apply_projection = false,
                    frame_count = 1,
                    shift = {0.2, -0.687},
                    draw_as_shadow = true,
                },
            },
        },
    },
    fluid_boxes_off_when_no_fluid_recipe = true,
    fluid_boxes = {
        {
            production_type = "input",
            pipe_picture = py.pipe_pictures("assembling-machine-2", nil, {-0.0, -0.97}, {0.5, -0.0}, {-0.5, 0.0}),
            pipe_covers = py.pipe_covers(false, true, true, true),
            volume = 100,
            pipe_connections = {{flow_direction = "input", position = {-0.5, -4.5}, direction = defines.direction.north}},
        },
        {
            production_type = "input",
            pipe_picture = py.pipe_pictures("assembling-machine-2", nil, {-0.0, -0.97}, {0.5, -0.0}, {-0.5, 0.0}),
            pipe_covers = py.pipe_covers(false, true, true, true),
            volume = 100,
            pipe_connections = {{flow_direction = "input", position = {-2.5, -4.5}, direction = defines.direction.north}},
        },
        {
            production_type = "input",
            pipe_picture = py.pipe_pictures("assembling-machine-2", nil, {-0.0, -0.97}, {0.5, -0.0}, {-0.5, 0.0}),
            pipe_covers = py.pipe_covers(false, true, true, true),
            volume = 100,
            pipe_connections = {{flow_direction = "input", position = {-4.5, -4.5}, direction = defines.direction.north}},
        },
        {
            production_type = "input",
            pipe_picture = py.pipe_pictures("assembling-machine-2", nil, {-0.0, -0.97}, {0.5, -0.0}, {-0.5, 0.0}),
            pipe_covers = py.pipe_covers(false, true, true, true),
            volume = 100,
            pipe_connections = {{flow_direction = "input", position = {1.5, -4.5}, direction = defines.direction.north}},
        },
        {
            production_type = "input",
            pipe_picture = py.pipe_pictures("assembling-machine-2", nil, {-0.0, -0.97}, {0.5, -0.0}, {-0.5, 0.0}),
            pipe_covers = py.pipe_covers(false, true, true, true),
            volume = 100,
            pipe_connections = {{flow_direction = "input", position = {3.5, -4.5}, direction = defines.direction.north}},
        },
        {
            production_type = "output",
            pipe_covers = py.pipe_covers(false, true, true, true),
            volume = 100,
            pipe_picture = py.pipe_pictures("assembling-machine-2", nil, {-0.0, -0.97}, {0.5, -0.0}, {-0.5, 0.0}),
            pipe_connections = {{flow_direction = "output", position = {0.5, 4.5}, direction = defines.direction.south}},
        },
        {
            production_type = "output",
            pipe_covers = py.pipe_covers(false, true, true, true),
            volume = 100,
            pipe_picture = py.pipe_pictures("assembling-machine-2", nil, {-0.0, -0.97}, {0.5, -0.0}, {-0.5, 0.0}),
            pipe_connections = {{flow_direction = "output", position = {4.5, 4.5}, direction = defines.direction.south}},
        },
        {
            production_type = "output",
            pipe_covers = py.pipe_covers(false, true, true, true),
            volume = 100,
            pipe_picture = py.pipe_pictures("assembling-machine-2", nil, {-0.0, -0.97}, {0.5, -0.0}, {-0.5, 0.0}),
            pipe_connections = {{flow_direction = "output", position = {2.5, 4.5}, direction = defines.direction.south}},
        },
        {
            production_type = "output",
            pipe_covers = py.pipe_covers(false, true, true, true),
            volume = 100,
            pipe_picture = py.pipe_pictures("assembling-machine-2", nil, {-0.0, -0.97}, {0.5, -0.0}, {-0.5, 0.0}),
            pipe_connections = {{flow_direction = "output", position = {-1.5, 4.5}, direction = defines.direction.south}},
        },
        {
            production_type = "output",
            pipe_covers = py.pipe_covers(false, true, true, true),
            volume = 100,
            pipe_picture = py.pipe_pictures("assembling-machine-2", nil, {-0.0, -0.97}, {0.5, -0.0}, {-0.5, 0.0}),
            pipe_connections = {{flow_direction = "output", position = {-3.5, 4.5}, direction = defines.direction.south}},
        },
    },
    impact_category = "metal-large",
    working_sound = {
        sound = {filename = "__pyfusionenergygraphics__/sounds/fusion-reactor-mk02.ogg", volume = 1.5},
        idle_sound = {filename = "__pyfusionenergygraphics__/sounds/fusion-reactor-mk02.ogg", volume = 0.3},
    },
    circuit_connector = circuit_connector_definitions["fusion-reactor-mk2"],
    circuit_wire_max_distance = _G.default_circuit_wire_max_distance,
}
