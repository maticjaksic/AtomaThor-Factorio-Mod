require("prototypes.assemblerpipes")

-- atomathor **************************************************************
local atomathorEntity = util.table.deepcopy(data.raw["assembling-machine"]["assembling-machine-3"])
atomathorEntity.name = "atomathor"
atomathorEntity.icon = "__AtomaThor__/graphics/icons/atomathor.png"
atomathorEntity.minable.result = "atomathor"
--atomathorEntity.working_sound.sound.filename = "__base__/sound/electric-furnace.ogg"
atomathorEntity.energy_usage = "90kW"
--impact_category = "metal-large"
atomathorEntity.crafting_speed = 1
atomathorEntity.icon_draw_specification.shift = {0,0.3}
atomathorEntity.energy_source =
{
  type = "electric",
  usage_priority = "secondary-input",
  emissions_per_minute = { pollution = 1 }
}
atomathorEntity.collision_box = {{-1.2, -1.2}, {1.2, 1.2}}
atomathorEntity.selection_box = {{-1.5, -1.5}, {1.5, 1.5}}
atomathorEntity.drawing_box_vertical_extension = 1
atomathorEntity.fluid_boxes_off_when_no_fluid_recipe = false
--[[atomathorEntity.fluid_boxes =
    {
      {
        production_type = "input",
        pipe_picture = assembler3pipepictures(),
        pipe_covers = pipecoverspictures(),
        volume = 1000,
        pipe_connections = {{ flow_direction="input", direction = defines.direction.north, position = {0, -1} }},
        secondary_draw_orders = { north = -1 }
      }
    }]]
atomathorEntity.fluid_boxes =
    {
      {
        production_type = "input",
        pipe_picture = ironpipecoverspictures(),
        pipe_covers = pipecoverspictures(),
        volume = 1000,
        pipe_connections = {{ flow_direction="input", direction = defines.direction.north, position = {0, -1}, connection_category = "vacuum" }},
        secondary_draw_orders = { north = -1 }
        
      }
    }
    
atomathorEntity.graphics_set =
    {
      animation_progress = 0.5,
      animation =
      {
        layers =
        {
          {
            filename = "__AtomaThor__/graphics/entity/atomathor/atomathor.png",
            priority = "high",
            width = 32*8,
            height = 32*10,
            frame_count = 1,
            line_length = 1,
            shift = util.by_pixel(0,0),
            scale = 0.5
          },
          {
            filename = "__AtomaThor__/graphics/entity/atomathor/atomathor_shadow.png",
            priority = "high",
            width = 32*8,
            height = 32*10,
            frame_count = 1,
            line_length = 1,
            draw_as_shadow = true,
            shift = util.by_pixel(32,0),
            scale = 0.5
          }
        }
      },
      working_visualisations =
      {
        {
          fadeout = true,
          effect = "flicker",
          animation =
          {
            layers =
            {
              {
                filename = "__AtomaThor__/graphics/entity/atomathor/atomathor_plasma.png",
                priority = "extra-high",
                line_length = 1,
                width = 32*8,
                height = 32*10,
                frame_count = 1,
                draw_as_glow = true,
                scale = 0.5
              }--[[,
              {
                filename = "__base__/graphics/entity/stone-furnace/stone-furnace-light.png",
                blend_mode = "additive",
                width = 106,
                height = 144,
                repeat_count = 48,
                draw_as_glow = true,
                shift = util.by_pixel(0, 5),
                scale = 0.5,
              }]]
            }
          }
        }--[[,
        {
          fadeout = true,
          effect = "flicker",
          animation =
          {
            filename = "__base__/graphics/entity/stone-furnace/stone-furnace-ground-light.png",
            blend_mode = "additive",
            width = 116,
            height = 110,
            repeat_count = 48,
            draw_as_light = true,
            shift = util.by_pixel(-1, 44),
            scale = 0.5,
          },
        }]]
      }
    }
atomathorEntity.crafting_categories = {"sputtering"}
atomathorEntity.energy_usage = "670kW"
atomathorEntity.module_slots = 6


-- turbomolecular pump **************************************************************
local turbomolecularEntity = util.table.deepcopy(data.raw["assembling-machine"]["assembling-machine-3"])
turbomolecularEntity.name = "turbomolecular"
turbomolecularEntity.icon = "__AtomaThor__/graphics/icons/turbomolecular.png"
turbomolecularEntity.minable.result = "turbomolecular"
--turbomolecularEntity.working_sound.sound.filename = "__base__/sound/electric-furnace.ogg"
turbomolecularEntity.energy_usage = "90kW"
turbomolecularEntity.crafting_speed = 1
turbomolecularEntity.energy_source =
{
  type = "electric",
  usage_priority = "secondary-input",
  emissions_per_minute = { pollution = 1 }
}
turbomolecularEntity.collision_box = {{-1.2, -1.2}, {1.2, 1.2}}
turbomolecularEntity.selection_box = {{-1.5, -1.5}, {1.5, 1.5}}
turbomolecularEntity.fluid_boxes =
    {
      {
        production_type = "output",
        pipe_picture = ironpipecoverspictures(),
        pipe_covers = pipecoverspictures(),
        volume = 100,
        pipe_connections =
        {
          {
            flow_direction="output",
            direction = defines.direction.south,
            position = {0, 1},
            connection_category = "vacuum"
          }
        }
      }
    }
turbomolecularEntity.graphics_set = nil
turbomolecularEntity.graphics_set =
    {
      animation_progress = 0.5,
      animation =
      {
        layers =
        {
          {
            filename = "__AtomaThor__/graphics/entity/turbomolecular/turbomolecular.png",
            priority = "high",
            width = 32*8,
            height = 32*10,
            frame_count = 1,
            line_length = 1,
            shift = util.by_pixel(0,0),
            scale = 0.5
          }
        }
      }
    }
turbomolecularEntity.crafting_categories = {"vacuum"}
turbomolecularEntity.fixed_recipe = "vacuum-pumping"
turbomolecularEntity.energy_usage = "6700kW"
turbomolecularEntity.module_slots = 0

-- vacuum pipe **************************************************************
local vacuumpipeEntity = util.table.deepcopy(data.raw["pipe"]["pipe"])
vacuumpipeEntity.type = "pipe"
vacuumpipeEntity.name = "vacuumpipe"
vacuumpipeEntity.icon = "__AtomaThor__/graphics/icons/vacuumpipe.png"
vacuumpipeEntity.minable = {mining_time = 0.1, result = "vacuumpipe"}
vacuumpipeEntity.fast_replaceable_group = "vacuumpipe"--???
vacuumpipeEntity.fluid_box =
    {
      volume = 100,
      filter = "vacuum",
      pipe_covers = pipecoverspictures(), -- in case a real pipe is connected to a ghost
      pipe_connections =
      {
        { direction = defines.direction.north, position = {0, 0}, connection_category = "vacuum" },
        { direction = defines.direction.east,  position = {0, 0}, connection_category = "vacuum" },
        { direction = defines.direction.south, position = {0, 0}, connection_category = "vacuum" },
        { direction = defines.direction.west,  position = {0, 0}, connection_category = "vacuum" }
      },
      hide_connection_info = true
    }
vacuumpipeEntity.pictures = pipepictures()--fix

data:extend({
  atomathorEntity,
  turbomolecularEntity,
  vacuumpipeEntity
})













    

