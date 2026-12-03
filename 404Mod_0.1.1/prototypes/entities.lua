-- atomathor **************************************************************
local atomathorEntity = util.table.deepcopy(data.raw["assembling-machine"]["assembling-machine-3"])
atomathorEntity.name = "atomathor"
atomathorEntity.icon = "__404Mod__/graphics/icons/atomathor.png"
atomathorEntity.minable.result = "atomathor"
--atomathorEntity.working_sound.sound.filename = "__base__/sound/electric-furnace.ogg"
atomathorEntity.energy_usage = "90kW"
atomathorEntity.crafting_speed = 1
atomathorEntity.icon_draw_specification.shift = {0,0.5}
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
      --[[
      animation =
      {
        north = {
          layers =
          {
            {
              filename = "__404Mod__/graphics/entity/atomathor/atomathor3x5-N.png",
              priority = "high",
              width = 192,
              height = 320,
              frame_count = 1,
              line_length = 1,
              shift = util.by_pixel(0,0),
              scale = 0.5
            }
          }
        },
        east  = {
          layers =
          {
            {
              filename = "__404Mod__/graphics/entity/atomathor/atomathor3x5-W.png",
              priority = "high",
              width = 320,
              height = 192,
              frame_count = 1,
              line_length = 1,
              shift = util.by_pixel(0,0),
              scale = 0.5
            }
          }
        },
        south = {
          layers =
          {
            {
              filename = "__404Mod__/graphics/entity/atomathor/atomathor3x5-N.png",
              priority = "high",
              width = 192,
              height = 320,
              frame_count = 1,
              line_length = 1,
              shift = util.by_pixel(0,0),
              scale = 0.5
            }
          }
        },
        west  = {
          layers =
          {
            {
              filename = "__404Mod__/graphics/entity/atomathor/atomathor3x5-W.png",
              priority = "high",
              width = 320,
              height = 192,
              frame_count = 1,
              line_length = 1,
              shift = util.by_pixel(0,0),
              scale = 0.5
            }
          }
        }
      }
        ]]
      animation =
      {
        layers =
        {
          {
            filename = "__404Mod__/graphics/entity/atomathor/atomathor.png",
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
      }
    }
atomathorEntity.crafting_categories = {"sputtering"}
atomathorEntity.crafting_speed = 1
atomathorEntity.energy_usage = "670kW"
atomathorEntity.module_slots = 6

data:extend({
  atomathorEntity
})


--[[



data:extend(
{
  {
    type = "assembling-machine",
    name = "assembling-machine-3",
    icon = "__base__/graphics/icons/assembling-machine-3.png",
    flags = {"placeable-neutral","placeable-player", "player-creation"},
    minable = {mining_time = 0.2, result = "assembling-machine-3"},
    max_health = 400,
    corpse = "assembling-machine-3-remnants",
    dying_explosion = "assembling-machine-3-explosion",
    icon_draw_specification = {shift = {0, -0.3}},
    circuit_wire_max_distance = assembling_machine_circuit_wire_max_distance,
    circuit_connector = circuit_connector_definitions["assembling-machine"],
    alert_icon_shift = util.by_pixel(0, -12),
    resistances =
    {
      {
        type = "fire",
        percent = 70
      }
    },
    fluid_boxes =
    {
      {
        production_type = "input",
        pipe_picture = assembler3pipepictures(),
        pipe_covers = pipecoverspictures(),
        volume = 1000,
        pipe_connections = {{ flow_direction="input", direction = defines.direction.north, position = {0, -1} }},
        secondary_draw_orders = { north = -1 }
      },
      {
        production_type = "output",
        pipe_picture = assembler3pipepictures(),
        pipe_covers = pipecoverspictures(),
        volume = 1000,
        pipe_connections = {{ flow_direction="output", direction = defines.direction.south, position = {0, 1} }},
        secondary_draw_orders = { north = -1 }
      }
    },
    fluid_boxes_off_when_no_fluid_recipe = true,
    open_sound = sounds.machine_open,
    close_sound = sounds.machine_close,
    impact_category = "metal",
    working_sound =
    {
      sound = {filename = "__base__/sound/assembling-machine-t3-1.ogg", volume = 0.45, audible_distance_modifier = 0.5},
      fade_in_ticks = 4,
      fade_out_ticks = 20
    },
    collision_box = {{-1.2, -1.2}, {1.2, 1.2}},
    selection_box = {{-1.5, -1.5}, {1.5, 1.5}},
    damaged_trigger_effect = hit_effects.entity(),
    drawing_box_vertical_extension = 0.2,
    fast_replaceable_group = "assembling-machine",
    graphics_set =
    {
      animation_progress = 0.5,
      animation =
      {
        layers =
        {
          {
            filename = "__base__/graphics/entity/assembling-machine-3/assembling-machine-3.png",
            priority = "high",
            width = 214,
            height = 237,
            frame_count = 32,
            line_length = 8,
            shift = util.by_pixel(0, -0.75),
            scale = 0.5
          },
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
          }
        }
      }
    },

    crafting_categories = {"basic-crafting", "crafting", "advanced-crafting", "crafting-with-fluid"},
    crafting_speed = 1.25,
    energy_source =
    {
      type = "electric",
      usage_priority = "secondary-input",
      emissions_per_minute = { pollution = 2 }
    },
    energy_usage = "375kW",
    module_slots = 4,
    allowed_effects = {"consumption", "speed", "productivity", "pollution", "quality"}
  }

  ]]