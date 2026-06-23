# -----------------------------------------------------------------------------
# Output utili (mostrati dopo "terraform apply")
# -----------------------------------------------------------------------------
# Cicliamo sulle istanze dei moduli (create con for_each) per produrre una
# mappa con le info principali di ogni sottogruppo/progetto.

output "subgroups" {
  description = "Sottogruppi creati (chiave = path)."
  value = {
    for k, m in module.subgroups : k => {
      id        = m.id
      full_path = m.full_path
      web_url   = m.web_url
    }
  }
}

output "projects" {
  description = "Progetti creati (chiave = path)."
  value = {
    for k, m in module.projects : k => {
      id                  = m.id
      path_with_namespace = m.path_with_namespace
      web_url             = m.web_url
    }
  }
}
