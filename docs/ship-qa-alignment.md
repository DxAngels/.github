# Aligning `/ship` and `/qa:qa-plan` with this template

PR bodies should start with the same **user story** line and carry the same **Production QA** obligation as `PULL_REQUEST_TEMPLATE.md`.

## User story (first human-readable block)

Before any `## What changed` or technical sections, include one line:

`As a <role>, I want <capability>, so that <outcome>.`

## Production QA

The Test plan (or `## QA` section from `/qa:qa-plan`) must include a Production QA row or checkbox that names live verification (what, who, result) or states why production is not appropriate.

## CI

The reusable workflow `pr-body-policy.yml` enforces the story line and a non-empty Production QA section on pull requests that use the caller workflow.