require("dlux-suite")
local View = require("dlux-suite.other.View")
local Text = require("dlux-suite.other.Text")
local Button = require("dlux-suite.other.Button")
local Form = require("dlux-suite.other.Form")
local TextField = require("dlux-suite.other.TextField")
local InputManager = require("dlux-suite.other.InputManager")

---@type InputManager
local inputManager
---@type View
local root


function love.load()
    -- Crear nodo raíz
    root = View:new()
    root:applyStyle({
        width = love.graphics.getWidth(),
        height = love.graphics.getHeight(),
        background = { 1, 1, 1, 1 }
    })
    local lform = Form:new()

    local txtf = TextField:new("asdasd")
    txtf:applyStyle({ width = 100, height = 100, backgroundColor = { 0, 0, 0, 1 }, textAlign = "left", textColor = { 1, 1, 1, 1 } })

    local txt = Text:new("otro")

    -- button:addChild(title)
    root:addChild(txtf)
    root:addChild(txt)

    -- Calcular layout
    root.node:calculateLayout(nil, nil, Yoga.Enums.Direction.LTR)

    -- Crear input manager
    inputManager = InputManager:new(root)
end

function love.update(dt)
    if inputManager then
        inputManager:update(dt)
    end
end

function love.draw()
    if inputManager then
        inputManager:draw()
    end
end

function love.resize(w, h)
    if root then
        root.node:calculateLayout(w, h, Yoga.Enums.Direction.LTR)
    end
end
