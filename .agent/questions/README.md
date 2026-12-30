# .agent/questions/

Steward-addressed decisions that block work. Convention: mailbox skill
§1b + hearthkeeper spec `docs/superpowers/specs/2026-12-29-async-decision-channel-design.md`.

File: `YYYY-MM-DD-<slug>.md`
Frontmatter: `from`, `to: steward`, `date`, `status: open|answered|withdrawn`,
optional `blocks:` (mail filename), `context:`, `default:`, `default-after:`,
optional `options:` (YAML list for simplified daily-diff prompts).
Body: Question / Options / Why now.

Answer by editing: `status: answered` + `answer: <verdict>`. If `options:`
is present, the steward may answer with the option letter or matching text.
Triage flips the blocked mail back to `ready`; that flip is the resume signal.
