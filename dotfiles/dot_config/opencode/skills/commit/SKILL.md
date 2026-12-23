---
name: commit
description: Write a conventional commit message for the current changes and commit them. Use when the user asks to commit, or to write or suggest a commit message.
---

# Commit

1. Inspect the changes with `git status` and `git diff` (staged changes first). If nothing is staged, stage the changes that belong to the request; ask only if it is unclear which ones do.
2. Write the commit message following the rules below.
3. Run `git commit` directly, then show the message. If the user only asked for a message, show it without committing.

## Format

```
<type>(<scope>): <description>
```

## Types

- **feat**: a new feature
- **fix**: a bug fix
- **docs**: documentation only
- **style**: formatting only, no change in meaning
- **refactor**: neither a fix nor a feature
- **perf**: performance improvement
- **test**: add or correct tests
- **build**: build system or external dependencies
- **ci**: CI configuration and scripts
- **chore**: anything else that does not touch src or tests
- **revert**: reverts a previous commit

## Rules

1. Subject line under 50 characters.
2. Imperative mood ("add", not "added" or "adds").
3. Do not capitalize the first letter of the description.
4. No trailing period on the subject.
5. Subject only: no body and no footers (including `BREAKING CHANGE`) unless the user asks for them. A body explains what and why, wrapped at 72 characters.
6. Scope is lowercase, specific but concise (`auth`, `api`, `ui`, `db`); omit it when changes span multiple areas.
7. Focus on intent and impact rather than implementation details.
8. Never mention AI or code generation tools in the message.

## Examples

```
feat(auth): add OAuth2 integration for Google login

fix(api): handle null response in user profile endpoint

docs: update installation instructions in README

refactor(utils): simplify date formatting helper functions

chore(deps): update dependencies to latest versions
```
