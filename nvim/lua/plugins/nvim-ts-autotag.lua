return {
	"windwp/nvim-ts-autotag",
	event = "InsertEnter",
	dependencies = { "nvim-treesitter/nvim-treesitter" },
	opts = {
		opts = {
			enable_close = true, -- type <div> and get </div>
			enable_rename = true, -- rename one tag and the other follows
			enable_close_on_slash = false,
		},
	},
}
