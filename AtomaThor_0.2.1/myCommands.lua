local M = {}

M.DefaultLeakRate = 0.003

function M.get_leak_rate()
  return storage.leak_rate or M.DefaultLeakRate
end

commands.add_command("leakrate", "Set the vacuum leak rate (0 to 1).", 
function(command)
  local player = game.get_player(command.player_index)
  local value = tonumber(command.parameter)

  if not value then
    player.print("Leak rate is " .. M.get_leak_rate())
    return
  end

  if value < 0 or value >= 1 then
    player.print("Leak rate must be at least 0 and below 1.")
    return
  end

  storage.leak_rate = value
  player.print("Leak rate set to " .. value)
end
)



M.DefaultLeakSharpness = 2

function M.get_leak_sharpness()
  return storage.leak_sharpness or M.DefaultLeakSharpness
end

commands.add_command("leaksharpness", "Set the vacuum leak sharpness (1 to 10).", 
function(command)
  local player = game.get_player(command.player_index)
  local value = tonumber(command.parameter)

  if not value then
    player.print("Leak sharpness is " .. M.get_leak_sharpness())
    return
  end

  if value < 1 or value >= 10 then
    player.print("Leak sharpness must be at least 1 and below 10.")
    return
  end

  storage.leak_sharpness = value
  player.print("Leak sharpness set to " .. value)
end
)


return M