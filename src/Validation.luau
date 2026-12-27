--!strict
local Validation = {}
function Validation.integer(value: any, minimum: number, maximum: number): boolean
 return typeof(value)=="number" and value==value and value>=minimum and value<=maximum and value%1==0
end
function Validation.identifier(value: any, maxLength: number): boolean
 return typeof(value)=="string" and #value>0 and #value<=maxLength and string.match(value,"^[%w_%-]+$")~=nil
end
return Validation
