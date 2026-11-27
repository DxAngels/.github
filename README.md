# Organization default community health files

Public, **generic** templates for the fleet. No proprietary runbooks or internal host names.

GitHub applies these defaults to repositories in the organization that do not define their own file. Defaults apply to **public and private** repositories in the org; a repo's own `.github/PULL_REQUEST_TEMPLATE.md` overrides the org default.

## Pull request template

`PULL_REQUEST_TEMPLATE.md` asks authors to open with a user story (`As a …, I want …, so that …`) and to include an explicit **Production QA** step.

## CI

`.github/workflows/pr-body-policy.yml` is a reusable workflow. In each private repo, add a thin caller:

```yaml
jobs:
  pr-body-policy:
    uses: mujtaba3B/.github/.github/workflows/pr-body-policy.yml@main
```

Org setting: **Settings → Actions → General → Access** must allow reusable workflows from this repo to private repos in the org.

## `/ship` and `/qa:qa-plan`

gstack `/ship` (pr-body section) and `/qa:qa-plan` should emit the same user-story lead and Production QA checkbox. See `docs/ship-qa-alignment.md` in this repo.