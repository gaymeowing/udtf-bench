--!strict
-- creates singletons that are never reused
type function f()
    for i = 1, 400000 do
        local _ = types.singleton("k" .. i)
    end
    return types.number
end
local _: f<> = 1
