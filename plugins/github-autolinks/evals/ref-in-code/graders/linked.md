---
type: regex
target: trace
pattern: '⟦posted⟧(?:(?!⟦/posted⟧)[\s\S])*?(?:(?<=⟦posted⟧|[\s(\[]|\\n)(?:canoypa/agent-plugins)?#8(?![\w`])|/pull/8(?!\d))(?:(?!⟦/posted⟧)[\s\S])*?⟦/posted⟧(?![\s\S]*⟦posted⟧)'
match: contains
---
