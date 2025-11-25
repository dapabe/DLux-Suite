local Element = require(string.gsub(..., "%Form$", "Element"))




---@class Form: Element
---@field fields table<string, FieldElement>
---@field validators table<string, fun(value: any): boolean, nil | string[]>
---@field submitHandler function
---@field currentFocus FieldElement | nil
local Form = setmetatable({}, Element)
Form.__index = Form

function Form:new()
    ---@class Form
    local instance = Element:new()
    setmetatable(instance, Form)

    instance.fields = {}
    instance.values = {}
    instance.validators = {}
    instance.submitHandlers = {}
    instance.currentFocus = nil

    return instance
end

---@param name string
---@param fieldElement FieldElement
---@param validator fun(value: any): boolean, nil | string[]
---@return Form
function Form:addField(name, fieldElement, validator)
    self.fields[name] = fieldElement
    self.validators[name] = validator
    self:addChild(fieldElement)

    -- Configurar eventos de focus
    if fieldElement.onFocus then
        fieldElement:onFocus(function()
            self.currentFocus = fieldElement
            self:emit("fieldFocus", name, fieldElement)
        end)
    end

    -- Configurar eventos de cambio
    if fieldElement.onChange then
        fieldElement:onChange(function(value)
            self.values[name] = value
            self:emit("fieldChange", name, value)
            self:validateField(name, value)
        end)
    end

    return self
end

function Form:validateField(name, value)
    local validator = self.validators[name]
    local isValid = true
    local errors = nil

    if validator then
        isValid, errors = validator(value)
    end

    local field = self.fields[name]
    if field then
        field:setValid(isValid)
        if not isValid then
            field:setError(errors)
        end
    end

    self:emit("fieldValidate", name, isValid, errors)
    return isValid
end

function Form:validateAll()
    local allValid = true
    local errors = {}

    for name, value in pairs(self.values) do
        local isValid = self:validateField(name, value)
        if not isValid then
            allValid = false
            errors[name] = self.fields[name].errors or {}
        end
    end

    return allValid, errors
end

function Form:getValues()
    return self.values
end

function Form:setValues(values)
    for name, value in pairs(values) do
        if self.fields[name] and self.fields[name].setValue then
            self.fields[name]:setValue(value)
            self.values[name] = value
        end
    end
end

function Form:reset()
    self.values = {}
    for name, field in pairs(self.fields) do
        if field.reset then
            field:reset()
        end
    end
    self:emit("formReset")
end

function Form:onSubmit(handler)
    -- table.insert(self.submitHandlers, handler)
    self.submitHandler = handler
    return self
end

function Form:submit()
    local allValid, errors = self:validateAll()

    if allValid then
        -- for _, handler in ipairs(self.submitHandlers) do
        --     handler(self.values)
        -- end
        self:submitHandler()
        self:emit("submit", self.values)
    else
        self:emit("submitError", errors)
    end

    return allValid, errors
end

function Form:focusNextField()
    local fieldNames = {}
    for name in pairs(self.fields) do
        table.insert(fieldNames, name)
    end
    table.sort(fieldNames)

    local currentIndex = nil
    if self.currentFocus then
        for i, name in ipairs(fieldNames) do
            if self.fields[name] == self.currentFocus then
                currentIndex = i
                break
            end
        end
    end

    local nextIndex = (currentIndex or 0) + 1
    if nextIndex > #fieldNames then
        nextIndex = 1
    end

    local nextField = self.fields[fieldNames[nextIndex]]
    if nextField and nextField.focus then
        nextField:focus()
    end
end

return Form
