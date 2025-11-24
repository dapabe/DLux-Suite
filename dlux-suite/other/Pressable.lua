---@type View
local View = require(string.gsub(..., "%.Pressable$", "View"))

---@alias PressableState "normal" | "pressed" | "hovered" | "disabled"

---@class Pressable: View
---@field state PressableState
---@field pressHandlers table<fun(x: number, y: number)>
---@field isDisabled boolean
---@field longPressDelay number
local Pressable = setmetatable({}, View)
Pressable.__index = Pressable

function Pressable:new()
    ---@class Pressable
    local instance = View:new()
    setmetatable(instance, Pressable)

    instance.state = "normal" -- normal, pressed, hover, disabled
    instance.pressHandlers = {}
    instance.isDisabled = false
    instance.longPressDelay = 500 -- ms

    -- Estilos por defecto para estados
    instance.style = self.style or {
        pressed = {
            overlayColor = { 0, 0, 0, 0.1 }
        },
        hover = {
            overlayColor = { 1, 1, 1, 0.1 }
        },
        disabled = {
            overlayColor = { 0.5, 0.5, 0.5, 0.3 }
        }
    }

    return instance
end

function Pressable:draw()
    View.draw(self)
    local layout = self:getBoundingBox()
    local style = self.style

    -- Dibujar overlay de estado si existe
    -- if style.overlayColor then
    --     love.graphics.setColor(style.overlayColor)
    --     love.graphics.rectangle("fill", layout.left, layout.top, layout.width, layout.height)
    -- end

    -- Dibujar efecto de ripple si está presionado
    -- if self.state == "pressed" and style.rippleColor then
    --     love.graphics.setColor(style.rippleColor)
    --     love.graphics.setLineWidth(2)
    --     love.graphics.rectangle("line", layout.left, layout.top, layout.width, layout.height)
    -- end

    -- Dibujar hijos
    for _, child in ipairs(self.children) do
        child:draw()
    end

    love.graphics.setColor(1, 1, 1, 1)
end

--  Get dynamic state (:hover, :disabled, ...)
-- function Pressable:getStateStyle()
--     local baseStyle = self.style
--     local stateStyle = self.style[self.state] or {}

--     return setmetatable(stateStyle, { __index = baseStyle })
-- end

---@param x number
---@param y number
---@return boolean
function Pressable:handlePress(x, y)
    if self.isDisabled then return false end

    self:setState("pressed")
    self:emit("press", x, y)

    for _, handler in ipairs(self.pressHandlers) do
        handler(x, y)
    end

    return true
end

function Pressable:handleRelease(x, y)
    if self.isDisabled then return false end

    local wasPressed = self.state == "pressed"
    self:setState(self:containsPoint(x, y) and "hovered" or "normal")

    if wasPressed then
        self:emit("release", x, y)

        if self:containsPoint(x, y) then
            self:emit("pressUp", x, y)
        end
    end

    return wasPressed
end

function Pressable:handleHoverStart()
    if self.isDisabled then return end

    if self.state ~= "pressed" then
        self:setState("hovered")
    end
    self:emit("hoverStart")
end

function Pressable:handleHoverEnd()
    if self.isDisabled then return end

    if self.state == "hover" then
        self:setState("normal")
    end
    self:emit("hoverEnd")
end

function Pressable:handleLongPress(duration)
    if self.isDisabled then return end

    self:emit("longPress", duration)
end

-- API pública
function Pressable:onPress(handler)
    table.insert(self.pressHandlers, handler)
    return self
end

function Pressable:onPressIn(handler)
    self:on("press", handler)
    return self
end

function Pressable:onPressOut(handler)
    self:on("release", handler)
    return self
end

function Pressable:onLongPress(handler)
    self:on("longPress", handler)
    return self
end

function Pressable:onHoverIn(handler)
    self:on("hoverStart", handler)
    return self
end

function Pressable:onHoverOut(handler)
    self:on("hoverEnd", handler)
    return self
end

---@param disabled boolean
function Pressable:setDisabled(disabled)
    self.isDisabled = disabled
    if disabled then
        self:setState("disabled")
    else
        self:setState("normal")
    end
end

---@param state PressableState
function Pressable:setState(state)
    self.state = state
end

function Pressable:containsPoint(x, y)
    local layout = self:getBoundingBox()
    return x >= layout.left and x <= layout.left + layout.width and
        y >= layout.top and y <= layout.top + layout.height
end

function Pressable:setDelayLongPress(delay)
    self.longPressDelay = delay or 500
end

return Pressable
