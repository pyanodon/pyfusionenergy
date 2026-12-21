RECIPE{
    type = "recipe",
    name = "secondary-crusher-mk03",
    energy_required = 1,
    enabled = false,
    ingredients = {
        {type = "item", name = "secondary-crusher-mk02", amount = 1},
        {type = "item", name = "electric-engine-unit",   amount = 4},
        {type = "item", name = "processing-unit",        amount = 10},
    },
    results = {
        {type = "item", name = "secondary-crusher-mk03", amount = 1},
    },
}

if mods.pyrawores then
    RECIPE("secondary-crusher-mk03"):add_ingredient_unsafe{type = "item", name = "super-alloy", amount = 5}:add_ingredient_unsafe{type = "item", name = "nbti-alloy", amount = 20}
end

if mods.pyhightech then
    RECIPE("secondary-crusher-mk03"):add_ingredient_unsafe{type = "item", name = "diamagnetic-material", amount = 20}:add_ingredient_unsafe{type = "item", name = "harmonic-absorber", amount = 15}
end

ITEM{
    type = "item",
    name = "secondary-crusher-mk03",
    icon = "__pyfusionenergygraphics__/graphics/icons/secondary-crusher-mk03.png",
    icon_size = 64,
    flags = {},
    subgroup = "py-fusion-buildings-mk03",
    order = "b",
    place_result = "secondary-crusher-mk03",
    stack_size = 10,
}

ENTITY{
    type = "assembling-machine",
    name = "secondary-crusher-mk03",
    icon = "__pyfusionenergygraphics__/graphics/icons/secondary-crusher-mk03.png",
    icon_size = 64,
    flags = {"placeable-neutral", "player-creation"},
    minable = {mining_time = 0.5, result = "secondary-crusher-mk03"},
    fast_replaceable_group = "secondary-crusher",
    max_health = 700,
    corpse = "big-remnants",
    dying_explosion = "big-explosion",
    collision_box = {{-3.2, -3.2}, {3.2, 3.2}},
    selection_box = {{-3.5, -3.5}, {3.5, 3.5}},
    module_slots = 3,
    allowed_effects = {"speed", "productivity", "consumption", "pollution", "quality"},
    crafting_categories = {"secondary-crusher"},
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
                    filename = "__pyfusionenergygraphics__/graphics/entity/secondary-crusher/left.png",
                    width = 128,
                    height = 238,
                    line_length = 16,
                    frame_count = 90,
                    animation_speed = 1,
                    shift = {-1.657, -0.281},
                },
                {
                    filename = "__pyfusionenergygraphics__/graphics/entity/secondary-crusher/left-mask.png",
                    width = 128,
                    height = 238,
                    line_length = 16,
                    frame_count = 90,
                    animation_speed = 1,
                    shift = {-1.657, -0.281},
                    tint = {r = 0.223, g = 0.490, b = 0.858, a = 1.0},
                },
                {
                    filename = "__pyfusionenergygraphics__/graphics/entity/secondary-crusher/right.png",
                    width = 108,
                    height = 238,
                    line_length = 16,
                    frame_count = 90,
                    animation_speed = 1,
                    shift = {2.03, -0.281},
                },
                {
                    filename = "__pyfusionenergygraphics__/graphics/entity/secondary-crusher/right-mask.png",
                    width = 108,
                    height = 238,
                    line_length = 16,
                    frame_count = 90,
                    animation_speed = 1,
                    shift = {2.03, -0.281},
                    tint = {r = 0.223, g = 0.490, b = 0.858, a = 1.0},
                },
            },
        },
    },
    impact_category = "metal-large",
    working_sound = {
        sound = {filename = "__pyfusionenergygraphics__/sounds/secondary-crusher.ogg", volume = 1.1},
    },
    circuit_connector = circuit_connector_definitions["secondary-crusher"],
    circuit_wire_max_distance = _G.default_circuit_wire_max_distance,
}
