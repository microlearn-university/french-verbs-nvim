-- Floating quiz card display for french-verbs-nvim.

local M = {}

local state = { buf = nil, win = nil }

local HL = {
  float   = 'FrenchVerbsFloat',
  border  = 'FrenchVerbsBorder',
  title   = 'FrenchVerbsTitle',
  ok      = 'FrenchVerbsOk',
  err     = 'FrenchVerbsErr',
  dim     = 'FrenchVerbsDim',
  verb    = 'FrenchVerbsVerb',
  answer  = 'FrenchVerbsAnswer',
}

local function setup_hl()
  local defs = {
    [HL.float]  = { bg = '#1e1e2e', fg = '#cdd6f4' },
    [HL.border] = { fg = '#74c7ec' },
    [HL.title]  = { fg = '#74c7ec', bold = true },
    [HL.ok]     = { fg = '#a6e3a1', bold = true },
    [HL.err]    = { fg = '#f38ba8', bold = true },
    [HL.dim]    = { fg = '#6c7086' },
    [HL.verb]   = { fg = '#cba6f7', bold = true },
    [HL.answer] = { fg = '#f9e2af' },
  }
  for name, opts in pairs(defs) do
    if vim.fn.hlexists(name) == 0 then
      vim.api.nvim_set_hl(0, name, opts)
    end
  end
end

local W = 52  -- float inner width

local function rule() return string.rep('─', W - 2) end

local function pad(s)
  s = s or ''
  return '  ' .. s
end

local function close()
  if state.win and vim.api.nvim_win_is_valid(state.win) then
    pcall(vim.api.nvim_win_close, state.win, true)
  end
  if state.buf and vim.api.nvim_buf_is_valid(state.buf) then
    pcall(vim.api.nvim_buf_delete, state.buf, { force = true })
  end
  state.buf, state.win = nil, nil
end

local function open_win(lines)
  close()
  local height = #lines + 2
  local row = math.floor((vim.o.lines - height) / 2)
  local col = math.floor((vim.o.columns - W) / 2)

  state.buf = vim.api.nvim_create_buf(false, true)
  vim.api.nvim_buf_set_lines(state.buf, 0, -1, false, lines)
  vim.bo[state.buf].modifiable = false
  vim.bo[state.buf].buftype    = 'nofile'

  state.win = vim.api.nvim_open_win(state.buf, false, {
    relative  = 'editor',
    row       = math.max(0, row),
    col       = math.max(0, col),
    width     = W,
    height    = height,
    style     = 'minimal',
    border    = 'rounded',
    title     = ' french-verbs ',
    title_pos = 'center',
    zindex    = 50,
    focusable = false,
  })
  vim.wo[state.win].wrap   = false
  vim.wo[state.win].winhl  = table.concat({
    'Normal:'      .. HL.float,
    'FloatBorder:' .. HL.border,
    'FloatTitle:'  .. HL.title,
  }, ',')

  return state.buf
end

local function highlight(buf, linenr, col_start, col_end, group)
  vim.api.nvim_buf_add_highlight(buf, -1, group, linenr, col_start, col_end)
end

local function build_question_lines(q, session, hint_text, result)
  local score_pct = ''
  if session.total > 0 then
    score_pct = string.format(' (%.0f%%)', session.correct / session.total * 100)
  end

  local lines = {
    '',
    pad(string.format('Q %d  ·  Score: %d / %d%s',
        session.total + 1, session.correct, session.total, score_pct)),
    '',
    pad(rule()),
    '',
    pad(q.verb.infinitive .. '   ' .. q.verb.english),
    '',
    pad('Tense:    ' .. q.tense_label),
    pad('          "' .. (q.tense_example or '') .. '"'),
    pad('Pronoun:  ' .. q.pronoun),
    '',
    pad(rule()),
  }

  if hint_text then
    table.insert(lines, '')
    table.insert(lines, pad('Hint: ' .. hint_text))
  end

  if result then
    table.insert(lines, '')
    if result.correct then
      table.insert(lines, pad('Correct!  →  ' .. q.answer))
    elseif result.skipped then
      table.insert(lines, pad('Skipped  →  ' .. q.answer))
    else
      table.insert(lines, pad('Answer:   ' .. q.answer))
      table.insert(lines, pad('You had:  ' .. (result.given or '')))
    end
  end

  table.insert(lines, '')
  return lines
