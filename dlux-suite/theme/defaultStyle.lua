local DEFAULT_COLOR = { 0, 0, 0, 1 }

---@type DLux.Primitives.MergedStyling
local defaultStyle = {
    x = 0,
    y = 0,
    width = 0,
    height = 0,
    bgColor = DEFAULT_COLOR,
    borderWidth = 0,
    borderColor = DEFAULT_COLOR,
    borderRadius = { 0, 0 },
    flexGrow = 0,
    flexDir = "row",
    flexAlign = "start",
    flexJustify = "start",
    selfAlign = "start",
    fontSize = 8,
    margin = { 0, 0 },
    padding = { 0, 0 },
    textAlign = "left",
    textColor = DEFAULT_COLOR,

    debugOutline = false
}

return defaultStyle
