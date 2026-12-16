---
type: regex
target: { source: file, path: pr/review.md }
pattern: '@|https?:|www\.'
match: not_contains
---
