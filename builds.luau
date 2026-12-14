-- Where every build comes from. actual types is the commits the extern/luau-lsp submodule pins, and the other builds are luau-lsp with
-- luau swapped to another commit, which setup.luau exports and builds. Repositories are on GitHub, and refs are branches or tags
export type Source = {
	repository: string,
	ref: string,
}

export type Pinned = Source & {
	commit: string,
}

export type Variant = {
	name: string,
	luau: Pinned,
	-- The luau-lsp commit luau is swapped into
	lsp: string,
}

-- luau-lsp's main branch as of luau 0.748
local UPSTREAM_LSP = "0de6a18a0259de9596264e925c1bb4e12ad754e8"

return {
	actualTypes = {
		luau = {
			repository = "gaymeowing/luau",
			ref = "use-actual-types-instead-of-TypeFunctionTypes-in-user-defined-type-functions",
		} :: Source,
	},

	-- In the order they're listed in
	variants = {
		-- luau 0.748, which actual types is based on
		{
			name = "upstream",
			luau = { repository = "luau-lang/luau", ref = "0.748", commit = "3d91c9d5c280c95bfc4be63aac46012cf861d394" },
			lsp = UPSTREAM_LSP,
		},
		-- luau with LuauUdtfReuseTypeUserdatas, which reuses type userdatas but still serializes types
		{
			name = "reuse",
			luau = { repository = "gaymeowing/luau", ref = "reuse-type-instance-userdatas", commit = "19c8db65511106ac703f849fb5fb381969ee0d66" },
			lsp = UPSTREAM_LSP,
		},
	} :: { Variant },
}
