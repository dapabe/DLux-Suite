local Element = require(string.gsub((...), "%View$", "Element"))

---@class View: Element
local View = setmetatable({}, Element)
View.__index = View

function View:new()
    ---@class View
    local instance = Element:new()
    setmetatable(instance, View)
    return instance
end

function View:draw()
    local layout = self:getBoundingBox()
    local style = self.style

    if style.backgroundColor then
        love.graphics.setColor(style.backgroundColor)
        love.graphics.rectangle("fill", layout.left, layout.top, layout.width, layout.height)
    end

    if style.borderColor and style.borderWidth then
        love.graphics.setColor(style.borderColor)
        love.graphics.setLineWidth(style.borderWidth)
        love.graphics.rectangle("line", layout.left, layout.top, layout.width, layout.height)
    end

    love.graphics.setColor(1, 1, 1, 1)
end

return View
