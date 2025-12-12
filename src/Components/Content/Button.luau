local Fusion = require "@pkg/Fusion"
local Children = Fusion.Children

local Component
local InteractionOverlay = require "@pyrose/Components/Content/InteractionOverlay"

type UsedAs<T> = Fusion.UsedAs<T>
export type Size = "small" | "medium" | "large"
export type Props = {
    Disabled: UsedAs<boolean>?,
    Inactive: UsedAs<boolean>?,
    LeadingVisual: UsedAs<Instance?>?,
    Size: UsedAs<Size>?,
    Text: string?,
    TrailingVisual: Fusion.UsedAs<Instance?>?,
}

return function(scope: Fusion.Scope<any>, props: Props)
    local interactionState: Fusion.Value<InteractionOverlay.InteractionState?> = Fusion.Value(scope, nil)

    return Fusion.New(scope, "TextButton") {
        [Children] = {
            InteractionOverlay(scope, {
                State = interactionState,
            })
        }
    }
end