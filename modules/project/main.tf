resource "gitlab_project" "this" {
  name             = var.name
  path             = var.path
  namespace_id     = var.namespace_id
  description      = var.description
  visibility_level = var.visibility_level

  default_branch         = var.default_branch
  initialize_with_readme = var.initialize_with_readme

  issues_access_level         = var.issues_access_level
  merge_requests_access_level = var.merge_requests_access_level
  wiki_access_level           = var.wiki_access_level
}

# I membri NON sono gestiti qui: l'accesso e' gestito via SAML Group Links.

resource "gitlab_project_variable" "this" {
  for_each = var.ci_variables

  project           = gitlab_project.this.id
  key               = each.key
  value             = each.value.value
  masked            = each.value.masked
  protected         = each.value.protected
  variable_type     = each.value.variable_type
  environment_scope = each.value.environment_scope
  raw               = each.value.raw
}
