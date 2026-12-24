# Organization default community health files

Public, **generic** templates for the fleet. No proprietary runbooks or internal host names.

GitHub applies these defaults to repositories in the organization that do not define their own file. Defaults apply to **public and private** repositories in the org; a repo's own `.github/PULL_REQUEST_TEMPLATE.md` overrides the org default.

## Pull request template

`PULL_REQUEST_TEMPLATE.md` suggests opening with a user story (`As a …, I want …, so that …`) and including a **Production QA** step. Nothing checks for either.

## `/ship` and `/qa:qa-plan`

gstack `/ship` (pr-body section) and `/qa:qa-plan` can use the same user-story lead and Production QA checkbox. See `docs/ship-qa-alignment.md` in this repo.
