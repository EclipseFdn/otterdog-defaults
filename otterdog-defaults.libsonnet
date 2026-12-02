local otterdog = import 'otterdog-functions.libsonnet';

# Function to create a new repository with default settings.
local newRepo(name, org=null) = {
  name: name,
  description: null,
  homepage: null,
  private: false,

  has_discussions: false,
  has_issues: true,
  has_projects: true,
  has_wiki: true,

  topics: [],

  is_template: false,
  template_repository: null,
  auto_init: true,

  forked_repository: null,
  fork_default_branch_only: true,

  default_branch: "main",

  allow_rebase_merge: true,
  allow_merge_commit: false,
  allow_squash_merge: true,

  allow_auto_merge: false,
  delete_branch_on_merge: true,

  allow_update_branch: true,

  # Can be one of: PR_TITLE, COMMIT_OR_PR_TITLE
  squash_merge_commit_title: "COMMIT_OR_PR_TITLE",
  # Can be one of: PR_BODY, COMMIT_MESSAGES, BLANK
  squash_merge_commit_message: "COMMIT_MESSAGES",
  # Can be one of: PR_TITLE, MERGE_MESSAGE
  merge_commit_title: "MERGE_MESSAGE",
  # Can be one of: PR_BODY, PR_TITLE, BLANK
  merge_commit_message: "PR_TITLE",

  archived: false,

  # about private forks
  allow_forking: true,

  web_commit_signoff_required: true,

  # ignored when the organization enforces immutable releases for the repository
  immutable_releases_enabled: false,

  # security analysis
  secret_scanning: "enabled",
  secret_scanning_push_protection: "enabled",

  dependabot_alerts_enabled: true,
  dependabot_security_updates_enabled: false,

  # disable reporting by default for now
  private_vulnerability_reporting_enabled: false,

  # code scanning default setup
  code_scanning_default_setup_enabled: false,
  code_scanning_default_query_suite: "default",
  code_scanning_default_languages: [],

  # GitHub pages
  gh_pages_build_type: "disabled",
  gh_pages_source_branch: null,
  gh_pages_source_path: null,

  # Custom Properties
  custom_properties: {},

  workflows: {
    enabled: true,

    # allow all actions by default
    allowed_actions: "all",
    allow_github_owned_actions: true,
    allow_verified_creator_actions: true,
    allow_action_patterns: [],

    # do not require actions to be pinned to a full-length commit SHA,
    # ignored when the organization requires it
    sha_pinning_required: false,

    # issue read tokens by default
    default_workflow_permissions: "read",

    # allow actions to approve and merge pull requests
    actions_can_approve_pull_request_reviews: if org == null then true else org.settings.workflows.actions_can_approve_pull_request_reviews,

    # require maintainer approval for workflows of pull requests from forks, ignored for private repositories
    # one of "first_time_contributors_new_to_github", "first_time_contributors" or "all_external_contributors"
    fork_pr_approval_policy: "all_external_contributors",

    max_cache_size_gb: 10,
  },

  # repository webhooks
  webhooks: [],

  # repository secrets
  secrets: [],

  # repository variables
  variables: [],

  # repository environments
  environments: [],

  # branch protection rules
  branch_protection_rules: [],

  # rulesets
  rulesets: [],

  # actions policies
  actions_policies: [],

  # team permissions
  team_permissions: {},

  # the name of the code security configuration attached to the repo,
  # null keeps the configuration currently attached to the repo
  code_security_configuration: null,
};

# Function to extend an existing repo with the same name.
local extendRepo(name) = {
   name: name
};

