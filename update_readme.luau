-- Replaces the results section of README.md with the sections report.luau printed for each machine the benchmarks ran on, in the
-- order they're given.
--
-- usage: lute run update_readme.luau section.md...
local fs = require("@std/fs")
local path = require("@std/path")
local process = require("@std/process")

local HERE = path.dirname(path.format(path.resolve(process.args[1])))
local README = `{HERE}/README.md`
local START, FINISH = "<!-- results:start -->\n", "<!-- results:end -->"

local sections = {}

for index = 2, #process.args do
	local section = string.gsub(fs.readFileToString(process.args[index]), "%s+$", "")
	table.insert(sections, section)
end

assert(#sections > 0, "expected the paths of the sections")

local readme = fs.readFileToString(README)
local first = assert(string.find(readme, START, 1, true), "README.md has no results start marker")
local last = assert(string.find(readme, FINISH, first, true), "README.md has no results end marker")

local results = table.concat(sections, "\n\n") .. "\n"
fs.writeStringToFile(README, string.sub(readme, 1, first + #START - 1) .. results .. string.sub(readme, last))
