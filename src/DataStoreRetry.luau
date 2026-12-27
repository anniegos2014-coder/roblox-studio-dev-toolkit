local Retry = {}
function Retry.run(operation, attempts)
 attempts = math.clamp(attempts or 4, 1, 6)
 local lastError
 for i = 1, attempts do
  local ok, result = pcall(operation)
  if ok then return true, result end
  lastError = result
  if i < attempts then task.wait(2^(i-1) + math.random()) end
 end
 return false, lastError
end
return Retry
