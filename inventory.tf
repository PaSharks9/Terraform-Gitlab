# -----------------------------------------------------------------------------
# INVENTARIO (catalogo) -- la "fonte di verita'" di COSA esiste.
# -----------------------------------------------------------------------------
# Questo file E' versionato in git: ogni modifica passa da una Merge Request,
# quindi ottieni revisione + audit. NON mettere qui segreti.
#
# Per creare un nuovo sottogruppo o progetto: aggiungi una voce qui sotto.
# La chiave della mappa e' il "path" (slug nell'URL) e deve essere unica.
# I sottogruppi/progetti ereditano i default sicuri dei moduli (es. private).
locals {
  # Sottogruppi creati sotto il gruppo radice (var.parent_group_path).
  #   chiave = path (slug)   |   name = nome visualizzato
  subgroups = {
    "terraform-sandbox" = {
      name = "Terraform Sandbox"
    }

    # Esempio per aggiungerne altri:
    # "team-backend" = { name = "Team Backend" }
  }

  # Progetti.
  #   chiave = path (slug)   |   subgroup = chiave del sottogruppo che lo contiene
  projects = {
    "hello-terraform" = {
      name     = "Hello Terraform"
      subgroup = "terraform-sandbox"
    }
    "hello-terraform-2" = {
      name     = "Hello Terraform 2"
      subgroup = "terraform-sandbox"
    }
    "prova-3" = {
      name     = "Prova 3"
      subgroup = "terraform-sandbox"
    }
    # Esempio:
    # "billing" = { name = "Billing", subgroup = "team-backend" }
  }
}
