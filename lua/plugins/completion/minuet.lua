return {
	"milanglacier/minuet-ai.nvim",
	config = function()
		require("minuet").setup({
			provider = "openai_fim_compatible",
			n_completions = 1,
			context_window = 1024,
			--throttle = 1000,
			--debounce = 400,

			throttle = 2000,
			debounce = 1000,
			request_timeout = 10,
			provider_options = {
				openai_fim_compatible = {
					api_key = "TERM",
					name = "Ollama",
					end_point = "http://localhost:11434/v1/completions",
					model = "JetBrains/mellum2-base-q4_k_m:latest",
					stream = true,
					optional = {
						max_tokens = 32,
						top_p = 0.9,
						temperature = 0.2,
					},
					template = {
						prompt = function(context_before_cursor, context_after_cursor, _)
							local filename = vim.fn.expand("%:t")
							return "<filename>"
								.. filename
								.. "<fim_suffix>"
								.. context_after_cursor
								.. "<fim_prefix>"
								.. context_before_cursor
								.. "<fim_middle>"
						end,
						suffix = false, -- отключаем отдельное поле suffix
					},
				},
			},

			virtualtext = {
				auto_trigger_ft = { "*" },
				show_on_completion_menu = true,
				keymap = {
					-- accept whole completion
					accept = "<A-A>",
					-- accept one line
					accept_line = "<A-a>",
					-- accept n lines (prompts for number)
					-- e.g. "A-z 2 CR" will accept 2 lines
					accept_n_lines = "<A-z>",
					-- Cycle to prev completion item, or manually invoke completion
					prev = "<A-[>",
					-- Cycle to next completion item, or manually invoke completion
					next = "<A-]>",
					dismiss = "<A-e>",
				},
			},
		})
	end,
	enabled = false,
}
