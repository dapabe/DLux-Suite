local Pressable = require(string.gsub((...), "%.Button$", "Pressable"))

---@class Button: Pressable
---@field text string
---@field onPress function
---@field state string
local Button = setmetatable({}, Pressable)
Button.__index = Button

function Button:new(layout, style, onPress)
    ---@class Button
    local instance = Pressable:new(layout, style)
    setmetatable(instance, Button)

    return instance
end

function Button:draw()
    local layout = self:getBoundingBox()
    local style = self:getCurrentStyle()

    -- Dibujar fondo basado en el estado
    love.graphics.setColor(style.backgroundColor or { 0.8, 0.8, 0.8, 1 })
    love.graphics.rectangle("fill", layout.left, layout.top, layout.width, layout.height)

    -- Dibujar borde
    if style.borderColor then
        love.graphics.setColor(style.borderColor)
        love.graphics.setLineWidth(style.borderWidth or 2)
        love.graphics.rectangle("line", layout.left, layout.top, layout.width, layout.height)
    end

    love.graphics.setColor(1, 1, 1, 1)
end

function Button:getCurrentStyle()
    local baseStyle = self.style
    local stateStyle = self.style[self.state] or {}

    return setmetatable(stateStyle, { __index = baseStyle })
end

function Button:setState(state)
    self.state = state
end

function Button:handlePress(x, y)
    if self:containsPoint(x, y) then
        self:setState("pressed")
        if self.onPress then
            self.onPress()
        end
        return true
    end
    return false
end

function Button:handleRelease(x, y)
    if self:containsPoint(x, y) then
        self:setState("normal")
        return true
    end
    return false
end

function Button:containsPoint(x, y)
    local layout = self:getBoundingBox()
    return x >= layout.left and x <= layout.left + layout.width and
        y >= layout.top and y <= layout.top + layout.height
end

return Button
