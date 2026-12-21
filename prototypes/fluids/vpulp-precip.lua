RECIPE{
    type = "recipe",
    name = "vpulp-precip",
    categories = {"agitator"},
    enabled = false,
    energy_required = 10,
    ingredients = {
        {type = "fluid", name = "vpulp5",           amount = 100},
        {type = "fluid", name = "water",            amount = 200},
        {type = "item",  name = "sodium-bisulfate", amount = 1},
    },
    results = {
        {type = "fluid", name = "vpulp-precip",   amount = 100},
        {type = "item",  name = "vanadium-oxide", amount = 1,  independent_probability = 0.2},
    },
    main_product = "vpulp-precip",
    icon = "__pyfusionenergygraphics__/graphics/icons/agitation-vpulp-precip.png",
    icon_size = 32,
    subgroup = "py-fusion-fluids",
    order = "m",
}

if mods.pyhightech then
    RECIPE("vpulp-precip"):replace_ingredient_unsafe("water", {type = "fluid", name = "ammonia", amount = 200})
end

FLUID{
    type = "fluid",
    name = "vpulp-precip",
    icon = "__pyfusionenergygraphics__/graphics/icons/vpulp-precip.png",
    icon_size = 32,
    default_temperature = 10,
    base_color = {r = 0.870, g = 0, b = 1},
    flow_color = {r = 1, g = 1, b = 1},
    max_temperature = 100,
    gas_temperature = 15,
    subgroup = "py-fusion-fluids",
    order = "k",
}
