--!strict
local RateLimiter = {}
RateLimiter.__index = RateLimiter
function RateLimiter.new(capacity: number, refill: number)
 assert(capacity >= 1 and capacity < math.huge and refill > 0 and refill < math.huge)
 return setmetatable({capacity=capacity, refill=refill, buckets={} :: {[number]: {tokens:number, time:number}}}, RateLimiter)
end
function RateLimiter:allow(userId: number): boolean
 local now = os.clock()
 local b = self.buckets[userId]
 if not b then b = {tokens=self.capacity,time=now}; self.buckets[userId]=b end
 b.tokens = math.min(self.capacity,b.tokens+math.max(0,now-b.time)*self.refill)
 b.time=now
 if b.tokens < 1 then return false end
 b.tokens -= 1
 return true
end
function RateLimiter:forget(userId: number)
 self.buckets[userId]=nil
end
return RateLimiter
