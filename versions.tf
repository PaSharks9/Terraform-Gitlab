terraform {
  # optional() con valore di default richiede Terraform >= 1.3
  required_version = ">= 1.5.0"

  required_providers {
    gitlab = {
      source  = "gitlabhq/gitlab"
      version = "~> 19.0" # provider ufficiale GitLab; ultima major: 19.x
    }
  }
}
