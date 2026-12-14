--!strict
-- getter heavy: iterates props and reads a property of a signal like table
type function bench(t)
    local n = 0
    for i = 1, 20000 do
        for k, v in t:properties() do
            n += 1
        end
        local s = types.singleton("Connect")
        local f = t:readproperty(s)
        if f then f:parameters() end
    end
    error(`ran {n}`)
end
type Signal = { Connect: (number, string) -> (), Fire: (number) -> (), Wait: () -> number, a: number, b: string, c: boolean, d: { x: number } }
type T = bench<Signal>
local x: T = 1
