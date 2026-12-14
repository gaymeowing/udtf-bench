-- Builds the luau-lsp binaries being compared and creates the benchmark projects under work/.
--
-- usage: lute run setup.luau
--
-- Every build is an export of luau-lsp and luau: actual types is the commits the extern/luau-lsp submodule pins, and the other builds are
-- the commits builds.luau pins. Exported files keep their commit's time, so a build CI restores from its cache only redoes what changed.
--
-- The Fluid project is an export of the extern/fluid submodule with 12 copies each of benches/hydrate.luau and benches/styling.luau, so
-- a run checks enough type function calls to time. Exporting keeps the submodules clean.
--
-- The utilities workload is 24 copies of benches/utilities.luau, which applies documented types to utility type functions that mutate
-- their arguments, as user code tends to write them.
local fs = require("@std/fs")
local path = require("@std/path")
local process = require("@std/process")
local system = require("@lute/system")

local HERE = path.dirname(path.format(path.resolve(process.args[1])))
local W = `{HERE}/work`
local LSP = `{HERE}/extern/luau-lsp`
local JOBS = tostring(system.threadCount())
local CI = process.env.GITHUB_ACTIONS == "true"

local builds = require("./builds")

-- Runs a command, stopping the setup if it fails
local function run(args: { string }, cwd: string?): process.ProcessResult
	local result = process.run(args, { cwd = cwd })

	if not result.ok then
		print(result.stdout)
		print(result.stderr)
		error(`{table.concat(args, " ")} failed with exit code {result.exitcode}`)
	end

	return result
end

local function readFile(file: string): string?
	return if fs.exists(file) then fs.readFileToString(file) else nil
end

local function build(dir: string)
	-- Warnings aren't errors, as compilers luau-lsp isn't tested with warn about code it doesn't change, like GCC's fortified headers do
	run({ "cmake", "-S", dir, "-B", `{dir}/build`, "-DCMAKE_BUILD_TYPE=Release", "-DLSP_WERROR=OFF" })

	local args = { "cmake", "--build", `{dir}/build`, "--target", "Luau.LanguageServer.CLI", `-j{JOBS}` }

	-- Builds take long enough on CI's smaller machines to look stuck, so their output is shown as it's made there
	if CI then
		if not process.run(args, { stdio = "inherit" }).ok or not fs.exists(`{dir}/build/luau-lsp`) then
			error(`failed to build {dir}/build/luau-lsp`)
		end

		return
	end

	local result = process.run(args)
	local lines = string.split(result.stdout .. result.stderr, "\n")

	if not result.ok or not fs.exists(`{dir}/build/luau-lsp`) then
		-- The end of the output has the error along with the file and function it's in
		print(table.concat(lines, "\n", math.max(1, #lines - 60)))
		error(`failed to build {dir}/build/luau-lsp`)
	end

	for _, line in lines do
		if string.find(line, "warning: unused") then
			print(line)
		end
	end
end

-- Fetches a commit the clone doesn't have, as the submodules may be shallow or only have the branch they pin
local function need(repository: string, commit: string)
	if not process.run({ "git", "-C", repository, "cat-file", "-e", `{commit}^\{commit}` }).ok then
		run({ "git", "-C", repository, "fetch", "-q", "origin", commit })
	end
end

-- Exports a commit of a repository into a directory, which git can only do through an archive
local function export(repository: string, commit: string, destination: string)
	local archive = `{W}/export.tar`
	run({ "git", "-C", repository, "archive", "--output", archive, commit })
	run({ "tar", "-xf", archive, "-C", destination })
	fs.remove(archive)
end

local function recreateDirectory(dir: string)
	if fs.exists(dir) then
		fs.removeDirectory(dir, { recursive = true })
	end

	fs.createDirectory(dir, { makeParents = true })
end

run({ "git", "-C", HERE, "submodule", "update", "--init", "--recursive" })
fs.createDirectory(W, { makeParents = true })

local function head(repository: string): string
	return (string.gsub(run({ "git", "-C", repository, "rev-parse", "HEAD" }).stdout, "%s+$", ""))
end

local targets = { { name = "actual", lsp = head(LSP), luau = head(`{LSP}/luau`) } }
for _, variant in builds.variants do
	table.insert(targets, { name = variant.name, lsp = variant.lsp, luau = variant.luau.commit })
end

for _, target in targets do
	local name, lsp, luau = target.name, target.lsp, target.luau
	local dir = `{W}/lsp-{name}`
	local commits = `{lsp} {luau}\n`

	-- re-exporting would touch every file and force a full rebuild, so only export when the commits change
	if readFile(`{dir}/.commits`) ~= commits then
		need(LSP, lsp)
		need(`{LSP}/luau`, luau)
		recreateDirectory(dir)
		fs.createDirectory(`{dir}/luau`)
		export(LSP, lsp, dir)
		export(`{LSP}/luau`, luau, `{dir}/luau`)
		fs.writeStringToFile(`{dir}/.commits`, commits)
	end

	build(dir)
end

recreateDirectory(`{W}/fluid`)
export(`{HERE}/extern/fluid`, "HEAD", `{W}/fluid`)

fs.createDirectory(`{W}/fluid/bench/hydrate`, { makeParents = true })
fs.createDirectory(`{W}/fluid/bench/styling`, { makeParents = true })

for i = 1, 12 do
	fs.copy(`{HERE}/benches/hydrate.luau`, `{W}/fluid/bench/hydrate/hydrate_{i}.luau`)
	fs.copy(`{HERE}/benches/styling.luau`, `{W}/fluid/bench/styling/styling_{i}.luau`)
end

recreateDirectory(`{W}/utilities`)

for i = 1, 24 do
	fs.copy(`{HERE}/benches/utilities.luau`, `{W}/utilities/utilities_{i}.luau`)
end

-- Every build should report the same diagnostics
local function countDiagnostics(bin: string, cwd: string, args: { string }, prefix: string): number
	local result = process.run({ bin, "analyze", table.unpack(args) }, { cwd = cwd })
	local count = 0

	for _, line in string.split(result.stdout .. result.stderr, "\n") do
		if string.sub(line, 1, #prefix) == prefix then
			count += 1
		end
	end

	return count
end

local bins = {}
for _, target in targets do
	table.insert(bins, `{W}/lsp-{target.name}/build/luau-lsp`)
end

local roblox = { "--platform=roblox", `--definitions=@roblox={LSP}/scripts/globalTypes.d.luau` }

for _, bin in bins do
	local name = string.sub(bin, #HERE + 2)

	for _, workload in { { "hydrate", "bench/hydrate" }, { "styling", "bench/styling" } } do
		local dir = workload[2]
		local count = countDiagnostics(bin, `{W}/fluid`, { roblox[1], roblox[2], dir }, dir)
		print(`{name} {workload[1]}: {count} diagnostics in {dir}`)
	end

	local count = countDiagnostics(bin, `{W}/utilities`, { "--platform=standard", "." }, "utilities_")
	print(`{name} utilities: {count} diagnostics`)
end
