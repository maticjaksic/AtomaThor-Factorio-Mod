local M = {}

M.DefaultLeakRate = 0.1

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

return M