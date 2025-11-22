local render


---@class DLux.Primitives.StyleSystem
local StyleSystem = {
    theme = require("theme.RootTheme"),
    components = {}
}

---@param type string
---@param props? table
---@param children? DLux.Primitives.Component[]
function StyleSystem:createComponent(type, props, children)
    ---@class DLux.Primitives.Component
    local c = {
        type = type,
        props = props or {},
        computedStyle = {},
        parent = nil,
        children = children or {}
    }
    self:computeStyles(c)
end

---@param component DLux.Primitives.Component
function StyleSystem:computeStyles(component)
    local baseStyle = self.theme[component.type] or {}

    -- Styles directly applied to the component
    local directStyle = component.props.style or {}

    local inheritedStyles = {}
    if component.parent then
        inheritedStyles = self:getInheritableStyles(component.parent.computedStyle)
    end

    -- Combine styles by specificy from less specific to more specific
    component.computedStyle = self:mergeStyles(
        baseStyle, inheritedStyles, directStyle
    )

    -- Calculate styles for children
    for _, child in ipairs(component.children) do
        child.parent = component
        self:computeStyles(child)
    end
end

function StyleSystem:getInheritableStyles(styles)

end

---@param ... table
function StyleSystem:mergeStyles(...)
    local merge = {}

    return merge
end

---@param component DLux.Primitives.Component
function StyleSystem:handleEvents(component)
    local mouseX, mouseY = love.mouse.getPosition()
    local bounds = component.computedStyle.bounds

    -- Verify :hover
    if self:isPointInBounds(mouseX, mouseY, bounds) then
        component.states.hover = true
        self:applyEventStyle(component, 'hover')
    else
        component.states.hover = false
    end

    -- Verificar :active (mouse presionado)
    if love.mouse.isDown(1) and component.states.hover then
        component.states.active = true
        self:applyEventStyle(component, 'active')
    else
        component.states.active = false
    end
end

---@param component DLux.Primitives.Component
---@param event DLux.Primitives.StyleEvent
function StyleSystem:applyEventStyle(component, event)
    local eventStyle = component.props.eventStyle or {}
    local classStyles = eventStyle[event] or {}

    component.currentStyle = self:mergeStyles(
        component.computedStyle,
        classStyles
    )
end

---@param mx number
---@param my number
---@param component DLux.Primitives.Component
function StyleSystem:isPointInBounds(mx, my, component)
    local style = component.currentStyle
    local bounds = {
        x = style.x or 0,
        y = style.y or 0,
        w = style.w or 0,
        h = style.h or 0
    }

    -- Considerar márgenes y padding en la zona clickeable
    local clickableBounds = {
        x = bounds.x - (style.margin and style.margin[1] or 0),
        y = bounds.y - (style.margin and style.margin[2] or 0),
        w = bounds.w + (style.margin and style.margin[1] or 0),
        h = bounds.h + (style.margin and style.margin[2] or 0)
    }

    return mx >= clickableBounds.x and
        mx <= clickableBounds.x + clickableBounds.w and
        my >= clickableBounds.y and
        my <= clickableBounds.y + clickableBounds.h
end

---@param component DLux.Primitives.Component
function StyleSystem:renderComponent(component)
    -- Aplicar transformaciones y estilos actuales
    love.graphics.setColor(component.currentStyle.bgColor or { 1, 1, 1, 1 })

    local l = component.yoga.layout

    -- Renderizar según el tipo
    if component.type == 'pressable' or component.type == 'container' then
        love.graphics.rectangle(
            'fill',
            l:getLeft(),
            l:getTop(),
            l:getWidth(),
            l:getHeight(),
            component.currentStyle.borderRadius[1],
            component.currentStyle.borderRadius[2]
        )
    end

    -- Renderizar hijos recursivamente
    for _, child in ipairs(component.children) do
        self:renderComponent(child)
    end
end

---@param dt number
function StyleSystem:update(dt)
    for _, component in ipairs(self.components) do
        self:handleEvents(component)
        self:updateComponentLayout(component)
    end
end

function StyleSystem:draw()
    for _, component in ipairs(self.components) do
        self:renderComponent(component)
    end
end

return StyleSystem
