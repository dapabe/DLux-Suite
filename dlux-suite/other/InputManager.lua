---@class InputManager
---@field root Element
---@field focusedComponent Element
---@field hoveredComponent Element
---@field pressedComponent Element
local InputManager = {}
InputManager.__index = InputManager

function InputManager:new(rootNode)
    local instance = setmetatable({
        root = rootNode,
        focusedComponent = nil,
        hoveredComponent = nil,
        pressedComponent = nil
    }, self)

    instance:setupCallbacks()
    return instance
end

function InputManager:setupCallbacks()
    love.mousepressed = function(x, y, button, istouch, presses)
        self:onMousePressed(x, y, button, istouch, presses)
    end

    love.mousereleased = function(x, y, button, istouch, presses)
        self:onMouseReleased(x, y, button, istouch, presses)
    end

    love.mousemoved = function(x, y, dx, dy, istouch)
        self:onMouseMoved(x, y, dx, dy, istouch)
    end

    love.keypressed = function(key, scancode, isrepeat)
        self:onKeyPressed(key, scancode, isrepeat)
    end

    love.textinput = function(text)
        self:onTextInput(text)
    end
end

function InputManager:onMousePressed(x, y, button, istouch, presses)
    if button == 1 then -- Left click
        self.pressedComponent = self:findComponentAt(x, y, self.root)
        if self.pressedComponent and self.pressedComponent.handlePress then
            self.pressedComponent:handlePress(x, y)
        end
    end
end

function InputManager:onMouseReleased(x, y, button, istouch, presses)
    if button == 1 and self.pressedComponent then -- Left release
        if self.pressedComponent.handleRelease then
            self.pressedComponent:handleRelease(x, y)
        end
        self.pressedComponent = nil
    end
end

function InputManager:onMouseMoved(x, y, dx, dy, istouch)
    local hovered = self:findComponentAt(x, y, self.root)

    -- Manejar cambio de hover
    if hovered ~= self.hoveredComponent then
        if self.hoveredComponent and self.hoveredComponent.handleHoverEnd then
            self.hoveredComponent:handleHoverEnd()
        end

        self.hoveredComponent = hovered

        if self.hoveredComponent and self.hoveredComponent.handleHoverStart then
            self.hoveredComponent:handleHoverStart()
        end
    end
end

function InputManager:onKeyPressed(key, scancode, isrepeat)
    if self.focusedComponent and self.focusedComponent.handleKeyPress then
        self.focusedComponent:handleKeyPress(key, scancode, isrepeat)
    end
end

function InputManager:onTextInput(text)
    if self.focusedComponent and self.focusedComponent.handleTextInput then
        self.focusedComponent:handleTextInput(text)
    end
end

function InputManager:findComponentAt(x, y, component)
    -- Verificar si el componente actual contiene el punto
    if component.containsPoint and component:containsPoint(x, y) then
        -- Buscar recursivamente en los hijos (de último a primero para overlays)
        for i = #component.children, 1, -1 do
            local child = component.children[i]
            local found = self:findComponentAt(x, y, child)
            if found then
                return found
            end
        end
        return component
    end

    return nil
end

function InputManager:setFocus(component)
    if self.focusedComponent and self.focusedComponent.handleBlur then
        self.focusedComponent:handleBlur()
    end

    self.focusedComponent = component

    if self.focusedComponent and self.focusedComponent.handleFocus then
        self.focusedComponent:handleFocus()
    end
end

function InputManager:update(dt)
    -- Actualizar estados de animación o transiciones
    self:updateComponent(self.root, dt)
end

function InputManager:updateComponent(component, dt)
    if component.update then
        component:update(dt)
    end

    for _, child in ipairs(component.children) do
        self:updateComponent(child, dt)
    end
end

function InputManager:draw()
    self:drawComponent(self.root)
end

function InputManager:drawComponent(component)
    if component.draw then
        component:draw()
    end

    for _, child in ipairs(component.children) do
        self:drawComponent(child)
    end
end

return InputManager
