local myCommands = require("myCommands")

local function calculateNewAmount(segmentAmount, pipeAmount, leakRate, leakSharpness)
  local leak = leakRate*(pipeAmount/100)^leakSharpness
  local new = segmentAmount - segmentAmount*leak
  return new,leak
end

local function update_leaks(event)
  local LEAKRATE = myCommands.get_leak_rate()
  local LEAKSHARPNESS = myCommands.get_leak_sharpness()
  --game.print("Tick: " .. event.tick)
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
        
        local newAmount, percentLeaked= calculateNewAmount(segmentFluidAmount, fluid.amount, LEAKRATE, LEAKSHARPNESS)
        game.print(tostring(segmentId) .. ": " .. "percentage leaked = " .. tostring(percentLeaked))
        if newAmount > 0.001 then
          fluid.amount = newAmount
          pipe.fluidbox[1] = fluid
        else
          pipe.fluidbox[1] = nil
        end
      end
      --game.print(pipe.unit_number .. ": " .. tostring(segmentId) .. " allready checked " .. tostring(checked))
     end
  end
end

local UpdateLeakTick = 10
script.on_nth_tick(UpdateLeakTick, update_leaks)