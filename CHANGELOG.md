# Change Log

## [Unreleased]

### Added

- Added workflow setting `fork_pr_approval_policy` for repositories, which defines when a maintainer has to approve the workflows of pull requests from forks ([eclipse-csi/otterdog#576](https://github.com/eclipse-csi/otterdog/pull/576)). 

## [0.17.0] - 2026/11/30

Requires otterdog 1.9.0 or later.

### Added

- Added workflow setting `sha_pinning_required` for organizations and repositories, which requires actions to be pinned to a full-length commit SHA ([eclipse-csi/otterdog#946](https://github.com/eclipse-csi/otterdog/pull/946)). The setting of a repository is ignored when its organization requires it.
- Added configuration for actions policies of organizations and repositories (`actions_policies`), which restrict the actors and the events that can run workflows, with the template functions `newOrgActionsPolicy` and `newRepoActionsPolicy` ([eclipse-csi/otterdog#947](https://github.com/eclipse-csi/otterdog/pull/947)). The policies that a configuration does not declare are only deleted with `--delete-resources`.

### Changed

- **Breaking**: `sha_pinning_required` defaults to `false`. An organization or a repository that requires SHA pinning in the GitHub web UI needs `sha_pinning_required: true` in its configuration, otherwise `apply` disables it.

## [0.16.1] - 2026/11/10

### Added

- Added configuration for environment secrets and variables (`secrets` and `variables` of `newEnvironment`), with the template functions `newEnvSecret` and `newEnvVariable` ([eclipse-csi/otterdog#689](https://github.com/eclipse-csi/otterdog/pull/689)). The environment secrets and variables that the configuration of an organization does not declare are removed when it is applied.
- Added a specific message to the post hook when adding repositories to the `adoptium` organization, asking to ping an admin to assign the teams and permissions of the new repositories.

## [0.16.0] - 2026/11/10

Requires otterdog 1.8.0 or later.

### Added

- Added configuration for organization code security configurations (`code_security_configurations`), with the template function `newOrgCodeSecurityConfiguration`, and repository setting `code_security_configuration` to attach one to a repository ([eclipse-csi/otterdog#640](https://github.com/eclipse-csi/otterdog/pull/640)). The default configuration enables the security features that repositories enable by default and leaves the others to the repositories, as an enforced configuration prevents them from enabling the features it disables. `code_security_configuration: null` keeps the configuration currently attached to a repository.
- Added configuration for the new ruleset rules ([eclipse-csi/otterdog#900](https://github.com/eclipse-csi/otterdog/pull/900)): Copilot code review, commit metadata and ref name patterns, push rules, required code scanning, code quality, code coverage, license compliance scanning and required workflows, with the template functions `newCopilotCodeReview`, `newPattern`, `newCodeScanning`, `newCodeQuality`, `newCodeCoverage` and `newWorkflows`. They are all disabled by default.

## [0.15.0] - 2026/10/27

Requires otterdog 1.7.0 or later.

### Added

- Added configuration for immutable releases ([eclipse-csi/otterdog#665](https://github.com/eclipse-csi/otterdog/pull/665)): repository setting `immutable_releases_enabled`, disabled by default, and organization settings `immutable_releases_enforced_repositories` and `immutable_releases_selected_repositories`, which enforce them on no repository by default.

## [0.14.3] - 2026/10/13

### Fixed

- Added missing repository setting `team_permissions`, empty by default.

## [0.14.2] - 2026/09/18

### Fixed

- Reverted organization setting `deploy_keys_enabled_for_repositories` to `false`.

## [0.14.1] - 2026/09/08

### Changed

- Changed custom property setting `values_editable_by` to `org_actors`, following the migration to otterdog 1.5.0.
- Changed organization setting `deploy_keys_enabled_for_repositories` to `true`.

## [0.14.0] - 2026/09/07

Requires otterdog 1.5.0 or later.

### Added

- Added organization setting `deploy_keys_enabled_for_repositories`, `false` by default ([eclipse-csi/otterdog#643](https://github.com/eclipse-csi/otterdog/pull/643)).
- Added workflow setting `max_cache_size_gb` for organizations and repositories, `10` by default ([eclipse-csi/otterdog#739](https://github.com/eclipse-csi/otterdog/pull/739)).
- Added custom property setting `values_editable_by`.
- Added optional parameter `org` to `newRepo`: when given, the repository workflow setting `actions_can_approve_pull_request_reviews` defaults to the value of the organization.

## [0.13.1] - 2025/01/09

### Added

- Added default `<short-project-name>-security` team.

### Changed

- Changed branch protection in `.eclipsefdn` repo to a ruleset.

## [0.13.0] - 2025/01/01

### Added

- Added configuration for teams.

## [0.12.0] - 2024/12/20

### Added

- Added configuration for custom property 'eclipse_project' to indicate to which project a repository is associated with.

## [0.11.0] - 2024/12/20

### Added

- Added configuration for default security managers for each org.
- Added configuration for organization roles.
- Added validation for `plan` to be `enterprise`.
- Added validation for `two_factor_requirement` to be enabled.

## [0.10.0] - 2024/11/20

### Added

- Added configuration for organization rulesets.

## [0.9.3] - 2024/11/15

### Added

- Added a post hook when adding repositories to warn users that permissions will be setup by another service.

## [0.9.2] - 2024/10/21

### Added

- Added missing parameter `target` for a ruleset.

## [0.9.1] - 2024/10/07

### Added

- Added support for parameter `do_not_enforce_on_create` for status checks in a ruleset.

### Changed

- Converted status check related configurations of a ruleset to an embedded model.

## [0.9.0] - 2024/09/26

### Changed

- Changed repository ruleset configuration to be aligned with branch protection rule configuration.
- Converted pull request related configurations of a ruleset to an embedded model.

## [0.8.6] - 2024/09/26

### Added

- Added configuration for merge queues in a repository ruleset.

## [0.8.5] - 2024/09/03

### Added

- Added configuration for custom properties.

## [0.8.4] - 2024/06/27

### Added

- Added configuration to disable default code security configurations.

### Changed

- Updated reference to Eclipse Otterdog app as its slug has changed.
- Removed default values for deprecated and obsolete organization settings.

## [0.8.3] - 2024/06/05

### Added

- Added configuration for code scanning default setup of a repository.

## [0.8.2] - 2024/04/04

### Changed

- Changed organization setting `readers_can_create_discussions` to `true`.


## [0.8.1] - 2024/03/28

### Changed

- Changed `dismisses_stale_reviews` to `true` for pull requests in the `.eclipsefdn` repo.


## [0.8.0] - 2024/03/11

### Added

- Added support for repository setting `private_vulnerability_reporting_enabled`.

## [0.7.2] - 2024/01/30

### Changes

- Changed required status checks for pull requests in the `.eclipsefdn` repo.


## [0.7.1] - 2023/12/21

### Changes

- Adjusted branch protection rule settings for `.eclipsefdn` repo.


## [0.7.0] - 2023/12/09

### Changed

- Setting organization setting `plan` to value `enterprise`.


## [0.6.0] - 2023/12/05

### Added

- Added support for creating new repositories as fork.


## [0.5.0] - 2023/12/04

### Added

- Added support for organization and repository variables.


## [0.4.0] - 2023/10/25

### Changed

- Enforce organization setting `billing_email` to value `webmaster@eclipse-foundation.org`.


## [0.3.0] - 2023/10/24

### Added

- Added support for repository rulesets.
- Added support for workflow settings on repository level.

### Changed

- Changed organization setting `default_repository_permission` to `none`.


## [0.2.0] - 2023/09/23

### Added

- Added a pre hook when adding repositories to warn the user in case the project has no github.org field set in the PMI.
- Added support for workflow setting on organization level.
- Added support for GitHub Pages configuration for a repository.
- Added support for `blocks_creations` and `restricts_pushes` settings for a branch protection rule.
- Added validation rules to enforce certain organization settings.
- Added support for `dependabot_security_updates_enabled` setting for a repository.
- Added support for discussions on organizational and repository level.
- Added organization and repository setting `secrets` and associated template function to model secrets.
- Added repository setting `environments` and associated template function to model environments on repository level.
- Added repository setting `webhooks` to model webhooks on repository level.

### Removed

- Removed organization setting `default_workflow_permissions` which is now part of the workflow settings.
- Removed organization setting `members_can_create_pages`.
- Removed organization setting `organization_projects_enabled` which encodes the same information as `has_organization_projects`.
- Removed organization setting `team_discussions_allowed` which has been removed from the GitHub Web UI.

### Changed

- Changed repository setting `delete_branch_on_merge` to `true`.
- Changed repository setting `allow_merge_commit` to `false`.
- Added GitHub Pages configuration for '.eclipsefdn' repo.
- Disallow merge commits for '.eclipsefdn' repo.
- Renamed branch protection rule property `required_approving_reviews` to `requires_pull_request` which is more consistent with its semantics.
- Changed organization setting `members_can_change_project_visibility` to `true`.


## [0.1.0] - 2023/06/12

Initial version.
