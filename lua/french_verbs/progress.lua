-- Progress persistence: per-question score tracking stored in JSON.

local M = {}

local function data_dir()
  return vim.fn.stdpath('data') .. '/french-verbs-nvim'
end

local function scores_file()
  return data_dir() .. '/scores.json'
end

function M.load()
  local f = scores_file()
  if vim.fn.filereadable(f) == 0 then return {} end
  local lines = vim.fn.readfile(f)
  local ok, data = pcall(vim.json.decode, table.concat(lines, '\n'))
  return (ok and data) and data or {}
end

function M.save(scores)
  vim.fn.mkdir(data_dir(), 'p')
  vim.fn.writefile({ vim.json.encode(scores) }, scores_file())
end

function M.record(scores, question_id, correct)
  local s = scores[question_id] or { correct = 0, wrong = 0 }
  if correct then
    s.correct   = (s.correct or 0) + 1
    s.last_wrong = false
  else
    s.wrong     = (s.wrong or 0) + 1
    s.last_wrong = true
  end
  scores[question_id] = s
  M.save(scores)
end

-- Aggregate stats for display.
function M.stats(scores)
  local verbs = require('french_verbs.verbs')

  local total_c, total_w = 0, 0
  local by_tense = {}
  local by_verb  = {}

  for _, tense in ipairs(verbs.tenses) do
    by_tense[tense.id] = { label = tense.label, correct = 0, wrong = 0 }
  end
  for _, verb in ipairs(verbs.list) do
    by_verb[verb.infinitive] = { english = verb.english, correct = 0, wrong = 0 }
  end

  for id, s in pairs(scores) do
    -- id format: infinitive::tense_id::pronoun
    local parts = vim.split(id, '::', { plain = true })
    if #parts == 3 then
      local inf, tense_id = parts[1], parts[2]
      local c = s.correct or 0
      local w = s.wrong   or 0
      total_c = total_c + c
      total_w = total_w + w
      if by_tense[tense_id] then
        by_tense[tense_id].correct = by_tense[tense_id].correct + c
        by_tense[tense_id].wrong   = by_tense[tense_id].wrong   + w
      end
      if by_verb[inf] then
        by_verb[inf].correct = by_verb[inf].correct + c
        by_verb[inf].wrong   = by_verb[inf].wrong   + w
      end
    end
  end

  return {
    total_correct = total_c,
    total_wrong   = total_w,
    by_tense      = by_tense,
    by_verb       = by_verb,
  }
end

function M.reset()
  vim.fn.delete(scores_file())
end

return M
