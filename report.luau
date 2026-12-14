-- Prints the section of the README for the results bench.luau printed on this machine, along with the machine, compiler and commits
-- they were run with. Each machine the benchmarks run on makes its own section, which update_readme.luau puts in the README.
--
-- usage: lute run report.luau results.md > section.md
local fs = require("@std/fs")
local path = require("@std/path")
local process = require("@std/process")
local platform = require("@std/system")
local system = require("@lute/system")
local builds = require("./builds")

local HERE = path.dirname(path.format(path.resolve(process.args[1])))

local results = string.gsub(fs.readFileToString((assert(process.args[2], "expected the path of the results"))), "%s+$", "")

-- Returns the first line a command prints, or nil if it fails
local function output(args: { string }): string?
	local result = process.run(args)
	return if result.ok then string.match(result.stdout, "^[^\n]*") else nil
end

local function revision(repository: string): string
	return assert(output({ "git", "-C", `{HERE}/{repository}`, "rev-parse", "HEAD" }), `can't find the commit of {repository}`)
end

-- Links to the branch or tag a commit is from, and to the commit
local function link(source: builds.Source, commit: string): string
	local url = `https://github.com/{source.repository}`
	return `[{source.ref}]({url}/tree/{source.ref}) at [\`{string.sub(commit, 1, 8)}\`]({url}/commit/{commit})`
end

local function operatingSystem(): string
	if platform.macos then
		local version = output({ "sw_vers", "-productVersion" })
		return if version then `macOS {version}` else "macOS"
	end

	if platform.linux and fs.exists("/etc/os-release") then
		local name = string.match(fs.readFileToString("/etc/os-release"), 'PRETTY_NAME="([^"]*)"')
		if name then
			return name
		end
	end

	return system.os
end

-- Names of the compilers CMake detects, by the id it gives them
local COMPILER_NAMES = { AppleClang = "Apple Clang", Clang = "Clang", GNU = "GCC", MSVC = "MSVC" }

-- Returns the compiler CMake built actual types with, as c++ --version names itself after the c++ command on Linux instead of GCC
local function compiler(): string
	local cmakeFiles = `{HERE}/extern/luau-lsp/build/CMakeFiles`

	if fs.exists(cmakeFiles) then
		for _, entry in fs.listDirectory(cmakeFiles) do
			local file = `{cmakeFiles}/{entry.name}/CMakeCXXCompiler.cmake`

			if fs.exists(file) then
				local contents = fs.readFileToString(file)
				local id = string.match(contents, 'set%(CMAKE_CXX_COMPILER_ID "([^"]*)"%)')
				local version = string.match(contents, 'set%(CMAKE_CXX_COMPILER_VERSION "([^"]*)"%)')

				if id and version then
					return `{COMPILER_NAMES[id] or id} {version}`
				end
			end
		end
	end

	return output({ "c++", "--version" }) or "unknown"
end

local cpus = system.cpus()
local cpu = if #cpus > 0 then `{cpus[1].model}, {#cpus} logical cores` else `{system.threadCount()} logical cores`

-- lute documents the total as bytes, but reports MiB
local memory = system.totalMemory()
local gigabytes = math.round(if memory >= 2 ^ 30 then memory / 2 ^ 30 else memory / 1024)

local osName = operatingSystem()
local lines = {
	`### {osName}`,
	"",
	results,
	"",
	`Ran with:`,
	"",
	`- **OS**: {osName} ({system.arch})`,
	`- **CPU**: {cpu}`,
	`- **Memory**: {gigabytes} GB`,
	`- **Compiler**: {compiler()}`,
	"- **Commits**:",
	`  - actual types: {link(builds.actualTypes.luau, revision("extern/luau-lsp/luau"))}`,
}

for _, variant in builds.variants do
	table.insert(lines, `  - {variant.name}: {link(variant.luau, variant.luau.commit)}`)
end

print(table.concat(lines, "\n"))
