require("dlux-suite")
local View = require("dlux-suite.other.View")
local Text = require("dlux-suite.other.Text")
local Button = require("dlux-suite.other.Button")
local Form = require("dlux-suite.other.Form")
local InputManager = require("dlux-suite.other.InputManager")

---@type InputManager
local inputManager
---@type View
local root


function love.load()
    -- Crear nodo raíz
    root = View:new()
    root:applyStyle({
        bgColor = { 1, 1, 1, 1 }
    })
    local lform = Form:new()
    -- Crear componentes
    -- local title = Text:new({
    --     -- width = 100,
    --     -- height = 100,
    --     margin = { bottom = 20 }
    -- }, "Mi UI Love2D", {
    --     color = { 1, 1, 1, 1 },
    --     textAlign = "center",
    --     font = love.graphics.newFont(12)
    -- })

    -- local button = Button:new({
    --     width = 100,
    --     height = 50,
    --     alignSelf = Yoga.Enums.Align.Center,
    --     margin = { bottom = 10 }
    -- }, {
    --     backgroundColor = { 0.3, 0.6, 0.9, 1 },
    --     borderColor = { 1, 1, 1, 1 },
    --     borderWidth = 2,
    --     pressed = {
    --         backgroundColor = { 0.2, 0.5, 0.8, 1 }
    --     },
    --     hovered = {
    --         backgroundColor = { 0.4, 0.7, 1.0, 1 }
    --     }
    -- }, function()
    --     print("¡Botón presionado!")
    -- end)

    -- Construir la jerarquía
    button:addChild(title)
    root:addChild(button)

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
