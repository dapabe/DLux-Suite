local DLux = require("dlux-suite")


local ROOT = DLux.UInputManager:getInstance()

function love.load()
    local screen = DLux.GUI.UIContent:new() --[[@as UIContent]]
    screen:setSize(love.graphics.getWidth(), love.graphics.getHeight())
    ROOT.rootCtrl.coreContainer:addChild(screen)


    local btn = DLux.GUI.UIButton:new() --[[@as UIButton]]
    btn.font = love.graphics.newFont("dlux-suite/components/font/visat.ttf", theme.button.fontSize)
    btn.textDrawable = love.graphics.newText(btn.font, btn.text)
    btn:setPos(200, 200)
    btn:setSize(100, 40)
    btn:setText("COsas")
    btn.events:on(UI_CLICK,
        function()
            print("aa")
            btn:setText("changed")
        end, btn
    )
    screen:addChild(btn)


    printTable(ROOT.rootCtrl.coreContainer:getChildren())
end

function love.update(dt)
    ROOT:update(dt)
end

function love.draw()
    ROOT:draw()
end

function love.mousemoved(x, y, dx, dy)
    ROOT:mouseMove(x, y, dx, dy)
end

function love.mousepressed(x, y, button, isTouch)
    ROOT:mouseDown(x, y, button, isTouch)
end

function love.mousereleased(x, y, button, isTouch)
    ROOT:mouseUp(x, y, button, isTouch)
end

function love.keypressed(key, scancode, isrepeat)
    ROOT:keyDown(key, scancode, isrepeat)
end

function love.keyreleased(key)
    ROOT:keyUp(key)
end

function love.wheelmoved(x, y)
    ROOT:wheelMove(x, y)
end

function love.textinput(text)
    ROOT:textInput(text)
end
