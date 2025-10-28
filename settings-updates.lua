-- Генерируем список разрешённых значений: от 1 до 500 с шагом 1 (для 1–100) и 50 (для >100)
data.raw["double-setting"]["lrm-fast-mining-interval"].allowed_values = {1}
for i = 2, 100, 1 do
  table.insert(data.raw["double-setting"]["lrm-fast-mining-interval"].allowed_values, i)
end
for i = 150, 500, 50 do
  table.insert(data.raw["double-setting"]["lrm-fast-mining-interval"].allowed_values, i)
end
