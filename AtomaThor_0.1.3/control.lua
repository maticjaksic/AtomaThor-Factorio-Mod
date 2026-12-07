local myCommands = require("myCommands")

local UpdateLeakTick = 600

local function update_leaks(event)
  local LeakRate = myCommands.get_leak_rate()
  game.print("Tick: " .. event.tick)
  local seen = {}
  for _, surface in pairs(game.surfaces) do
    local pipes = surface.find_entities_filtered{ name = "vacuumpipe" }
    for _, pipe in pairs(pipes) do
      --do shit to every vacuumpipe
      local fluid = pipe.fluidbox[1]
      local segmentId = pipe.fluidbox.get_fluid_segment_id(1)
      local contents = pipe.fluidbox.get_fluid_segment_contents(1)
      local segmentFluidAmount = contents and contents["vacuum"]
      local checked = false

      if fluid and segmentId and segmentFluidAmount and not seen[segmentId] then
        seen[segmentId] = true
        checked = true
        
        local new_amount = segmentFluidAmount * (1 - LeakRate)
        if new_amount > 0.001 then
          fluid.amount = new_amount
          pipe.fluidbox[1] = fluid
        else
          pipe.fluidbox[1] = nil
        end
      end
      game.print(pipe.unit_number .. ": " .. tostring(segmentId) .. " allready checked " .. tostring(checked))
     end
  end
end

script.on_nth_tick(UpdateLeakTick, update_leaks)
