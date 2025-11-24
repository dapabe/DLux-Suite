---@class CommonClass<T>
---@field super self
local CommonClass = {}
CommonClass.__index = CommonClass

---@generic T
---@param props? T
---@return CommonClass<T>
function CommonClass:new(props)
    return setmetatable(props or {}, self)
end

---@generic T
---@param props? T
---@return CommonClass<T>
function CommonClass:extend(props)
    local cls = setmetatable(props or {}, self)
    cls.__index = cls
    cls.super = self
    return cls
end

return CommonClass
