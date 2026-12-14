--!strict
type function unions_repeated()
    for i = 1, 100000 do
        local s = types.singleton("k" .. (i % 50))
        local _ = types.unionof(s, types.number, types.string)
        local _ = types.optional(s)
        local _ = types.negationof(s)
    end
    return types.number
end
type A = unions_repeated<>
local _a: A = 1
