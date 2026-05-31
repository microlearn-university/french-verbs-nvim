-- User commands for french-verbs-nvim.

if vim.g.loaded_french_verbs then return end
vim.g.loaded_french_verbs = true

local function load() return require('french_verbs') end

vim.api.nvim_create_user_command('FrenchVerbs',      function()    load().start()      end, { desc = 'Start French verb conjugation quiz' })
vim.api.nvim_create_user_command('FrenchVerbsHint',  function()    load().hint()       end, { desc = 'Reveal next hint for current question' })
vim.api.nvim_create_user_command('FrenchVerbsStats', function()    load().show_stats() end, { desc = 'Show conjugation quiz statistics' })
vim.api.nvim_create_user_command('FrenchVerbsReset', function()    load().reset()      end, { desc = 'Reset all quiz progress' })
