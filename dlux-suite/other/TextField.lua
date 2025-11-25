---@type FieldElement
local FieldElement = require(string.gsub(..., "%TextField$", "FieldElement"))
---@type Text
local Text = require(string.gsub(..., "%TextField$", "Text"))

---@class TextField: FieldElement
---@field displayedText Text
---@field type "text" | "password"
local TextField = setmetatable({}, FieldElement)
TextField.__index = TextField

---@param value? string
---@param type? "text" | "password" # Defaults to `text`
function TextField:new(value, type)
    ---@class TextField
    local instance = FieldElement:new()
    setmetatable(instance, TextField)

    instance.type = type or "text"
    instance.displayedText = Text:new(value)
    instance.displayedText:applyStyle(instance.style)

    instance:addChild(instance.displayedText)
    instance:updateDisplayedValue()

    return instance
end

function TextField:draw()
    FieldElement.draw(self) -- Draw background & border

    -- Draw pointer if focused
    if self.isFocused and math.floor(love.timer.getTime() * 2) % 2 == 0 then
        local layout = self:getBoundingBox()
        local textWidth = self.displayedText:getTextWidth()
        local cursorX = layout.left + 10 + textWidth
        local cursorY = layout.top + 10

        love.graphics.setColor(0.1, 0.1, 0.1, 1)
        love.graphics.line(cursorX, cursorY, cursorX, cursorY + layout.height - 20)
    end

    love.graphics.setColor(1, 1, 1, 1)
end

function TextField:applyStyle(style)
    -- FieldElement.applyStyle(self, style)
    self.displayedText:applyStyle(style)
end

function TextField:updateDisplayedValue()
    local displayText = self.value
    -- if displayText == "" and not self.isFocused then
    --     displayText = self.placeholder
    --     self.displayedText.style.textColor = { 0.5, 0.5, 0.5, 1 }
    -- else
    --     self.displayedText.style.textColor = { 0.1, 0.1, 0.1, 1 }
    -- end

    -- if self.type == "password" and self.value ~= "" then
    --     displayText = string.rep("•", #self.value)
    -- end

    -- self.displayedText:setText(displayText)
end

function TextField:handlePress(x, y)
    FieldElement.handlePress(self, x, y)
    self:focus()
    return true
end

---@param text string
function TextField:handleTextInput(text)
    if self.isFocused then
        self.value = self.value .. text
        self:updateDisplayedValue()
        self:emit("change", self.value)
    end
end

function TextField:handleKeyPress(key)
    if self.isFocused then
        if key == "backspace" then
            self.value = self.value:sub(1, -2)
            self:updateDisplayedValue()
            self:emit("change", self.value)
        elseif key == "return" or key == "tab" then
            self:blur()
            self:emit("submit")
        end
    end
end

function TextField:getTextWidth()
    return self.displayedText:getTextWidth()
end

return TextField