end

-- Highlights applied after buf is set.
local function apply_highlights(buf, q, result)
  -- Verb name on line index 5 (0-based).
  local verb_line = 5
  local verb_start = 2
  local verb_end = verb_start + #q.verb.infinitive
  highlight(buf, verb_line, verb_start, verb_end, HL.verb)

  -- Separator lines.
  for i, line in ipairs(vim.api.nvim_buf_get_lines(buf, 0, -1, false)) do
    if line:find('─') then
      highlight(buf, i - 1, 0, -1, HL.dim)
    end
    -- Score line.
    if line:find('^  Q ') then
      highlight(buf, i - 1, 0, -1, HL.dim)
    end
  end

  -- Result line (last non-empty lines).
  if result then
    local all_lines = vim.api.nvim_buf_get_lines(buf, 0, -1, false)
    for i = #all_lines, 1, -1 do
      local l = all_lines[i]
      if l ~= '' then
        if result.correct then
          highlight(buf, i - 1, 0, -1, HL.ok)
        elseif result.skipped then
          highlight(buf, i - 1, 0, -1, HL.dim)
        else
          highlight(buf, i - 1, 0, -1, HL.err)
          -- Also highlight the "Answer:" reveal line above it.
          if i > 1 then highlight(buf, i - 2, 0, -1, HL.answer) end
        end
        break
      end
    end
  end
end

function M.show_question(q, session, hint_text)
  setup_hl()
  local lines = build_question_lines(q, session, hint_text, nil)
  local buf   = open_win(lines)
  apply_highlights(buf, q, nil)
  vim.cmd('redraw')
end

function M.show_result(q, session, result, hint_text)
  setup_hl()
  local lines = build_question_lines(q, session, hint_text, result)
  local buf   = open_win(lines)
  apply_highlights(buf, q, result)
  vim.cmd('redraw')
end

function M.show_stats(scores)
  setup_hl()
  local progress = require('french_verbs.progress')
  local s        = progress.stats(scores)
  local verbs    = require('french_verbs.verbs')

  local total = s.total_correct + s.total_wrong
  local lines = { '', '  french-verbs — statistics', '' }

  if total == 0 then
    table.insert(lines, '  No attempts yet.  Run :FrenchVerbs to start!')
    table.insert(lines, '')
  else
    local pct = math.floor(s.total_correct / total * 100 + 0.5)
    table.insert(lines, string.format('  Overall: %d / %d correct  (%d%%)', s.total_correct, total, pct))
    table.insert(lines, '')
    table.insert(lines, '  ' .. string.rep('─', 44))
    table.insert(lines, '')
    table.insert(lines, '  By tense:')
    table.insert(lines, '')
    for _, tense in ipairs(verbs.tenses) do
      local t  = s.by_tense[tense.id]
      local tc = t.correct + t.wrong
      if tc > 0 then
        local tp = math.floor(t.correct / tc * 100 + 0.5)
        local bar_fill = math.floor(tp / 100 * 16 + 0.5)
        local bar = string.rep('█', bar_fill) .. string.rep('░', 16 - bar_fill)
        table.insert(lines, string.format('    %-20s  %3d / %-3d  %s', tense.label, t.correct, tc, bar))
      end
    end
    table.insert(lines, '')
    table.insert(lines, '  ' .. string.rep('─', 44))
    table.insert(lines, '')
    table.insert(lines, '  By verb:')
    table.insert(lines, '')
    for _, verb in ipairs(verbs.list) do
      local v  = s.by_verb[verb.infinitive]
      local vc = v.correct + v.wrong
      if vc > 0 then
        local vp = math.floor(v.correct / vc * 100 + 0.5)
        table.insert(lines, string.format('    %-14s  %3d / %-3d  (%d%%)', verb.infinitive, v.correct, vc, vp))
      end
    end
  end
  table.insert(lines, '')

  local out = {}
  for _, l in ipairs(lines) do
    table.insert(out, { l .. '\n', 'Normal' })
  end
  vim.api.nvim_echo(out, true, {})
end

function M.close()
  close()
end

return M