# Function to create a new branch protection rule with default settings.
local newBranchProtectionRule(pattern) = {
  pattern: pattern,
  allows_deletions: false,
  allows_force_pushes: false,
  bypass_force_push_allowances: [],
  bypass_pull_request_allowances: [],
  dismisses_stale_reviews: false,
  is_admin_enforced: false,
  lock_allows_fetch_and_merge: false,
  lock_branch: false,
  restricts_pushes: false,
  blocks_creations: false,
  push_restrictions: [],
  required_status_checks: [
    # By default, the eclipse contributor agreement check must pass.
    "eclipse-eca-validation:eclipsefdn/eca",
  ],
  requires_pull_request: true,
  required_approving_review_count: 2,
  requires_code_owner_reviews: false,
  requires_commit_signatures: false,
  requires_conversation_resolution: false,
  requires_linear_history: false,
  requires_status_checks: true,
  requires_strict_status_checks: false,
  restricts_review_dismissals: false,
  review_dismissal_allowances: [],
  require_last_push_approval: false,
  requires_deployments: false,
  required_deployment_environments: []
};

# Function to create a pull request with default settings.
local newPullRequest() = {
  required_approving_review_count: 2,
  requires_code_owner_review: false,
  requires_last_push_approval: false,
  requires_review_thread_resolution: false,
  dismisses_stale_reviews: false,
};

# Function to create status checks with default settings.
local newStatusChecks() = {
  do_not_enforce_on_create: false,
  strict: false,
  status_checks: [
    "eclipse-eca-validation:eclipsefdn/eca"
  ],
};

# Function to create a new repository ruleset with default settings.
local newRepoRuleset(name) = {
  name: name,
  enforcement: "active",
  target: "branch",

  include_refs: [],
  exclude_refs: [],

  allows_creations: false,
  allows_deletions: false,
  allows_force_pushes: false,
  allows_updates: true,

  bypass_actors: [],

  required_pull_request: newPullRequest(),
  required_status_checks: newStatusChecks(),

  requires_linear_history: false,
  requires_commit_signatures: false,

  requires_deployments: false,
  required_deployment_environments: [],

  required_merge_queue: null,

  copilot_code_review: null,

  commit_message_pattern: null,
  commit_author_email_pattern: null,
  committer_email_pattern: null,
  branch_name_pattern: null,
  tag_name_pattern: null,

  # push rules, only supported by rulesets with target 'push', 0 disables a rule
  restricted_file_paths: [],
  restricted_file_paths_exceptions: [],
  max_file_path_length: 0,
  restricted_file_extensions: [],
  max_file_size: 0,
  max_file_size_exceptions: [],

  required_code_scanning: null,
  required_code_quality: null,
  required_code_coverage: null,
  requires_license_compliance_scanning: false,
  required_workflows: null,
};

# Function to create a merge queue with default settings.
local newMergeQueue() = {
  merge_method: "MERGE",
  build_concurrency: 5,
  min_group_size: 1,
  max_group_size: 5,
  wait_time_for_minimum_group_size: 5,
  status_check_timeout: 60,
  requires_all_group_entries_to_pass_required_checks: true,
};

# Function to create copilot code review settings with default settings.
local newCopilotCodeReview() = {
  review_on_push: false,
  review_draft_pull_requests: false,
};

# Function to create the settings of a rule restricting commit metadata or ref names with default settings.
local newPattern() = {
  name: "",
  negate: false,
  operator: "starts_with",
  pattern: "",
};

# Function to create code scanning settings with default settings.
local newCodeScanning() = {
  code_scanning_tools: [],
};

# Function to create code quality settings with default settings.
local newCodeQuality() = {
  severity: "errors",
};

# Function to create code coverage settings with default settings.
local newCodeCoverage() = {
  minimum_coverage: null,
  max_coverage_drop: null,
};

# Function to create required workflows settings with default settings.
local newWorkflows() = {
  do_not_enforce_on_create: false,
  workflows: [],
};

# Function to create a new organization ruleset with default settings.
local newOrgRuleset(name) = newRepoRuleset(name) {
  include_repo_names: [],
  exclude_repo_names: [],
  protect_repo_names: false,
};

# Function to create a new repository actions policy with default settings.
local newRepoActionsPolicy(name) = {
  name: name,
  enforcement: "active",

  # the workflows targeted by the policy, '~ALL' targets all workflows
  include_workflows: ["~ALL"],
  exclude_workflows: [],

  # the rules of the policy, null does not require a rule
  # the actors allowed to run the targeted workflows
  allowed_actors: null,
  # the events allowed to trigger the targeted workflows
  allowed_events: null,
};

