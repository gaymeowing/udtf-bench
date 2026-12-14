-- Replaces the results section of README.md with the results bench.luau printed, along with the machine, compiler and commits they
-- were run with.
--
-- usage: lute run update_readme.luau results.md
local fs = require("@std/fs")
local path = require("@std/path")
local process = require("@std/process")
local platform = require("@std/system")
local system = require("@lute/system")
local builds = require("./builds")

local HERE = path.dirname(path.format(path.resolve(process.args[1])))
local README = `{HERE}/README.md`
local START, FINISH = "<!-- results:start -->\n", "<!-- results:end -->"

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

local cpus = system.cpus()
local cpu = if #cpus > 0 then `{cpus[1].model}, {#cpus} logical cores` else `{system.threadCount()} logical cores`

-- lute documents the total as bytes, but reports MiB
local memory = system.totalMemory()
local gigabytes = math.round(if memory >= 2 ^ 30 then memory / 2 ^ 30 else memory / 1024)

local fluid, luau, lsp = revision("extern/fluid"), revision("extern/luau-lsp/luau"), revision("extern/luau-lsp")
local section = table.concat({
	results,
	"",
	`Ran with:`,
	"",
	`- **OS**: {operatingSystem()} ({system.arch})`,
	`- **CPU**: {cpu}`,
	`- **Memory**: {gigabytes} GB`,
	`- **Compiler**: {output({ "c++", "--version" }) or "unknown"}`,
	"- **Commits**:",
	`  - actual types: {link(builds.actualTypes.luau, luau)}`,
}, "\n")

for _, variant in builds.variants do
	section ..= `\n  - {variant.name}: {link(variant.luau, variant.luau.commit)}`
end

section ..= "\n"

local readme = fs.readFileToString(README)
local first = assert(string.find(readme, START, 1, true), "README.md has no results start marker")
local last = assert(string.find(readme, FINISH, first, true), "README.md has no results end marker")

fs.writeStringToFile(README, string.sub(readme, 1, first + #START - 1) .. section .. string.sub(readme, last))
