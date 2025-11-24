local Element = require(string.gsub((...), "%.Text$", "Element"))

---@class Text: Element
---@field value string
local Text = setmetatable({}, Element)
Text.__index = Text

function Text:new()
    ---@class Text
    local instance = Element:new()
    setmetatable(instance, Text)

    instance.value = ""
    instance.style.font = love.graphics.getFont()

    return instance
end

function Text:draw()
    local layout = self:getBoundingBox()
    local style = self.style

    love.graphics.setColor(style.textColor or { 1, 1, 1, 1 })

    love.graphics.setFont(style.font)

    local align = style.textAlign or "left"
    local x = layout.left

    if align == "center" then
        x = layout.left + layout.width / 2
    elseif align == "right" then
        x = layout.left + layout.width
    end

    love.graphics.printf(self.text, x, layout.top, layout.width, align)
    love.graphics.setColor(1, 1, 1, 1) -- Reset color
end

---@param text string
function Text:setText(text)
    self.text = text
end

function Text:getTextWidth()
    return self.style.font:getWidth(self.value)
end

return Text
