local applyNodeStyle = require "applyNodeStyle"
---@type DLux.Primitives.MergedStyling
local defaultStyle = require(string.gsub(..., "%other.Element$", "theme.defaultStyle"))

---@class Element
---@field node luyoga.Node
---@field parentElement Element
---@field children Element[]
---@field style DLux.Primitives.MergedStyling
---@field props table
---@field eventHandlers table<string, function>
local Element = {}
Element.__index = Element

-------------------------------------
-- Constructor
-------------------------------------

---@return Element
function Element:new()
    local instance = setmetatable({
        node = Yoga.Node.new(),
        parentNode = nil,
        children = {},
        style = defaultStyle,
        props = {},
        eventHandlers = {}
    }, self)

    return instance
end

---@param parent Element
function Element:setParent(parent)
    self.parentElement = parent
end

---@param child Element
function Element:addChild(child)
    assert(type(child.parentElement) == "nil", "Attempting to add a child but that child already has a parent")
    child:setParent(self)
    self.node:insertChild(child.node, #self.children + 1)
    table.insert(self.children, child)
    self:_needsRecalc()
end

---@param dt number
function Element:update(dt)
    self:_recalc()
end

function Element:draw()
end

function Element:setProps(props)
    self.props = props
end

-------------------------------------
-- Events
-------------------------------------

function Element:on(event, handler)
    self.eventHandlers[event] = handler
end

---@param event string
---@param ... any
function Element:emit(event, ...)
    if self.eventHandlers[event] then
        self.eventHandlers[event](...)
    end
end

-------------------------------------
-- Internal
-------------------------------------

-- Internal recalculation on layout change
function Element:_recalc()
    if not self.node:getHasNewLayout() then return end

    local displayType = self.node.style:getPositionType()

    if displayType == Yoga.Enums.PositionType.Absolute then
        -- local x, y = self:localToGlobal()
        -- local w = self.node.layout:getWidth() * self.anchorX
        -- local h = self.node.layout:getHeight() * self.anchorY
        -- self.worldX = x - w
        -- self.worldY = y - h

        -- local box = self.node.style
        -- box:setPosition(Yoga.Enums.Edge.Top, self.worldY)
        -- box:setPosition(Yoga.Enums.Edge.Right, self.worldX + self.node.layout:getWidth())
        -- box:setPosition(Yoga.Enums.Edge.Left, self.worldX)
        -- box:setPosition(Yoga.Enums.Edge.Bottom, self.worldY + self.node.layout:getHeight())
    else
        -- Is intended that any other display position is managed by the flex behavior
    end

    for _, v in ipairs(self.children) do
        v:_needsRecalc()
        v:_recalc()
    end
    local w, h = self.node.layout:getWidth(), self.node.layout:getWidth()
    self.node:calculateLayout(w, h, Yoga.Enums.Direction.LTR)
    self.node:setHasNewLayout(false)
end

function Element:_needsRecalc()
    self.node:setHasNewLayout(true)
end

-------------------------------------
-- Layout
-------------------------------------

local function TableConcat(t1, t2)
    for i = 1, #t2 do
        t1[#t1 + 1] = t2[i]
    end
    return t1
end

---@param style DLux.Primitives.MergedStyling
function Element:applyStyle(style)
    self.style = TableConcat(self.style, style)
    local recalc = applyNodeStyle(self.node.style, style)
    if recalc then self:_needsRecalc() end
end

function Element:getBoundingBox()
    return {
        width = self.node.layout:getWidth(),
        height = self.node.layout:getHeight(),
        top = self.node.layout:getTop(),
        right = self.node.layout:getRight(),
        bottom = self.node.layout:getBottom(),
        left = self.node.layout:getLeft()
    }
end

function Element:getWidth()
    return self.node.layout:getWidth()
end

function Element:getHeight()
    return self.node.layout:getHeight()
end

return Element
