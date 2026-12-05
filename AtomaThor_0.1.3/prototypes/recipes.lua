local atomathorRecipe = {
    type = "recipe",
    name = "atomathor",
    category = "advanced-crafting",
    icon = "__AtomaThor__/graphics/icons/atomathor.png",
    ingredients =
    {
      {type="item", name="electronic-circuit", amount=67},
      {type="item", name="iron-plate", amount=67}
    },
    results = {{type="item", name="atomathor", amount=1}},
    enabled = false,
    energy_required = 30
  }

local advancedCircuitRecipe = {
    type = "recipe",
    name = "sputtering-advanced-circuit",
    icon = "__AtomaThor__/graphics/icons/sputtering-advanced-circuit.png",
    category = "sputtering",
    subgroup = "intermediate-recipe",
    enabled = false,
    energy_required = 10,
    ingredients =
    {
      {type = "item", name = "electronic-circuit", amount = 10},
      {type = "item", name = "copper-cable", amount = 20},
      {type = "item", name = "copper-plate", amount = 5}
    },
    results = {{type="item", name="advanced-circuit", amount=10}},
    allow_productivity = true
  }

local processingUnitRecipe = {
    type = "recipe",
    name = "sputtering-processing-unit",
    icon = "__AtomaThor__/graphics/icons/sputtering-processing-unit.png",
    category = "sputtering",
    subgroup = "intermediate-recipe",
    enabled = false,
    energy_required = 10,
    ingredients =
    {
      {type = "item", name = "electronic-circuit", amount = 10},
      {type = "item", name = "advanced-circuit", amount = 10},
      {type = "item", name = "copper-cable", amount = 20},
      {type = "item", name = "copper-plate", amount = 5}
    },
    results = {{type="item", name="processing-unit", amount=5}},
    allow_productivity = true
  }

data:extend({
  atomathorRecipe,
  advancedCircuitRecipe,
  processingUnitRecipe
})