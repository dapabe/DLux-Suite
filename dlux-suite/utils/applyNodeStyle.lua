local Yoga = require("luyoga")

local FLEX_DIR_MAP = {
    column = Yoga.Enums.FlexDirection.Column,
    ["column-reverse"] = Yoga.Enums.FlexDirection.ColumnReverse,
    row = Yoga.Enums.FlexDirection.Row,
    ["row-reverse"] = Yoga.Enums.FlexDirection.RowReverse
}

local FLEX_JUSTIFY_MAP = {
    start   = Yoga.Enums.Justify.FlexStart,
    center  = Yoga.Enums.Justify.Center,
    ["end"] = Yoga.Enums.Justify.FlexEnd,
    between = Yoga.Enums.Justify.SpaceBetween,
    around  = Yoga.Enums.Justify.SpaceAround,
    evenly  = Yoga.Enums.Justify.SpaceEvenly
}

local OVERFLOW_MAP = {
    hidden = Yoga.Enums.Overflow.Hidden,
    scroll = Yoga.Enums.Overflow.Scroll,
    visible = Yoga.Enums.Overflow.Visible
}

local ALIGN_MAP = {
    auto = Yoga.Enums.Align.Auto,
    stretch = Yoga.Enums.Align.Stretch,
    start = Yoga.Enums.Align.FlexStart,
    ["end"] = Yoga.Enums.Align.FlexEnd,
    between = Yoga.Enums.Align.SpaceBetween,
    around = Yoga.Enums.Align.SpaceAround,
    evenly = Yoga.Enums.Align.SpaceEvenly,
    baseline = Yoga.Enums.Align.Baseline
}

local POSITION_MAP = {
    absolute = Yoga.Enums.PositionType.Absolute,
    relative = Yoga.Enums.PositionType.Relative,
    static = Yoga.Enums.PositionType.Static
}

local DIRECTION_MAP = {
    inherit = Yoga.Enums.Direction.Inherit,
    LTR = Yoga.Enums.Direction.LTR,
    RTL = Yoga.Enums.Direction.RTL
}

---@alias YOGA_STYLE_KEY "position" | "width" | "height" | "flexGrow" | "flexShrink" | "selfAlign"
---| "flexJustify" | "flexDir" | "overflow" | "padding" | "margin" | "borderRadius" | "direction"

---@type table<string, fun(s: luyoga.Style, v: any)>
local STYLE_MAP = {
    position = function(s, v) s:setDisplay(POSITION_MAP[v]) end,
    direction = function(s, v) s:setDirection(DIRECTION_MAP[v]) end,
    width = function(s, v) s:setWidth(v) end,
    height = function(s, v) s:setHeight(v) end,
    flexGrow = function(s, v) s:setFlexGrow(v) end,
    flexShrink = function(s, v) s:setFlexShrink(v) end,
    selfAlign = function(s, v) s:setAlignSelf(ALIGN_MAP[v]) end,
    flexJustify = function(s, v) s:setJustifyContent(FLEX_JUSTIFY_MAP[v]) end,
    flexDir = function(s, v) s:setFlexDirection(FLEX_DIR_MAP[v]) end,
    overflow = function(s, v) s:setOverflow(OVERFLOW_MAP[v]) end,
    padding = function(s, v)
        s:setPadding(Yoga.Enums.Edge.Horizontal, v[1] or 0)
        s:setPadding(Yoga.Enums.Edge.Vertical, v[2] or 0)
    end,
    margin = function(s, v)
        s:setMargin(Yoga.Enums.Edge.Horizontal, v[1] or 0)
        s:setMargin(Yoga.Enums.Edge.Vertical, v[2] or 0)
    end,
    borderRadius = function(s, v)
        s:setBorder(Yoga.Enums.Edge.Horizontal, v[1] or 0)
        s:setBorder(Yoga.Enums.Edge.Vertical, v[2] or 0)
    end,
}

---@param style luyoga.Style
---@param props DLux.Primitives.YogaStyling
local function applyNodeProps(style, props)
    local needsRecalc = false
    for k, v in pairs(props) do
        local setter = STYLE_MAP[k]
        if setter then
            setter(style, v)
            needsRecalc = true
        end
    end
    return needsRecalc
end

return applyNodeProps
