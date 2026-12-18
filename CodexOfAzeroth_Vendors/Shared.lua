local _, data = ...

-- This addon only holds data for Codex of Azeroth. Its files use the main addon's table:
-- everything they read or write through their addon table goes to CodexOfAzeroth's.
setmetatable(data, { __index = CodexOfAzeroth, __newindex = CodexOfAzeroth })
