data.raw["technology"]["automation"].ignore_tech_cost_multiplier = false

local default_lab = data.raw["lab"]["lab"]
default_lab.researching_speed = 5
default_lab.science_pack_drain_rate_percent = 20

local worse_lab = table.deepcopy(data.raw["lab"]["lab"])
worse_lab.name = "worse-lab"
worse_lab.minable.result = "worse-lab"

worse_lab.researching_speed = 1
worse_lab.science_pack_drain_rate_percent = 100

worse_lab.on_animation.layers[1].filename = "__worse-lab__/graphics/entity/worse_lab/worse_lab.png"
worse_lab.off_animation.layers[1].filename = "__worse-lab__/graphics/entity/worse_lab/worse_lab.png"

data:extend({worse_lab})

local worse_lab_item = table.deepcopy(data.raw["item"]["lab"])
worse_lab_item.name = "worse-lab"
worse_lab_item.place_result = "worse-lab"
data:extend({worse_lab_item})

worse_lab_item.icon = "__worse-lab__/graphics/icons/worse_lab.png"

local worse_lab_recipe = {
    type = "recipe",
    name = "worse-lab",
    energy_required = 2,
    enabled = false,
    ingredients = {
      {type = "item", name = "electronic-circuit", amount = 10},
      {type = "item", name = "iron-gear-wheel", amount = 10},
      {type = "item", name = "transport-belt", amount = 4}
    },
    results = {{type = "item", name = "worse-lab", amount = 1}}
}

-- Swap recipes
local swap_to_worse = {
    type = "recipe",
    name = "swap-to-worse-lab",
    enabled = true,
    ingredients = {{type = "item", name = "lab", amount = 1}},
    results = {{type = "item", name = "worse-lab", amount = 1}}
}

local swap_to_normal = {
    type = "recipe",
    name = "swap-to-lab",
    enabled = true,
    ingredients = {{type = "item", name = "worse-lab", amount = 1}},
    results = {{type = "item", name = "lab", amount = 1}}
}

data:extend({worse_lab_recipe, swap_to_worse, swap_to_normal})

table.insert(data.raw["technology"]["electronics"].effects, {
  type = "unlock-recipe",
  recipe = "worse-lab"
})
