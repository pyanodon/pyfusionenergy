local pipe_left = {
    north = {
        filename = "__pyfusionenergygraphics__/graphics/entity/centrifugal-pan/top-left.png",
        priority = "low",
        width = 320,
        height = 336,
    },
    south = {
        filename = "__pyfusionenergygraphics__/graphics/entity/centrifugal-pan/bottom-right.png",
        priority = "high",
        width = 320,
        height = 336,
    },
    east = {
        filename = "__pyfusionenergygraphics__/graphics/entity/centrifugal-pan/right-top.png",
        priority = "high",
        width = 320,
        height = 336,
    },
    west = {
        filename = "__pyfusionenergygraphics__/graphics/entity/centrifugal-pan/left-bottom.png",
        priority = "high",
        width = 320,
        height = 336,
    },
}

local pipe_right = {
    -- north = {
    --     filename = "__pyfusionenergygraphics__/graphics/entity/centrifugal-pan/top-right.png",
    --     priority = "low",
    --     width = 320,
    --     height = 336
    -- },
    south = {
        filename = "__pyfusionenergygraphics__/graphics/entity/centrifugal-pan/bottom-left.png",
        priority = "high",
        width = 320,
        height = 336,
    },
    east = {
        filename = "__pyfusionenergygraphics__/graphics/entity/centrifugal-pan/right-bottom.png",
        priority = "high",
        width = 320,
        height = 336,
    },
    west = {
        filename = "__pyfusionenergygraphics__/graphics/entity/centrifugal-pan/left-top.png",
        priority = "high",
        width = 320,
        height = 336,
    },
}

RECIPE{
    type = "recipe",
    name = "centrifugal-pan-mk04",
    energy_required = 1,
    enabled = false,
    ingredients = {
        {type = "item", name = "centrifugal-pan-mk03", amount = 1},
        --{type = "item", name = 'super-steel', amount = 30},
        --{type = "item", name = 'low-density-structure', amount = 15},
        --{type = "item", name = 'nbfe-alloy', amount = 20}
    },
    results = {
        {type = "item", name = "centrifugal-pan-mk04", amount = 1},
    },
}

if mods.pyrawores then
    RECIPE("centrifugal-pan-mk04"):add_ingredient_unsafe{type = "item", name = "nbti-alloy", amount = 10}:add_ingredient_unsafe{type = "item", name = "wall-shield", amount = 4}:add_ingredient_unsafe{type = "item", name = "control-unit", amount = 3}
end

if mods.pyhightech then
    RECIPE("centrifugal-pan-mk04"):replace_ingredient_unsafe("control-unit", "intelligent-unit"):add_ingredient_unsafe{type = "item", name = "superconductor-servomechanims", amount = 5}:add_ingredient_unsafe{type = "item", name = "quantum-dots", amount = 5}
end

ITEM{
    type = "item",
    name = "centrifugal-pan-mk04",
    icon = "__pyfusionenergygraphics__/graphics/icons/centrifugal-pan-mk04.png",
    icon_size = 64,
    flags = {},
    subgroup = "py-fusion-buildings-mk04",
    order = "d",
    place_result = "centrifugal-pan-mk04",
    stack_size = 10,
}

ENTITY{
    type = "assembling-machine",
    name = "centrifugal-pan-mk04",
    icon = "__pyfusionenergygraphics__/graphics/icons/centrifugal-pan-mk04.png",
    icon_size = 64,
    flags = {"placeable-neutral", "player-creation"},
    minable = {mining_time = 0.5, result = "centrifugal-pan-mk04"},
    fast_replaceable_group = "centrifugal-pan",
    max_health = 300,
    corpse = "big-remnants",
    dying_explosion = "medium-explosion",
    collision_box = {{-4.8, -4.8}, {4.8, 4.8}},
    selection_box = {{-5.0, -5.0}, {5.0, 5.0}},
    use_mirroring = true,
    module_slots = 4,
    allowed_effects = {"speed", "productivity", "consumption", "pollution", "quality"},
    crafting_categories = {"pan"},
    crafting_speed = 4,
    energy_source = {
        type = "electric",
        usage_priority = "secondary-input",
        emissions_per_minute = {
            pollution = 0.06,
        },
    },
    energy_usage = "2500kW",
    graphics_set = {
        working_visualisations = {
            {
                north_position = {0.02, -0.22},
                west_position = {0.02, -0.22},
                south_position = {0.02, -0.22},
                east_position = {0.02, -0.22},
                animation = {
                    filename = "__pyfusionenergygraphics__/graphics/entity/centrifugal-pan/on.png",
                    frame_count = 100,
                    line_length = 10,
                    width = 192,
                    height = 192,
                    animation_speed = 0.4,
                },
            },
        },
        animation = {
            layers = {
                {
                    filename = "__pyfusionenergygraphics__/graphics/entity/centrifugal-pan/off.png",
                    width = 320,
                    height = 328,
                    frame_count = 1,
                    shift = {0.02, -0.10},
                },
                {
                    filename = "__pyfusionenergygraphics__/graphics/entity/centrifugal-pan/off-mask.png",
                    width = 320,
                    height = 328,
                    frame_count = 1,
                    shift = {0.02, -0.10},
                    tint = {r = 1.0, g = 0.0, b = 1.0, a = 1.0},
                },
            },
        },
    },
    fluid_boxes_off_when_no_fluid_recipe = true,
    fluid_boxes = {
        {
            production_type = "input",
            pipe_picture = py.pipe_pictures("assembling-machine-2", {2.5, 5.25}, {-1.5, -5.7}, {5.5, -2.5}, {-5.5, 2.4}, pipe_left),
            pipe_covers = py.pipe_covers(false, true, true, true),
            volume = 100,
            pipe_connections = {{flow_direction = "input", position = {-2.5, -4.5}, direction = defines.direction.north}},
        },
        {
            production_type = "output",
            pipe_covers = py.pipe_covers(false, true, true, true),
            volume = 100,
            pipe_picture = py.pipe_pictures("assembling-machine-2", {2.5, 5.25}, {-1.5, -5.7}, {5.5, -2.5}, {-5.5, 2.4}, pipe_left),
            pipe_connections = {{flow_direction = "output", position = {2.5, 4.5}, direction = defines.direction.south}},
        },
        {
            production_type = "input",
            pipe_picture = py.pipe_pictures("assembling-machine-2", {-1.5, 5.25}, {2.5, -5.7}, {5.5, 2.5}, {-5.5, -2.5}, pipe_right),
            pipe_covers = py.pipe_covers(false, true, true, true),
            volume = 100,
            pipe_connections = {{flow_direction = "input", position = {2.5, -4.5}, direction = defines.direction.north}},
        },
        {
            production_type = "output",
            pipe_covers = py.pipe_covers(false, true, true, true),
            volume = 100,
            pipe_picture = py.pipe_pictures("assembling-machine-2", {-1.5, 5.25}, {2.5, -5.7}, {5.5, 2.5}, {-5.5, -2.5}, pipe_right),
            pipe_connections = {{flow_direction = "output", position = {-2.5, 4.5}, direction = defines.direction.south}},
        },
    },
    impact_category = "metal-large",
    working_sound = {
        sound = {filename = "__pyfusionenergygraphics__/sounds/centrifugal-pan.ogg"},
        idle_sound = {filename = "__pyfusionenergygraphics__/sounds/centrifugal-pan.ogg", volume = 0.3},
    },
    circuit_connector = circuit_connector_definitions["centrifugal-pan"],
    circuit_wire_max_distance = _G.default_circuit_wire_max_distance,
}
