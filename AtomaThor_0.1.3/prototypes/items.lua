local item_sounds = require("__base__.prototypes.item_sounds")
local item_tints = require("__base__.prototypes.item-tints")
--[[
stone_icon = "__AtomaThor__/graphics/icons/electric-stone-furnace.png"

data:extend({
  {
    type = "item",
    name = "electric-stone-furnace",
    icon = stone_icon,
    subgroup = "smelting-machine",
    order = "a[stone-furnace]b",
    place_result = "electric-stone-furnace",
    inventory_move_sound = item_sounds.brick_inventory_move,
    pick_sound = item_sounds.brick_inventory_pickup,
    drop_sound = item_sounds.brick_inventory_move,
    stack_size = 50
  }
})
]]

local atomathorItem = util.table.deepcopy(data.raw["item"]["assembling-machine-3"])
atomathorItem.name = "atomathor"
atomathorItem.icon = "__AtomaThor__/graphics/icons/atomathor.png"
atomathorItem.order = "c[atomathor]"
atomathorItem.stack_size = 10
atomathorItem.place_result = "atomathor"
atomathorItem.weight = 0.25 * tons 

data:extend({
  atomathorItem
})

--[[
  {
    type = "item",
    name = "assembling-machine-3",
    icon = "__base__/graphics/icons/assembling-machine-3.png",
    subgroup = "production-machine",
    order = "c[assembling-machine-3]",
    inventory_move_sound = item_sounds.mechanical_inventory_move,
    pick_sound = item_sounds.mechanical_inventory_pickup,
    drop_sound = item_sounds.mechanical_inventory_move,
    place_result = "assembling-machine-3",
    stack_size = 50,
    weight = 40*kg,
  }
    
  ]]