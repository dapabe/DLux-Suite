---@type Pressable
local Pressable = require(string.gsub(..., "%FieldElement$", "Pressable"))


---@class FieldElement: Pressable
---@field placeholder string
---@field value any
---@field isValid boolean
---@field isFocused boolean
---@field errors string[]
local FieldElement = setmetatable({}, Pressable)
FieldElement.__index = FieldElement

-------------------------------------
-- Constructor
-------------------------------------

function FieldElement:new()
    ---@class FieldElement
    local instance = Pressable:new()
    setmetatable(instance, FieldElement)

    instance.placeholder = ""
    instance.value = nil
    instance.isValid = true
    instance.isFocused = false
    instance.errors = {}

    return instance
end

-------------------------------------
-- Love2D API
-------------------------------------

-- function FieldElement:draw()
--     -- Draw background and border
--     Pressable.draw(self)

--     -- Draw pointer if focused
--     -- if self.isFocused and math.floor(love.timer.getTime() * 2) % 2 == 0 then
--     --     local layout = self:getBoundingBox()
--     --     local textWidth = self.displayText:getTextWidth()
--     --     local cursorX = layout.left + 10 + textWidth
--     --     local cursorY = layout.top + 10

--     --     love.graphics.setColor(0.1, 0.1, 0.1, 1)
--     --     love.graphics.line(cursorX, cursorY, cursorX, cursorY + layout.height - 20)
--     -- end

--     love.graphics.setColor(1, 1, 1, 1)
-- end

-------------------------------------
-- Internal
-------------------------------------

--- [OVERRIDE]
--- Internal value displayed is independent of the element, MUST BE OVERRIDEN
function FieldElement:updateDisplayedValue()
    error(("Method <%s> not inplemented"):format(debug.getinfo(self.updateDisplayedValue)))
end

-------------------------------------
-- Form interaction
-------------------------------------

function FieldElement:getValue()
    return self.value
end

---@param isValid boolean
function FieldElement:setValid(isValid)
    self.isValid = isValid
    self.state = isValid and "normal" or "error"
end

---@param errors string[] | nil
function FieldElement:setError(errors)
    self.errors = errors or {}
end

function FieldElement:setValue(val)
    self.value = val
    self:updateDisplayedValue()
    self:emit("change", val)
end

function FieldElement:reset()
    self.value = nil
    self.isValid = true
    self.errors = {}
    self:updateDisplayedValue()
end

-------------------------------------
-- User interaction
-------------------------------------

function FieldElement:handlePress(x, y)
    Pressable.handlePress(self, x, y)
    self:focus()
    return true
end

function FieldElement:onFocus()

end

function FieldElement:focus()
    self.isFocused = true
    self:updateDisplayedValue()
    self:emit("focus")
end

function FieldElement:onChange()
    return function()

    end
end

function FieldElement:blur()
    self.isFocused = false
    self:updateDisplayedValue()
    self:emit("blur")
end

return FieldElement
