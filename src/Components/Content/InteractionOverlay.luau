local Fusion = require "@pkg/Fusion"
local peek = Fusion.peek

type UsedAs<T> = Fusion.UsedAs<T>
export type InteractionState = "hover" | "focus" | "press" | "drag"
export type Props = {
    State: UsedAs<InteractionState?>,
}

local function isInteractionState(value: unknown): boolean
    return value == "hover" or value == "focus" or value == "press" or value == "drag"
end

return function(scope: Fusion.Scope<any>, props: Props)
    props = props or {}

    assert(isInteractionState(peek(props.State)) or peek(props.State) == nil, "Invalid InteractionState provided to InteractionOverlay")
    
    local 

    return Fusion.New(scope, "Frame") {
        Active = false,
        Size = UDim2.fromScale(1, 1),
        BackgroundColor3 = Color3.new(),
        BackgroundTransparency = Fusion.Computed(scope, function()
            local state = peek(props.State)
            return if state then 0.5 else 1
        end),
    }
end