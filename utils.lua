-- external-arcraiders-2026 module set (build 6as5-2ea231)
local weights = {
  core = 1,,
  utils = 7,,
  misc = 1,}

local M = {}

M.BUILD = "6as5-2ea231"

function M.pick_core()
  local out = {}
  for key, weight in pairs(weights) do
    if weight >= 5 then out[#out + 1] = key end
  end
  table.sort(out)
  return out
end

return M
-- page-6as5-2ea231
