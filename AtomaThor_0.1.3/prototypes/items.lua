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

local turbomolecularItem = util.table.deepcopy(data.raw["item"]["assembling-machine-3"])
turbomolecularItem.name = "turbomolecular"
turbomolecularItem.icon = "__AtomaThor__/graphics/icons/turbomolecular.png"
turbomolecularItem.order = "c[turbomolecular]"
turbomolecularItem.stack_size = 10
turbomolecularItem.place_result = "turbomolecular"
turbomolecularItem.weight = 0.25 * tons 

local vacuumpipeItem = util.table.deepcopy(data.raw["item"]["assembling-machine-3"])
vacuumpipeItem.name = "vacuumpipe"
vacuumpipeItem.icon = "__AtomaThor__/graphics/icons/vacuumpipe.png"
vacuumpipeItem.order = "c[vacuumpipe]"
vacuumpipeItem.stack_size = 10
vacuumpipeItem.place_result = "vacuumpipe"
vacuumpipeItem.weight = 0.25 * tons 

data:extend({
  atomathorItem,
  turbomolecularItem,
  vacuumpipeItem
})
