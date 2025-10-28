script.on_event(defines.events.on_runtime_mod_setting_changed, function(event)
  if event.setting == "lrm-fast-mining-interval" then
    local player = game.players[event.player_index]
    local interval = settings.global["lrm-fast-mining-interval"].value
    -- Устанавливаем интервал добычи: чем меньше значение, тем быстрее
    player.mining_speed = 1.0 / (interval / 50.0)  -- Нормализуем относительно стандартного времени (50 мс ≈ 1x)
  end
end)

-- Применяем настройку при входе игрока
script.on_event(defines.events.on_player_joined_game, function(event)
  local player = game.players[event.player_index]
  local interval = settings.global["lrm-fast-mining-interval"].value
  if interval then
    player.mining_speed = 1.0 / (interval / 50.0)
  end
end)
