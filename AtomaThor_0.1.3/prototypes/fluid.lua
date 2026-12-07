local vacuum = {
    type = "fluid",
    name = "vacuum",
    subgroup = "fluid",
    default_temperature = 0,
    max_temperature = 0,
    heat_capacity = "0kJ",
    base_color = {0, 0, 0},
    flow_color = {0.01, 0.01, 0.01},
    icon = "__AtomaThor__/graphics/icons/vacuum.png",
    order = "a[fluid]-a[vacuum]-a[vacuum]",
    auto_barrel = false
}

  data:extend({
    vacuum
  })