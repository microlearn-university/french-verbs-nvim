-- french-verbs-nvim: interactive French verb conjugation quiz inside Neovim.

local M = {}

local quiz     = require('french_verbs.quiz')
local progress = require('french_verbs.progress')
local ui       = require('french_verbs.ui')

-- ── Session state ────────────────────────────────────────────────────────────

local state = {
  running   = false,
  scores    = {},
  session   = { correct = 0, wrong = 0, total = 0 },
  opts      = {},
  last_id   = nil,
  current_q = nil,
  hint_level = 0,
}

-- ── Setup ────────────────────────────────────────────────────────────────────

function M.setup(opts)
  opts = opts or {}
  state.opts = {
    tenses = opts.tenses,  -- nil = all tenses; list of tense ids to restrict
    verbs  = opts.verbs,   -- nil = all verbs;  list of infinitives to restrict
  }
  math.randomseed(os.time())
end

-- ── Quiz loop ────────────────────────────────────────────────────────────────

local function quit()
  state.running = false
  ui.close()
  local s = state.session
  if s.total > 0 then
    vim.notify(
      string.format('[french-verbs] session ended: %d / %d correct', s.correct, s.total),
      vim.log.levels.INFO
    )
  end
end

local function ask_next()
  if not state.running then return end

  local q = quiz.pick(state.scores, state.opts, state.last_id)
  if not q then
    ui.close()
    vim.notify('[french-verbs] no questions match the current filter', vim.log.levels.WARN)
    state.running = false
    return
  end

  state.current_q  = q
  state.last_id    = q.id
  state.hint_level = 0

  ui.show_question(q, state.session, nil)

  vim.ui.input({ prompt = quiz.prompt(q) }, function(answer)
    if not state.running then return end
    if answer == nil then
      -- Escape: quit.
      quit()
      return
    end

    local skipped = answer == ''
    local correct = (not skipped) and quiz.check(q, answer)

    if not skipped then
      progress.record(state.scores, q.id, correct)
      state.session.total = state.session.total + 1
      if correct then
        state.session.correct = state.session.correct + 1
      else
        state.session.wrong = state.session.wrong + 1
      end
    end

    local result = {
      correct = correct,
      skipped = skipped,
      given   = (not skipped) and answer or nil,
    }
    ui.show_result(q, state.session, result, nil)

    local continue_prompt = correct
        and '  ✓ correct!   Enter → next  ·  Esc → quit  '
        or  (skipped
            and '  skipped.    Enter → next  ·  Esc → quit  '
            or  '  ✗ wrong.    Enter → next  ·  Esc → quit  ')

    vim.ui.input({ prompt = continue_prompt }, function(inp)
      if not state.running then return end
      if inp == nil then
        quit()
        return
      end
      -- Any input (including empty Enter) advances.
      ask_next()
    end)
  end)
end

-- ── Public API ───────────────────────────────────────────────────────────────

function M.start(opts)
  if state.running then
    vim.notify('[french-verbs] quiz already running — press Esc to stop', vim.log.levels.WARN)
    return
  end

  math.randomseed(os.time())

  -- Allow per-call overrides (e.g. :FrenchVerbs tenses=present,futur).
  local call_opts = opts or {}
  state.opts = {
    tenses = call_opts.tenses or state.opts.tenses,
    verbs  = call_opts.verbs  or state.opts.verbs,
  }

  state.scores  = progress.load()
  state.session = { correct = 0, wrong = 0, total = 0 }
  state.last_id = nil
  state.running = true

  ask_next()
end

function M.hint()
  if not state.running or not state.current_q then
    vim.notify('[french-verbs] start a quiz first with :FrenchVerbs', vim.log.levels.WARN)
    return
  end
  state.hint_level = state.hint_level + 1
  local hint_text  = quiz.hint(state.current_q, state.hint_level)
  if hint_text then
    ui.show_question(state.current_q, state.session, hint_text)
  end
end

function M.show_stats()
  local scores = progress.load()
  ui.show_stats(scores)
end

function M.reset()
  vim.ui.select({ 'Yes, reset everything', 'Cancel' }, {
    prompt = 'Reset all french-verbs progress?',
  }, function(choice)
    if choice and choice:find('^Yes') then
      progress.reset()
      state.scores  = {}
      state.session = { correct = 0, wrong = 0, total = 0 }
      vim.notify('[french-verbs] all progress reset', vim.log.levels.INFO)
    end
  end)
end

return M
