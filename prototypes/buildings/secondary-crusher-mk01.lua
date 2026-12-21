RECIPE{
    type = "recipe",
    name = "secondary-crusher-mk01",
    energy_required = 1,
    enabled = false,
    ingredients = {
        {type = "item", name = "steam-engine",       amount = 1},
        {type = "item", name = "small-lamp",         amount = 1},
        {type = "item", name = "electronic-circuit", amount = 25}, --updated-bob electronic-logic-board
        {type = "item", name = "nbfe-alloy",         amount = 30},
        {type = "item", name = "steel-plate",        amount = 40},
    },
    results = {
        {type = "item", name = "secondary-crusher-mk01", amount = 1},
    },
}

if mods.pyrawores then
    RECIPE("secondary-crusher-mk01"):replace_ingredient_unsafe("electric-engine-unit", "engine-unit"):remove_ingredient("nbfe-alloy"):add_ingredient_unsafe{type = "item", name = "duralumin", amount = 20}
end

ITEM{
    type = "item",
    name = "secondary-crusher-mk01",
    icon = "__pyfusionenergygraphics__/graphics/icons/secondary-crusher-mk01.png",
    icon_size = 64,
    flags = {},
    subgroup = "py-fusion-buildings-mk01",
    order = "b",
    place_result = "secondary-crusher-mk01",
    stack_size = 10,
}

ENTITY{
    type = "assembling-machine",
    name = "secondary-crusher-mk01",
    icon = "__pyfusionenergygraphics__/graphics/icons/secondary-crusher-mk01.png",
    icon_size = 64,
    flags = {"placeable-neutral", "player-creation"},
    minable = {mining_time = 0.5, result = "secondary-crusher-mk01"},
    fast_replaceable_group = "secondary-crusher",
    max_health = 700,
    corpse = "big-remnants",
    dying_explosion = "big-explosion",
    collision_box = {{-3.2, -3.2}, {3.2, 3.2}},
    selection_box = {{-3.5, -3.5}, {3.5, 3.5}},
    module_slots = 1,
    allowed_effects = {"speed", "productivity", "consumption", "pollution", "quality"},
    crafting_categories = {"secondary-crusher"},
    crafting_speed = 1,
    energy_source = {
        type = "electric",
        usage_priority = "secondary-input",
        emissions_per_minute = {
            pollution = 0.06,
        },
    },
    energy_usage = "450kW",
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
                    tint = {r = 1.0, g = 1.0, b = 0.0, a = 1.0},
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
                    tint = {r = 1.0, g = 1.0, b = 0.0, a = 1.0},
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
