---@type Element
local Element = require(string.gsub((...), "%Text$", "Element"))

---@class Text: Element
---@field value string | nil
local Text = setmetatable({}, Element)
Text.__index = Text

---@param value? string
---@param fontPath? string
function Text:new(value, fontPath)
    ---@class Text
    local instance = Element:new()
    setmetatable(instance, Text)

    instance.value = value or ""
    -- instance.style = instance.style or {}
    -- instance.style.font = love.graphics.newFont(12)

    return instance
end

function Text:draw()
    local layout = self:getBoundingBox()

    love.graphics.setColor(self.style.textColor)
    -- love.graphics.set

    local align = self.style.textAlign or "left"
    local x = layout.left

    if align == "center" then
        x = layout.left + layout.width / 2
    elseif align == "right" then
        x = layout.left + layout.width
    end
    print(self.node.layout:getWidth())
    if self.value ~= nil and #self.value > 0 then
        love.graphics.printf(self.value, x, layout.top, layout.width, align)
    end

    love.graphics.setColor(1, 1, 1, 1) -- Reset color
end

---@param text string
function Text:setText(text)
    self.value = text
end

function Text:getTextWidth()
    return self.style.font:getWidth(self.value)
end

return Text
