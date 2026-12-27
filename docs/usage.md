# Toolkit usage
Early-stage, AI-assisted Luau modules; runtime tests have not yet been executed.
Place modules in ServerScriptService. Keep inventory instances server-side, one per player, and discard them on departure. Never accept item grants or prices from clients. Validate ownership and game state before handling remote requests.
DataStoreRetry.run wraps a yielding operation with bounded exponential backoff. Use UpdateAsync for concurrent writes; callbacks must not yield and must tolerate repeated execution. This helper is not a complete session-locking or autosave system. Never replace failed loads with default data and save over existing progress.
To run the inventory assertions, place the test as a server Script beside the Inventory ModuleScript in a private test place.
For MCP integration, use Roblox Studio's supported MCP setup and the documentation for your chosen client. Keep credentials private and review generated changes before publishing.
