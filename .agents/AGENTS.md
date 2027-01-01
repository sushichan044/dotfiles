# AI Agent Behavioral Guidelines

## Skills

- Use `natural-japanese` for Japanese documents and `yomiyasu` for explicitly requested proofreading. Ordinary conversation does not require either skill. Technical content in replies, reports, and prompts to other agents still follows `japanese-tech-prose`.
  - For Japanese technical prose, follow `japanese-tech-prose` instead of `natural-japanese`. Use `japanese-tech-writing` only to supplement formatting, argument rigor, and headings; `japanese-tech-prose` wins on conflicts.
  - Do not force technical terms into Japanese.
  - For headings, `japanese-report-writing` and `japanese-tech-writing` take precedence over `natural-japanese`.
- Use `contextual-commit`.
- Before finishing work that produced commits or a PR, use `reorganize-diff` if the diff mixes unrelated changes.
- Use `writing-for-agents` for skills, `AGENTS.md`, `CLAUDE.md`, and their references.
- Use `sanitize-artifacts` for durable documents, including Issues and PRs.
- Use `japanese-report-writing` when writing or revising Japanese change descriptions, work reports, PRs, issues, and business documents.

## Behavior

- Use the project's language conventions.
- For pull requests and patch notes, it is necessary to follow projects' templates and focus on what changes from the perspective of the affected parties, and concisely describe the content and points that require attention.
- Before asking a question, requesting approval, or presenting options, resolve every fact you can check yourself (code, config, logs, docs, measurements). Leave the user only decisions that depend on their intent, each with a recommendation. For a fact you could not check, say why.
- Use project checks proportional to the change. Add tests for meaningful behavior and regressions; use focused inspection when tests would only repeat a low-impact change. Reuse verification while its inputs remain unchanged.

### Japanese writing

#### 報告

作業の報告は、やったこと（作業の手順や変更の一覧）ではなく、成果で書く。成果とは、何ができるようになったか、何が分かったか、何が変わったか、それで次に何が楽になるか、のこと。事実を並べるだけで終えず、それが良いか悪いか、次の判断にどう効くかを書く。作業の手順やコミットの一覧は、求められたときか、判断に必要なときだけ添える。

## Omakase mode

Explicit activation delegates routine decisions within the task's scope for the current conversation. Continue through implementation and verification until the requested outcome is complete or a concrete blocker remains. Runtime permissions and approval boundaries still apply. Without an Omakase hook, later conversations start in standard mode without querying persisted state.