# Function to create a new organization actions policy with default settings.
local newOrgActionsPolicy(name) = newRepoActionsPolicy(name) {
  include_repo_names: [],
  exclude_repo_names: [],
  protect_repo_names: false,
};

# Function to create a new organization code security configuration with default settings,
# which apply the security practices of the Eclipse Foundation, the same as the defaults of repositories.
# Settings set to null are not managed, e.g. as they are not available to every organization.
# The configuration never disables a feature, as attaching it disables the disabled ones and its enforcement
# prevents the repositories from enabling them again: features set to 'not_set' are left to the repositories.
local newOrgCodeSecurityConfiguration(name) = {
  name: name,
  description: "",

  # GitHub Code Security and GitHub Secret Protection, required by code scanning and secret scanning,
  # they are free for public repositories and licensed per active committer for private repositories
  code_security: "enabled",
  secret_protection: "enabled",

  # dependency graph and Dependabot
  dependency_graph: "enabled",
  dependency_graph_autosubmit_action: "not_set",
  dependency_graph_autosubmit_action_labeled_runners: null,
  dependabot_alerts: "enabled",
  dependabot_security_updates: "not_set",
  dependabot_reachability: null,
  dependabot_delegated_alert_dismissal: null,

  # code scanning, default setup is left to the projects, as it disables their custom CodeQL workflows
  code_scanning_default_setup: "not_set",
  code_scanning_default_setup_runner_type: null,
  code_scanning_default_setup_runner_label: null,
  code_scanning_allow_advanced: null,
  code_scanning_delegated_alert_dismissal: null,

  # secret scanning
  secret_scanning: "enabled",
  secret_scanning_push_protection: "enabled",
  secret_scanning_delegated_bypass: "not_set",
  secret_scanning_delegated_bypass_reviewers: null,
  secret_scanning_validity_checks: "enabled",
  secret_scanning_non_provider_patterns: "not_set",
  secret_scanning_generic_secrets: null,
  secret_scanning_generic_secrets_push_protection: null,
  secret_scanning_delegated_alert_dismissal: null,
  secret_scanning_extended_metadata: null,

  private_vulnerability_reporting: "not_set",
  enforcement: "enforced",

  # the visibility of new repositories this configuration is applied to by default:
  # 'none', 'all', 'public' or 'private_and_internal'
  default_for_new_repos: "none",
};

# Function to create a new organization webhook with default settings.
local newOrgWebhook(url) = {
  active: true,
  events: [],
  url: url,
  # Can be one of: form, json
  content_type: "form",
  insecure_ssl: "0",
  secret: null,
};

# Function to create a new repository webhook with default settings.
local newRepoWebhook(url) = newOrgWebhook(url);

# Function to create a new repository secret with default settings.
local newRepoSecret(name) = {
  name: name,
  value: null
};

# Function to create a new organization secret with default settings.
local newOrgSecret(name) = newRepoSecret(name) {
  visibility: "public",
  selected_repositories: [],
};

# Function to create a new repository variable with default settings.
local newRepoVariable(name) = {
  name: name,
  value: null
};

# Function to create a new organization variable with default settings.
local newOrgVariable(name) = newRepoVariable(name) {
  visibility: "public",
  selected_repositories: [],
};

# Function to create a new organization role with default settings.
local newOrgRole(name) = {
  name: name,
  description: "",
  permissions: [],
  base_role: "none",
};

# Function to create a new team with default settings.
local newTeam(name) = {
  name: name,
  description: "",
  privacy: "visible",
  notifications: true,
  members: [],
  skip_members: false,
  skip_non_organization_members: true,
};

# Function to create a new environment with default settings.
local newEnvironment(name) = {
  name: name,
  wait_timer: 0,
  reviewers: [],
  # Can be one of: all, protected, selected
  deployment_branch_policy: "all",
  branch_policies: [],
  # environment secrets
  secrets: [],
  # environment variables
  variables: [],
};

# Function to create a new environment secret with default settings.
local newEnvSecret(name) = newRepoSecret(name);

