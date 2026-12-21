module "repo" {
  source = "git::https://github.com/chaotic-ground/terraform-github-chaotic-repository?ref=v1.0.1"

  name        = "amber-json-path"
  description = "A jq-style path parser for Amber"
  required_checks = [
    "actionlint",
    "amber",
    "no-long-comments",
    "repository-only",
    "rumdl",
    "semantic-pull-request",
    "taplo",
    "typos",
    "yamllint",
    "zizmor",
  ]
  github_actions = var.github_actions
}

import {
  id = "amber-json-path"
  to = module.repo.github_repository.this
}
import {
  for_each = var.github_actions ? {} : { alerts = 0 }
  id       = "amber-json-path"
  to       = module.repo.github_repository_vulnerability_alerts.this[each.value]
}
import {
  id = "amber-json-path:30169048"
  to = module.repo.github_repository_ruleset.default
}
