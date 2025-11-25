--------------------------------------------------------------------
-- StyleSystem - CSS inspired
--------------------------------------------------------------------

---@alias DLux.Primitives.StyleEvent
---| "hover"
---| "focus"
---| "active"
---| "disabled"


--- These properties exists in the Yoga node
---@class DLux.Primitives.YogaStyling
---@field x? number
---@field y? number
---@field width? number
---@field height? number
---@field padding? table<number, number> # x/y
---@field margin? table<number, number> # x/y
---@field flexGrow? number
---@field flexDir? "row" | "row-reverse" | "column" | "column-reverse"
---@field flexJustify?  "start" | "center" | "end" | "between" | "around" | "evenly"
---@field flexAlign? "auto" | "stretch" | "start" | "end" | "baseline" | "around" | "between" | "evenly"
---@field selfAlign? "start" | "end"
---@field borderRadius? table<number, number> # x/y
---@field textAlign? "center"|"justify"|"left"|"right"

--- Extra properties that not affect yoga
---@class DLux.Primitives.LoveStyling
---@field textColor? table<number, number, number, number>
---@field fontSize? number
---@field font? love.Font
---@field backgroundColor? table<number, number, number, number>
---@field borderColor? table<number, number, number, number>
---@field borderWidth? number
---@field debugOutline? boolean # Default `false`

---@class DLux.Primitives.MergedStyling: DLux.Primitives.YogaStyling, DLux.Primitives.LoveStyling