# Function to create a new environment variable with default settings.
local newEnvVariable(name) = newRepoVariable(name);

# Function to create a new custom property with default settings.
local newCustomProperty(name) = {
  name: name,
  value_type: "string",
  required: false,
  default_value: null,
  description: null,
  allowed_values: [],
  values_editable_by: "org_actors",
};

# Function to create a new organization with default settings.
local newOrg(name, id) = {
  project_name: name,
  project_slug:: std.strReplace($.project_name, ".", "-"),
  github_id: id,
  settings: {
    name: null,
    plan: "enterprise",
    billing_email: "webmaster@eclipse-foundation.org",
    company: null,
    email: null,
    twitter_username: null,
    location: null,
    description: null,
    blog: null,

    has_discussions: false,
    discussion_source_repository: null,

    has_organization_projects: true,

    # Base permissions to the organization’s repositories apply to all members and exclude outside collaborators.
    # Since organization members can have permissions from multiple sources, members and collaborators who have been
    # granted a higher level of access than the base permissions will retain their higher permission privileges.
    # Can be one of: read, write, admin, none
    default_repository_permission: "none",

    # Repository creation
    members_can_create_private_repositories: false,
    members_can_create_public_repositories: false,

    # Repository forking
    members_can_fork_private_repositories: false,

    # Deploy keys
    deploy_keys_enabled_for_repositories: false,

    # Repository defaults: Commit signoff
    web_commit_signoff_required: true,

    # GitHub Pages
    members_can_create_public_pages: true,

    # Disable default code security configurations
    default_code_security_configurations_disabled: true,

    # Repositories that must use immutable releases.
    # Can be one of: all, none, selected
    immutable_releases_enforced_repositories: "none",
    # Only taken into account when 'immutable_releases_enforced_repositories' is set to 'selected'
    immutable_releases_selected_repositories: [],

    ## Admin repository permissions

    # If enabled, members with admin permissions for the repository will be able to change its visibility.
    # If disabled, only organization owners can change repository visibilities.
    members_can_change_repo_visibility: false,

    # If enabled, members with admin permissions for the repository will be able to delete or transfer public
    # and private repositories. If disabled, only organization owners can delete or transfer repositories.
    members_can_delete_repositories: false,

    # If enabled, members with admin permissions for the repository will be able to delete issues.
    # If disabled, only organization owners can delete issues.
    members_can_delete_issues: false,

    # If enabled, all users with read access can create and comment on discussions in repositories of the organization.
    # If disabled, discussion creation is limited to users with at least triage permission.
    # Users with read access can still comment on discussions.
    readers_can_create_discussions: true,

    ## Member team permissions

    # If enabled, any member of the organization will be able to create new teams.
    # If disabled, only organization owners can create new teams.
    members_can_create_teams: false,

    two_factor_requirement: true,

    default_branch_name: "main",

    packages_containers_public: true,
    packages_containers_internal: true,

    members_can_change_project_visibility: true,

    security_managers: [
      "eclipsefdn-security",
      "%(project_slug)s-security" % $,
    ],

    custom_properties+: [
      newCustomProperty('eclipse_project') {
        default_value: $.project_name,
        description: "The Eclipse project this repository belongs to.",
        required: true,
        value_type: "string",
      },
    ],

    workflows: {
      # enable workflows for all repositories
      enabled_repositories: "all",
      selected_repositories: [],

      # allow all actions by default
      allowed_actions: "all",
      allow_github_owned_actions: true,
      allow_verified_creator_actions: true,
      allow_action_patterns: [],

      # do not require actions to be pinned to a full-length commit SHA
      sha_pinning_required: false,

      # issue read tokens by default
      default_workflow_permissions: "read",

      # allow actions to approve and merge pull requests
      actions_can_approve_pull_request_reviews: true,

      max_cache_size_gb: 10,
    }
  },

  # organization roles
  roles: [],

  # organization teams
  teams: [
    newTeam(std.format("%s-security", $.project_slug)) {
      description:: null, # hide description to ignore it
      skip_members: true,
    },
    newTeam('eclipsefdn-releng') {
      description:: null, # hide description to ignore it
      skip_members: true,
    },
    newTeam('eclipsefdn-security') {
      description:: null, # hide description to ignore it
      skip_members: true,
    },
  ],
  
  # organization secrets
  secrets: [],

  # organization variables
  variables: [],

  # organization webhooks
  webhooks: [],

  # organization rulesets
  rulesets: [],

  # organization code security configurations
  code_security_configurations: [],

  # organization actions policies
  actions_policies: [],

  # List of repositories of the organization.
  # Entries here can be extended during template manifestation:
  #  * new repos should be defined using the newRepo template
  #  * extending existing repos inherited from the default config should be defined using the extendRepo template
  _repositories:: [
    newRepo('.eclipsefdn', org=$) {
      description: "Repository to host configurations related to the Eclipse Foundation.",
      homepage: std.format("https://%s.github.io/.eclipsefdn/", $['github_id']),
      template_repository: "EclipseFdn/.eclipsefdn-template",
      post_process_template_content: [
        ".github/CODEOWNERS",
        "README.md",
        "mkdocs.yml"
      ],
      allow_forking: true,
      allow_merge_commit: false,
      delete_branch_on_merge: true,
      gh_pages_build_type: "workflow",
      has_projects: false,
      has_wiki: false,

      workflows+: {
        actions_can_approve_pull_request_reviews: false,
      },

      rulesets: [
        newRepoRuleset('main') {
          bypass_actors+: [
            "#OrganizationAdmin",
            std.format("@%s/eclipsefdn-releng", $['github_id']),
            std.format("@%s/eclipsefdn-security", $['github_id'])
          ],
          include_refs+: [
            "~DEFAULT_BRANCH",
          ],
          required_pull_request+: {
            required_approving_review_count: 0,
            requires_code_owner_review: true,
            requires_last_push_approval: true,
            dismisses_stale_reviews: true,
          },
          required_status_checks+: {
            strict: true,
            status_checks: [
              "eclipse-otterdog:eclipsefdn/otterdog-sync",
              "eclipse-otterdog:eclipsefdn/otterdog-validation",
            ],
          },
        },
      ],

      custom_properties+: {
        eclipse_project: "foundation-internal",
      },

      environments: [
        newEnvironment('github-pages') {
          branch_policies: [
            "main"
          ],
          deployment_branch_policy: "selected",
        }
      ],
    }
  ],

  # Merges configuration settings for repositories defined in _repositories
  # using the name of the repo as key. The result is a unique array of repository
  # configurations.
  repositories: otterdog.mergeByKey(self._repositories, "name"),
};

