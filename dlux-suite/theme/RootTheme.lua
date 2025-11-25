local RootTheme = {
    primaryColor = { 0.2, 0.4, 0.8, 1 },
    secondaryColor = { 0.9, 0.9, 0.9, 1 },
    font = love.graphics.newFont(12),
    spacing = 10,
    borderRadius = 5,

    -- Estilos base para componentes
    button = {
        backgroundColor = { 0.2, 0.4, 0.8, 1 },
        textColor = { 1, 1, 1, 1 },
        padding = { 10, 5 }
    },

    container = {
        backgroundColor = { 1, 1, 1, 0 },
        margin = { 0, 0 }
    }
}

return RootTheme
