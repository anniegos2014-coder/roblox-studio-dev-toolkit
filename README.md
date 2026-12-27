# Roblox Studio Developer Toolkit

## ⚠️ BETA WARNING

This toolkit is currently in beta and may contain bugs, incomplete features, or unexpected behavior. Feel free to try it at your own risk. Always back up your Roblox projects before using it.

Feedback, bug reports, and contributions are welcome!


Early-stage collection of reusable server-side Luau utilities for independent Roblox developers. AI-assisted implementation; not yet tested in Studio.

## Installation
Create a ModuleScript named RateLimiter in ServerScriptService and paste the corresponding source. Require it from server scripts. Never trust client-provided currency, inventory or permissions.

## Example
```lua
local limiter = require(game.ServerScriptService.RateLimiter).new(5, 2)
game.Players.PlayerRemoving:Connect(function(player) limiter:forget(player.UserId) end)
-- Inside a RemoteEvent handler: if not limiter:allow(player.UserId) then return end
```

## Roadmap
Data persistence, inventory validation, automated tests and MCP setup documentation. Contributions and bug reports welcome. No affiliation with Roblox or Anthropic.
