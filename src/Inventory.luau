local Inventory = {}
Inventory.__index = Inventory
local function valid(id, count)
 return type(id) == "string" and #id > 0 and #id <= 64 and type(count) == "number" and count >= 1 and count <= 1000000 and count % 1 == 0
end
function Inventory.new()
 return setmetatable({items = {}}, Inventory)
end
function Inventory:add(id, count)
 if not valid(id, count) then return false end
 local total = (self.items[id] or 0) + count
 if total > 1000000 then return false end
 self.items[id] = total
 return true
end
function Inventory:remove(id, count)
 if not valid(id, count) or (self.items[id] or 0) < count then return false end
 local remaining = self.items[id] - count
 self.items[id] = if remaining == 0 then nil else remaining
 return true
end
function Inventory:snapshot()
 return table.clone(self.items)
end
return Inventory
