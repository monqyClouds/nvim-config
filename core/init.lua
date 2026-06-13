-- Mute two harmless LSP API-deprecation warnings emitted by third-party plugins
-- (copilot.lua, avante, conform, telescope, ...) that haven't migrated to the
-- Neovim 0.11+ signatures yet. Scoped to these exact messages so any other
-- deprecation still surfaces normally. Remove once the plugins are updated.
local muted = {
  "client.supports_method is deprecated",
  "position_encoding param is required",
}

local function is_muted(msg)
  if type(msg) ~= "string" then
    return false
  end
  for _, pat in ipairs(muted) do
    if msg:find(pat, 1, true) then
      return true
    end
  end
  return false
end

for _, name in ipairs({ "notify", "notify_once" }) do
  local original = vim[name]
  vim[name] = function(msg, ...)
    if is_muted(msg) then
      return
    end
    return original(msg, ...)
  end
end

require("somto.core.options")
require("somto.core.keymaps")
