local pipe_bottom = {
    south = {
        filename = "__pyfusionenergygraphics__/graphics/entity/grease-table/bottom.png",
        priority = "high",
        width = 247,
        height = 286,
    },
}

RECIPE{
    type = "recipe",
    name = "grease-table-mk03",
    energy_required = 1,
    enabled = false,
    ingredients = {
        {type = "item", name = "grease-table-mk02",    amount = 1},
        {type = "item", name = "electric-engine-unit", amount = 5},
        {type = "item", name = "processing-unit",      amount = 10},
    },
    results = {
        {type = "item", name = "grease-table-mk03", amount = 1},
    },
}

if mods.pyrawores then
    RECIPE("grease-table-mk03"):add_ingredient_unsafe{type = "item", name = "super-alloy", amount = 25}
end

if mods.pyhightech then
    RECIPE("grease-table-mk03"):add_ingredient_unsafe{type = "item", name = "heavy-fermion", amount = 40}:add_ingredient_unsafe{type = "item", name = "re-magnet", amount = 30}:add_ingredient_unsafe{type = "item", name = "harmonic-absorber", amount = 10}
end

ITEM{
    type = "item",
    name = "grease-table-mk03",
    icon = "__pyfusionenergygraphics__/graphics/icons/grease-table-mk03.png",
    icon_size = 64,
    flags = {},
    subgroup = "py-fusion-buildings-mk03",
    order = "e",
    place_result = "grease-table-mk03",
    stack_size = 10,
}

ENTITY{
    type = "assembling-machine",
    name = "grease-table-mk03",
    icon = "__pyfusionenergygraphics__/graphics/icons/grease-table-mk03.png",
    icon_size = 64,
    flags = {"placeable-neutral", "player-creation"},
    minable = {mining_time = 0.5, result = "grease-table-mk03"},
    fast_replaceable_group = "grease-table",
    max_health = 700,
    corpse = "big-remnants",
    dying_explosion = "big-explosion",
    collision_box = {{-3.4, -3.4}, {3.4, 3.4}},
    selection_box = {{-3.5, -3.5}, {3.5, 3.5}},
    use_mirroring = true,
    module_slots = 3,
    allowed_effects = {"speed", "productivity", "consumption", "pollution", "quality"},
    crafting_categories = {"grease"},
    crafting_speed = 3,
    energy_source = {
        type = "electric",
        usage_priority = "secondary-input",
        emissions_per_minute = {
            pollution = 0.06,
        },
    },
    energy_usage = "1500kW",
    graphics_set = {
        animation = {
            layers = {
                {
                    filename = "__pyfusionenergygraphics__/graphics/entity/grease-table/left.png",
                    width = 96,
                    height = 286,
                    line_length = 21,
                    frame_count = 140,
                    animation_speed = 0.3,
                    shift = {-2.032, -1.0},
                },
                {
                    filename = "__pyfusionenergygraphics__/graphics/entity/grease-table/left-mask.png",
                    width = 96,
                    height = 286,
                    line_length = 21,
                    frame_count = 140,
                    animation_speed = 0.3,
                    shift = {-2.032, -1.0},
                    tint = {r = 0.223, g = 0.490, b = 0.858, a = 1.0},
                },
                {
                    filename = "__pyfusionenergygraphics__/graphics/entity/grease-table/mid.png",
                    width = 96,
                    height = 286,
                    line_length = 21,
                    frame_count = 140,
                    animation_speed = 0.3,
                    shift = {0.968, -1.0},
                },
                {
                    filename = "__pyfusionenergygraphics__/graphics/entity/grease-table/mid-mask.png",
                    width = 96,
                    height = 286,
                    line_length = 21,
                    frame_count = 140,
                    animation_speed = 0.3,
                    shift = {0.968, -1.0},
                    tint = {r = 0.223, g = 0.490, b = 0.858, a = 1.0},
                },
                {
                    filename = "__pyfusionenergygraphics__/graphics/entity/grease-table/right.png",
                    width = 55,
                    height = 286,
                    line_length = 21,
                    frame_count = 140,
                    animation_speed = 0.3,
                    shift = {3.329, -1.0},
                },
                {
                    filename = "__pyfusionenergygraphics__/graphics/entity/grease-table/right-mask.png",
                    width = 55,
                    height = 286,
                    line_length = 21,
                    frame_count = 140,
                    animation_speed = 0.3,
                    shift = {3.329, -1.0},
                    tint = {r = 0.223, g = 0.490, b = 0.858, a = 1.0},
                },
            },
        },
    },
    fluid_boxes = {
        {
            production_type = "input",
            pipe_picture = py.pipe_pictures("assembling-machine-2", nil, {-0.65, -4.95}, {0.5, 0.0}, {-0.5, 0.0}, pipe_bottom),
            pipe_covers = py.pipe_covers(false, true, true, true),
            volume = 100,
            pipe_connections = {{flow_direction = "input", position = {-2.0, -3.0}, direction = defines.direction.north}},
        },
        {
            production_type = "input",
            pipe_picture = py.pipe_pictures("assembling-machine-2", nil, {-0.65, -4.95}, {0.5, 0.0}, {-0.5, 0.0}, pipe_bottom),
            pipe_covers = py.pipe_covers(false, true, true, true),
            volume = 100,
            pipe_connections = {{flow_direction = "input", position = {0.0, -3.0}, direction = defines.direction.north}},
        },
        {
            production_type = "input",
            pipe_picture = py.pipe_pictures("assembling-machine-2", nil, {-0.65, -4.95}, {0.5, 0.0}, {-0.5, 0.0}, pipe_bottom),
            pipe_covers = py.pipe_covers(false, true, true, true),
            volume = 100,
            pipe_connections = {{flow_direction = "input", position = {2.0, -3.0}, direction = defines.direction.north}},
        },
        {
            production_type = "output",
            pipe_covers = py.pipe_covers(false, true, true, true),
            volume = 100,
            pipe_picture = py.pipe_pictures("assembling-machine-2", nil, {-0.65, -4.95}, {0.5, 0.0}, {-0.5, 0.0}, pipe_bottom),
            pipe_connections = {{flow_direction = "output", position = {0.0, 3.0}, direction = defines.direction.south}},
        },

        --off_when_no_fluid_recipe = true
    },
    impact_category = "metal-large",
    working_sound = {
        sound = {filename = "__pyfusionenergygraphics__/sounds/grease-table.ogg", volume = 1.0},
        idle_sound = {filename = "__pyfusionenergygraphics__/sounds/grease-table.ogg", volume = 0.3},
    },
    circuit_connector = circuit_connector_definitions["grease-table"],
    circuit_wire_max_distance = _G.default_circuit_wire_max_distance,
}
