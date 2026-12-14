-- Times workloads under several luau-lsp configurations, interleaving runs so drift hits every config equally.
--
-- usage: lute run bench.luau [-n runs] [-w "workload ..."] [-m] [name=[binary][,luau-lsp args] ...]
--   e.g. lute run bench.luau off=,--flag:LuauUdtfUseSolverTypes=false on=
--        lute run bench.luau base=,--flag:LuauUdtfUseSolverTypes=true variant=/path/to/luau-lsp,--flag:LuauUdtfUseSolverTypes=true
--
-- Without configs it compares the upstream, reuse and actual types builds from setup.luau. The binary defaults to the luau-lsp
-- submodule's build, and every Luau flag is enabled unless an argument says otherwise.
-- workloads: hydrate styling utilities, plus any benches/micro/<name>.luau (default: all of them)
-- prints user time min/median in seconds and median peak RSS in MB per workload and config, as a markdown table with -m
local fs = require("@std/fs")
local path = require("@std/path")
local process = require("@std/process")
local system = require("@std/system")

local HERE = path.dirname(path.format(path.resolve(process.args[1])))
local W = `{HERE}/work`
local DEFAULT_BIN = `{HERE}/extern/luau-lsp/build/luau-lsp`
local ROBLOX_DEFS = `{HERE}/extern/luau-lsp/scripts/globalTypes.d.luau`

local runs = 5
local workloads: { string } = {}
local markdown = false
local configs: { string } = {}

local index = 2
while index <= #process.args do
	local arg = process.args[index]

	if arg == "-n" then
		runs = assert(tonumber(process.args[index + 1]), "expected a number of runs after -n")
		index += 2
	elseif arg == "-w" then
		for _, workload in string.split(assert(process.args[index + 1], "expected workloads after -w"), " ") do
			if workload ~= "" then
				table.insert(workloads, workload)
			end
		end
		index += 2
	elseif arg == "-m" then
		markdown = true
		index += 1
	elseif string.sub(arg, 1, 1) == "-" then
		error(`unknown option {arg}`)
	else
		table.insert(configs, arg)
		index += 1
	end
end

if #workloads == 0 then
	workloads = { "hydrate", "styling", "utilities" }

	local micro = {}
	for _, entry in fs.listDirectory(`{HERE}/benches/micro`) do
		if string.sub(entry.name, -5) == ".luau" then
			table.insert(micro, string.sub(entry.name, 1, -6))
		end
	end

	table.sort(micro)
	table.move(micro, 1, #micro, #workloads + 1, workloads)
end

if #configs == 0 then
	configs = {
		`upstream={W}/lsp-upstream/build/luau-lsp`,
		`reuse={W}/lsp-reuse/build/luau-lsp,--flag:LuauUdtfReuseTypeUserdatas=true`,
		"actual types=,--flag:LuauUdtfUseSolverTypes=true",
	}
end

type Config = {
	name: string,
	bin: string,
	args: { string },
}

local parsed: { Config } = {}

for _, config in configs do
	local name, rest = string.match(config, "^([^=]*)=(.*)$")
	assert(name and rest, `expected name=[binary][,luau-lsp args], but got {config}`)

	local parts = string.split(rest, ",")
	local bin = if parts[1] == "" then DEFAULT_BIN else path.format(path.resolve(parts[1]))
	table.insert(parsed, { name = name, bin = bin, args = { table.unpack(parts, 2) } })
end

local timing = `{path.format(system.tmpdir())}/udtf-bench-timing`

-- macOS has BSD time, which reports peak RSS in bytes, and Linux has GNU time, which reports it in KB
local function measure(args: { string }, cwd: string): (number, number)
	local timeArgs = if system.macos then { "/usr/bin/time", "-l", "-o", timing } else { "/usr/bin/time", "-v", "-o", timing }
	table.move(args, 1, #args, #timeArgs + 1, timeArgs)
	process.run(timeArgs, { cwd = cwd, stdio = "none" })

	local report = fs.readFileToString(timing)

	if system.macos then
		local user = string.match(report, "([%d%.]+) user")
		local rss = string.match(report, "(%d+)%s+maximum resident set size")
		return assert(tonumber(user)), assert(tonumber(rss)) / 1048576
	else
		local user = string.match(report, "User time %(seconds%): ([%d%.]+)")
		local rss = string.match(report, "Maximum resident set size %(kbytes%): (%d+)")
		return assert(tonumber(user)), assert(tonumber(rss)) / 1024
	end
end

local function median(values: { number }): number
	local sorted = table.clone(values)
	table.sort(sorted)
	return sorted[(#sorted + 1) // 2]
end

local function minimum(values: { number }): number
	return math.min(table.unpack(values))
end

if markdown then
	print("| Workload | Config | Min time (s) | Median time (s) | Median peak RSS (MB) |")
	print("|---|---|---|---|---|")
end

local roblox = { "--platform=roblox", `--definitions=@roblox={ROBLOX_DEFS}` }

for _, workload in workloads do
	local dir, target, platform

	if workload == "hydrate" then
		dir, target, platform = `{W}/fluid`, "bench/hydrate", roblox
	elseif workload == "styling" then
		dir, target, platform = `{W}/fluid`, "bench/styling", roblox
	elseif workload == "utilities" then
		dir, target, platform = `{W}/utilities`, ".", { "--platform=standard" }
	else
		dir, target, platform = `{HERE}/benches/micro`, `{workload}.luau`, { "--platform=standard" }
	end

	local times: { { number } } = {}
	local memories: { { number } } = {}

	for c in parsed do
		times[c] = {}
		memories[c] = {}
	end

	for _ = 1, runs do
		for c, config in parsed do
			local args = { config.bin, "analyze" }
			table.move(platform, 1, #platform, #args + 1, args)
			table.move(config.args, 1, #config.args, #args + 1, args)
			table.insert(args, target)

			local time, memory = measure(args, dir)
			table.insert(times[c], time)
			table.insert(memories[c], memory)
		end
	end

	for c, config in parsed do
		local timeMin, timeMedian, memoryMedian = minimum(times[c]), median(times[c]), median(memories[c])

		if markdown then
			print(string.format("| %s | %s | %.2f | %.2f | %.1f |", workload, config.name, timeMin, timeMedian, memoryMedian))
		else
			print(
				string.format(
					"%-18s %-14s time min %6.2f med %6.2f   rss med %7.1f MB",
					workload,
					config.name,
					timeMin,
					timeMedian,
					memoryMedian
				)
			)
		end
	end
end

fs.remove(timing)
