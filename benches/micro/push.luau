--!strict
-- pushType heavy: millions of getter pushes and singleton constructions
type function bench(t)
    local n = 0
    local key = types.singleton("p3")
    for i = 1, 200000 do
        for k, v in t:properties() do
            n += 1
        end
        local p = t:readproperty(key)
        local u = types.singleton(true)
        local v = types.singleton(nil)
    end
    error(`ran {n}`)
end
type Big = { p0: number, p1: string, p2: boolean, p3: true, p4: false, p5: any, p6: unknown, p7: never, p8: { x: number }, p9: buffer }
type T = bench<Big>
local x: T = 1
