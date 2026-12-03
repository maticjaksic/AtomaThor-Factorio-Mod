-- atomathor **************************************************************
local atomathorEntity = util.table.deepcopy(data.raw["assembling-machine"]["assembling-machine-3"])
atomathorEntity.name = "atomathor"
atomathorEntity.icon = "__AtomaThor__/graphics/icons/atomathor.png"
atomathorEntity.minable.result = "atomathor"
--atomathorEntity.working_sound.sound.filename = "__base__/sound/electric-furnace.ogg"
atomathorEntity.energy_usage = "90kW"
atomathorEntity.crafting_speed = 1
atomathorEntity.icon_draw_specification.shift = {0,0.3}
atomathorEntity.energy_source =
{
  type = "electric",
  usage_priority = "secondary-input",
  emissions_per_minute = { pollution = 1 }
}
atomathorEntity.collision_box = {{-1.2, -1}, {1.2, 1.3}}
atomathorEntity.selection_box = {{-1.5, -1.5}, {1.5, 1.5}}
atomathorEntity.fluid_boxes = nil
atomathorEntity.graphics_set = nil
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
          }--[[,
          {
            filename = "__base__/graphics/entity/assembling-machine-3/assembling-machine-3-shadow.png",
            priority = "high",
            width = 260,
            height = 162,
            frame_count = 32,
            line_length = 8,
            draw_as_shadow = true,
            shift = util.by_pixel(28, 4),
            scale = 0.5
          }]]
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
atomathorEntity.crafting_speed = 1
atomathorEntity.energy_usage = "670kW"
atomathorEntity.module_slots = 6

data:extend({
  atomathorEntity
})
