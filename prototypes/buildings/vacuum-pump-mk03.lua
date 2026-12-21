local pipes = {
    south = {
        filename = "__pyfusionenergygraphics__/graphics/entity/vacuum-pump/bottom.png",
        priority = "extra-high",
        width = 110,
        height = 148,
    },
}

RECIPE{
    type = "recipe",
    name = "vacuum-pump-mk03",
    energy_required = 1,
    enabled = false,
    ingredients = {
        {type = "item", name = "vacuum-pump-mk02",     amount = 1},
        {type = "item", name = "electric-engine-unit", amount = 1},
        {type = "item", name = "molybdenum-plate",     amount = 10},
        {type = "item", name = "steel-plate",          amount = 10},
        {type = "item", name = "iron-gear-wheel",      amount = 30},
        {type = "item", name = "advanced-circuit",     amount = 10},
        {type = "item", name = "boron-carbide",        amount = 10},
    },
    results = {
        {type = "item", name = "vacuum-pump-mk03", amount = 1},
    },
}

if mods.pyrawores then
    RECIPE("vacuum-pump-mk03"):add_ingredient_unsafe{type = "item", name = "super-alloy", amount = 15}:add_ingredient_unsafe{type = "item", name = "sc-unit", amount = 4}
end

ITEM{
    type = "item",
    name = "vacuum-pump-mk03",
    icon = "__pyfusionenergygraphics__/graphics/icons/vacuum-pump-mk03.png",
    icon_size = 64,
    flags = {},
    subgroup = "py-fusion-buildings-mk03",
    order = "c",
    place_result = "vacuum-pump-mk03",
    stack_size = 10,
}

ENTITY{
    type = "assembling-machine",
    name = "vacuum-pump-mk03",
    icon = "__pyfusionenergygraphics__/graphics/icons/vacuum-pump-mk03.png",
    icon_size = 64,
    flags = {"placeable-neutral", "player-creation"},
    minable = {mining_time = 0.5, result = "vacuum-pump-mk03"},
    fast_replaceable_group = "vacuum-pump",
    max_health = 300,
    corpse = "big-remnants",
    dying_explosion = "big-explosion",
    collision_box = {{-1.2, -1.2}, {1.2, 1.2}},
    selection_box = {{-1.5, -1.5}, {1.5, 1.5}},
    use_mirroring = true,
    module_slots = 3,
    allowed_effects = {"speed", "productivity", "consumption", "pollution", "quality"},
    crafting_categories = {"vacuum"},
    crafting_speed = 3,
    energy_source = {
        type = "electric",
        usage_priority = "secondary-input",
        emissions_per_minute = {
            pollution = 0.06,
        },
    },
    energy_usage = "6MW",
    graphics_set = {
        animation = {
            layers = {
                {
                    filename = "__pyfusionenergygraphics__/graphics/entity/vacuum-pump/vacuum-pump.png",
                    width = 110,
                    height = 148,
                    frame_count = 20,
                    line_length = 5,
                    animation_speed = 1,
                    shift = {0.187, -0.656},
                },
                {
                    filename = "__pyfusionenergygraphics__/graphics/entity/vacuum-pump/vacuum-pump-mask.png",
                    width = 110,
                    height = 148,
                    frame_count = 20,
                    line_length = 5,
                    animation_speed = 1,
                    tint = {r = 0.223, g = 0.490, b = 0.858, a = 1.0},
                    shift = {0.187, -0.656},
                },
            },
        },
    },
    fluid_boxes_off_when_no_fluid_recipe = true,
    fluid_boxes = {
        {
            production_type = "input",
            pipe_picture = py.pipe_pictures("assembling-machine-2", nil, {0.18, -2.6}, nil, nil, pipes),
            pipe_covers = py.pipe_covers(false, true, false, false),
            volume = 2000,
            pipe_connections = {
                {flow_direction = "input-output", position = {-1.0, -0}, direction = defines.direction.west},
                {flow_direction = "input-output", position = {1.0, -0},  direction = defines.direction.east},
            },
        },
        {
            production_type = "output",
            pipe_picture = py.pipe_pictures("assembling-machine-2", nil, {0.18, -2.6}, nil, nil, pipes),
            pipe_covers = py.pipe_covers(false, true, false, false),
            volume = 2000,
            pipe_connections = {
                {flow_direction = "input-output", position = {0.0, 1.0},  direction = defines.direction.south},
                {flow_direction = "input-output", position = {0.0, -1.0}, direction = defines.direction.north},
            },
        },
    },
    impact_category = "metal-large",
    working_sound = {
        sound = {filename = "__pyfusionenergygraphics__/sounds/vacuum-pump.ogg", volume = 0.8},
        idle_sound = {filename = "__pyfusionenergygraphics__/sounds/vacuum-pump.ogg", volume = 0.3},
    },
    circuit_connector = circuit_connector_definitions["vacuum-pump"],
    circuit_wire_max_distance = _G.default_circuit_wire_max_distance,
}
