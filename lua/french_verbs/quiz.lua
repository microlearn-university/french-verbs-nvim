-- Question generation and answer checking for the conjugation quiz.
-- Uses a lightweight spaced-repetition weighting scheme.

local M = {}
local verbs = require('french_verbs.verbs')

-- Build the full question pool once.
local _pool = nil

local function build_pool()
  if _pool then return _pool end
  _pool = {}
  for _, verb in ipairs(verbs.list) do
    for _, tense in ipairs(verbs.tenses) do
      local conj = verb.conjugations[tense.id]
      if conj then
        for _, pronoun in ipairs(verbs.pronouns) do
          if conj[pronoun] then
            table.insert(_pool, {
              id            = verb.infinitive .. '::' .. tense.id .. '::' .. pronoun,
              verb          = verb,
              tense_id      = tense.id,
              tense_label   = tense.label,
              tense_example = tense.example,
              pronoun       = pronoun,
              answer        = conj[pronoun],
            })
          end
        end
      end
    end
  end
  return _pool
end

-- Filter pool by tense/verb options, then attach weights from progress data.
local function weighted_pool(scores, opts)
  local pool = build_pool()
  local out  = {}

  for _, q in ipairs(pool) do
    local skip = false
    if opts.tenses and not vim.tbl_contains(opts.tenses, q.tense_id) then
      skip = true
    end
    if opts.verbs and not vim.tbl_contains(opts.verbs, q.verb.infinitive) then
      skip = true
    end
    if not skip then
      local s      = scores[q.id] or {}
      local total  = (s.correct or 0) + (s.wrong or 0)
      local weight
      if total == 0 then
        weight = 4  -- new question: seen first
      elseif s.last_wrong then
        weight = 6  -- got it wrong last time: drill it
      elseif (s.correct or 0) >= 3 and (s.wrong or 0) == 0 then
        weight = 1  -- solid: low priority
      else
        weight = 3  -- in progress
      end
      table.insert(out, { q = q, weight = weight })
    end
  end
  return out
end

function M.pick(scores, opts, last_id)
  opts   = opts or {}
  scores = scores or {}
  local pool = weighted_pool(scores, opts)
  if #pool == 0 then return nil end

  -- Build cumulative weight array, skipping last asked question.
  local total  = 0
  local cum    = {}
  for _, entry in ipairs(pool) do
    if entry.q.id ~= last_id then
      total = total + entry.weight
      table.insert(cum, { q = entry.q, cum = total })
    end
  end

  -- Fallback: allow last_id if pool has only one question.
  if total == 0 then
    for _, entry in ipairs(pool) do
      total = total + entry.weight
      table.insert(cum, { q = entry.q, cum = total })
    end
  end

  local r = math.random() * total
  for _, entry in ipairs(cum) do
    if r <= entry.cum then return entry.q end
  end
  return cum[#cum].q
end

-- Normalise an answer for comparison (trim whitespace, collapse spaces).
local function normalise(s)
  s = s:match('^%s*(.-)%s*$')   -- trim
  s = s:gsub('%s+', ' ')         -- collapse spaces
  return s:lower()
end

function M.check(question, answer)
  return normalise(answer) == normalise(question.answer)
end

-- Build the cmdline prompt for a question.
function M.prompt(q)
  return string.format('  %s · %s · %s  →  ', q.verb.infinitive, q.tense_label, q.pronoun)
end

-- Hint levels: 1 = verb type clue, 2 = first letter, 3 = full answer.
function M.hint(q, level)
  if level == 1 then
    -- Determine verb category from infinitive ending.
    local inf = q.verb.infinitive
    local cat
    if inf:sub(-2) == 'er' then
      cat = 'regular -er'
    elseif inf:sub(-2) == 'ir' then
      cat = 'regular -ir'
    elseif inf:sub(-2) == 're' then
      cat = 'regular -re'
    else
      cat = 'irregular'
    end
    -- Check if it's actually irregular despite ending.
    local irregular = {
      ['être']=true, avoir=true, aller=true, faire=true, venir=true,
      pouvoir=true, vouloir=true, devoir=true, savoir=true,
      prendre=true, partir=true, sortir=true, mettre=true,
      dire=true, voir=true,
    }
    if irregular[inf] then cat = 'irregular' end
    return 'Verb type: ' .. cat
  elseif level == 2 then
    return 'Starts with: ' .. q.answer:sub(1, 1) .. string.rep('_', #q.answer - 1)
  elseif level >= 3 then
    return 'Answer: ' .. q.answer
  end
  return nil
end

-- Stats helpers.
function M.pool_size(opts)
  opts = opts or {}
  local pool = weighted_pool({}, opts)
  return #pool
end

return M