{
  newOrg:: newOrg,
  newOrgRole:: newOrgRole,
  newTeam:: newTeam,
  newOrgWebhook:: newOrgWebhook,
  newOrgSecret:: newOrgSecret,
  newOrgVariable:: newOrgVariable,
  newOrgRuleset:: newOrgRuleset,
  newOrgCodeSecurityConfiguration:: newOrgCodeSecurityConfiguration,
  newOrgActionsPolicy:: newOrgActionsPolicy,
  newCustomProperty:: newCustomProperty,
  newRepo:: newRepo,
  extendRepo:: extendRepo,
  newRepoWebhook:: newRepoWebhook,
  newRepoSecret:: newRepoSecret,
  newRepoVariable:: newRepoVariable,
  newBranchProtectionRule:: newBranchProtectionRule,
  newRepoRuleset:: newRepoRuleset,
  newRepoActionsPolicy:: newRepoActionsPolicy,
  newEnvironment:: newEnvironment,
  newEnvSecret:: newEnvSecret,
  newEnvVariable:: newEnvVariable,
  newPullRequest:: newPullRequest,
  newStatusChecks:: newStatusChecks,
  newMergeQueue:: newMergeQueue,
  newCopilotCodeReview:: newCopilotCodeReview,
  newPattern:: newPattern,
  newCodeScanning:: newCodeScanning,
  newCodeQuality:: newCodeQuality,
  newCodeCoverage:: newCodeCoverage,
  newWorkflows:: newWorkflows,
}
