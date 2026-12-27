-- Place alongside the Inventory ModuleScript and run on the server.
local Inventory = require(script.Parent.Inventory)
local inv = Inventory.new()
assert(inv:add("egg", 3))
assert(not inv:add("egg", -1))
assert(not inv:add("egg", 0/0))
assert(not inv:remove("egg", 4))
assert(inv:remove("egg", 2))
local copy = inv:snapshot()
copy.egg = 999
assert(inv:snapshot().egg == 1)
assert(inv:remove("egg", 1))
assert(inv:snapshot().egg == nil)
print("Inventory assertions passed")
