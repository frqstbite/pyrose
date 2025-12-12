local components = require "@pyrose/Components"

export type Pyrose = {
    Components: typeof(components)
}

return table.freeze {
    Components = components,
} :: Pyrose