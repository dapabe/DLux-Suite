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
---@field w? number
---@field h? number
---@field padding? table<number, number> # x/y
---@field margin? table<number, number> # x/y
---@field flexGrow? number
---@field flexDir? "row" | "row-reverse" | "column" | "column-reverse"
---@field flexJustify?  "start" | "center" | "end" | "between" | "around" | "evenly"
---@field flexAlign? "auto" | "stretch" | "start" | "end" | "baseline" | "around" | "between" | "evenly"
---@field borderRadius? table<number, number> # x/y

--- Extra properties that not affect yoga
---@class DLux.Primitives.LoveStyling
---@field textColor? table<number, number, number, number>
---@field bgColor? table<number, number, number, number>
---@field borderColor? table<number, number, number, number>
---@field debugOutline? boolean # Default `false`

---@class DLux.Primitives.MergedStyling: DLux.Primitives.YogaStyling, DLux.Primitives.LoveStyling

--------------------------------------------------------------------
-- Component
--------------------------------------------------------------------

---@class DLux.Primitives.ComponentProps
---@field style? DLux.Primitives.MergedStyling
---@field eventStyle? table<DLux.Primitives.StyleEvent, DLux.Primitives.MergedStyling>

---@class DLux.Primitives.Component
---@field type string
---@field states table<DLux.Primitives.StyleEvent, boolean>
---@field props DLux.Primitives.ComponentProps
---@field yoga luyoga.Node
--- Don't use the YogaStyling properties from this, use component.yoga.
---@field currentStyle DLux.Primitives.MergedStyling
---@field parent DLux.Primitives.Component | nil
---@field children DLux.Primitives.Component[]
