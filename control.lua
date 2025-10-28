local function update_mining_speed(player)
  if settings.global["lrm-fast-mining-use-default"] and settings.global["lrm-fast-mining-use-default"].value then
    player.mining_speed_modifier = 0.0  -- Стандартная скорость (база)
  else
    local interval = settings.global["lrm-fast-mining-interval"].value or 50
    player.mining_speed_modifier = (1.0 / (interval / 50.0)) - 1.0  -- Увеличиваем модификатор
  end
end

script.on_event(defines.events.on_runtime_mod_setting_changed, function(event)
  if event.setting == "lrm-fast-mining-interval" or event.setting == "lrm-fast-mining-use-default" then
    for _, player in pairs(game.players) do
      update_mining_speed(player)
    end
  end
end)

script.on_event(defines.events.on_player_joined_game, function(event)
  local player = game.players[event.player_index]
  update_mining_speed(player)
end)
