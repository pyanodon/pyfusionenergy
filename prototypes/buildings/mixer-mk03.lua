RECIPE{
    type = "recipe",
    name = "mixer-mk03",
    energy_required = 1,
    enabled = false,
    ingredients = {
        {type = "item", name = "mixer-mk02",           amount = 1},
        {type = "item", name = "electric-engine-unit", amount = 10},
        {type = "item", name = "processing-unit",      amount = 10},
    },
    results = {
        {type = "item", name = "mixer-mk03", amount = 1},
    },
}

if mods.pyrawores then
    RECIPE("mixer-mk03"):add_ingredient_unsafe{type = "item", name = "super-alloy", amount = 15}:add_ingredient_unsafe{type = "item", name = "boron-carbide", amount = 20}
end

if mods.pyhightech then
    RECIPE("mixer-mk03"):add_ingredient_unsafe{type = "item", name = "phosphate-glass", amount = 40}:add_ingredient_unsafe{type = "item", name = "harmonic-absorber", amount = 20}:add_ingredient_unsafe{type = "item", name = "carbon-aerogel", amount = 20}
end

ITEM{
    type = "item",
    name = "mixer-mk03",
    icon = "__pyfusionenergygraphics__/graphics/icons/mixer-mk03.png",
    icon_size = 64,
    flags = {},
    subgroup = "py-fusion-buildings-mk03",
    order = "g",
    place_result = "mixer-mk03",
    stack_size = 10,
}

ENTITY{
    type = "assembling-machine",
    name = "mixer-mk03",
    icon = "__pyfusionenergygraphics__/graphics/icons/mixer-mk03.png",
    icon_size = 64,
    flags = {"placeable-neutral", "player-creation"},
    minable = {mining_time = 0.5, result = "mixer-mk03"},
    fast_replaceable_group = "mixer",
    max_health = 400,
    corpse = "big-remnants",
    dying_explosion = "medium-explosion",
    collision_box = {{-3.2, -3.2}, {3.2, 3.2}},
    selection_box = {{-3.5, -3.5}, {3.5, 3.5}},
    use_mirroring = true,
    module_slots = 3,
    allowed_effects = {"speed", "productivity", "consumption", "pollution", "quality"},
    crafting_categories = {"mixer"},
    crafting_speed = 3,
    energy_source = {
        type = "electric",
        usage_priority = "secondary-input",
        emissions_per_minute = {
            pollution = 0.06,
        },
    },
    energy_usage = "1450kW",
    graphics_set = {
        animation = {
            layers = {
                {
                    filename = "__pyfusionenergygraphics__/graphics/entity/mixer/mixer.png",
                    width = 246,
                    height = 233,
                    frame_count = 64,
                    line_length = 8,
                    animation_speed = 0.4,
                    shift = {0.312, -0.156},
                },
                {
                    filename = "__pyfusionenergygraphics__/graphics/entity/mixer/mixer-mask.png",
                    width = 246,
                    height = 233,
                    frame_count = 64,
                    line_length = 8,
                    animation_speed = 0.4,
                    shift = {0.312, -0.156},
                    tint = {r = 0.223, g = 0.490, b = 0.858, a = 1.0},
                },
            },
        },
    },
    fluid_boxes_off_when_no_fluid_recipe = true,
    fluid_boxes = {
        --North
        {
            production_type = "output",
            pipe_picture = py.pipe_pictures("assembling-machine-3", nil, {-0.0, -0.95}, nil, nil),
            pipe_covers = py.pipe_covers(true, true, true, true),
            volume = 100,
            pipe_connections = {{flow_direction = "output", position = {-2.0, -3.0}, direction = defines.direction.north}},
        },
        --North2
        {
            production_type = "output",
            pipe_picture = py.pipe_pictures("assembling-machine-3", nil, {-0.0, -0.95}, nil, nil),
            pipe_covers = py.pipe_covers(true, true, true, true),
            volume = 100,
            pipe_connections = {{flow_direction = "output", position = {2.0, -3.0}, direction = defines.direction.north}},
        },
        --North3
        {
            production_type = "output",
            pipe_picture = py.pipe_pictures("assembling-machine-3", nil, {-0.0, -0.95}, nil, nil),
            pipe_covers = py.pipe_covers(true, true, true, true),
            volume = 100,
            pipe_connections = {{flow_direction = "output", position = {0.0, -3.0}, direction = defines.direction.north}},
        },
        --South
        {
            production_type = "input",
            pipe_picture = py.pipe_pictures("assembling-machine-3", nil, {-0.00, -0.95}, nil, nil),
            pipe_covers = py.pipe_covers(true, true, true, true),
            volume = 100,
            pipe_connections = {{flow_direction = "input", position = {-2.0, 3.0}, direction = defines.direction.south}},
        },
        --South2
        {
            production_type = "input",
            pipe_picture = py.pipe_pictures("assembling-machine-3", nil, {-0.00, -0.95}, nil, nil),
            pipe_covers = py.pipe_covers(true, true, true, true),
            volume = 100,
            pipe_connections = {{flow_direction = "input", position = {0.0, 3.0}, direction = defines.direction.south}},
        },
        --South3
        {
            production_type = "input",
            pipe_picture = py.pipe_pictures("assembling-machine-3", nil, {-0.00, -0.95}, nil, nil),
            pipe_covers = py.pipe_covers(true, true, true, true),
            volume = 100,
            pipe_connections = {{flow_direction = "input", position = {2.0, 3.0}, direction = defines.direction.south}},
        },
    },
    impact_category = "metal-large",
    working_sound = {
        sound = {filename = "__pyfusionenergygraphics__/sounds/mixer.ogg"},
        idle_sound = {filename = "__pyfusionenergygraphics__/sounds/mixer.ogg", volume = 0.3},
    },
    circuit_connector = circuit_connector_definitions["mixer"],
    circuit_wire_max_distance = _G.default_circuit_wire_max_distance,
}
