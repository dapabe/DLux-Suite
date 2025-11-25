package.path = package.path .. ";./dlux-suite/libs/?.lua;./dlux-suite/libs/?/init.lua;./dlux-suite/utils/?.lua"
package.cpath = package.cpath .. ";./dlux-suite/libs/?.so;./dlux-suite/libs/?.dll"


_G.Yoga = require("luyoga")

-- _G.class = require("log30")
-- _G.CommonClass = require("dlux-suite.utils.CommonClass")

-- require("dlux-suite.components.primitives.UIDefine")

-- _G.utf8 = require "utf8"
-- _G.point = require "dlux-suite.utils.utils"

-- _G.theme = require "dlux-suite.components.UITheme"


-- _G.UIEvent = require "dlux-suite.components.primitives.UIEvent"
-- _G.UIControl = require "dlux-suite.components.primitives.UIControl"
-- _G.UIRoot = require "dlux-suite.components.primitives.UIRoot"
-- _G.UIManager = require "dlux-suite.components.primitives.UIManager"


local formatting
_G.printTable = function(tbl, indent)
    if not indent then indent = 1 end
    for k, v in pairs(tbl) do
        formatting = string.rep("  ", indent) .. k .. ": "
        if type(v) == "table" then
            if #v > 0 then
                print(formatting .. "{")
                printTable(v, indent + 1)
                print(formatting.rep("  ", indent) .. "}")
            else
                print(formatting .. "{}")
            end
        elseif type(v) == 'boolean' then
            print(formatting .. tostring(v))
        elseif type(v) == "string" then
            print(formatting .. '"' .. v .. '"')
        elseif type(v) == "number" then
            print(formatting .. v)
        else
            print(formatting .. ("<%s>"):format(type(v)))
        end
    end
end



-- return {
--     UInputManager = UIManager,
--     UIRoot = UIRoot,
--     GUI = {
--         UIButton = require "dlux-suite.components.base.UIButton",
--         UILabel = require "dlux-suite.components.base.UILabel",
--         UIImage = require "dlux-suite.components.base.UIImage",
--         UIScrollBar = require "dlux-suite.components.base.UIScrollBar",
--         UIContent = require "dlux-suite.components.base.UIContent",
--         UICheckBox = require "dlux-suite.components.base.UICheckBox",
--         UIProgressBar = require "dlux-suite.components.base.UIProgressBar",
--         UIEditText = require "dlux-suite.components.base.UIEditText",
--     }
-- }
