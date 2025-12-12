local Fusion = require "@pkg/Fusion"

return {
    fusion = Fusion,
    description = "Blankslate is used as placeholder to tell users why content is missing.",
    controls = {
        
    },
    story = function(props)
        local scope = Fusion:scoped()

        return function()
            Fusion.doCleanup(scope)
        end
    end,
}