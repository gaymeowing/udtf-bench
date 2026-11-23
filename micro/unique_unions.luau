--!strict
-- creates unions that are never reused
type function f()
    local t = {}
    for i = 1, 400 do t[i] = types.newtable() end
    for i = 1, 400000 do
        local _ = types.unionof(t[i % 400 + 1], t[(i // 400) % 400 + 1], types.number)
    end
    return types.number
end
local _: f<> = 1
