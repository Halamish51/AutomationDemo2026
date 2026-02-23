data "fabric_capacity" "trial" {
  display_name = var.capacity_name
}

resource "fabric_workspace" "demo" {
  display_name = var.workspace_name
  description  = var.workspace_description
  capacity_id  = data.fabric_capacity.trial.id
}

resource "fabric_workspace" "demo_test" {
  display_name = "Terraform demo Test"
  description  = "Test workspace created via Terraform provider for Microsoft Fabric"
  capacity_id  = "8D00AEA9-ECCD-4704-9702-28B5DA9E084B"

  identity = {
    type = "SystemAssigned"
  }
}

resource "fabric_connection" "adls_gen2" {
  display_name      = "ADLS Gen2 - Workspace Identity"
  connectivity_type = "ShareableCloud"
  privacy_level     = "Organizational"

  connection_details = {
    type            = "AzureDataLakeStorage"
    creation_method = "AzureDataLakeStorage"
    parameters = [
      {
        name  = "server"
        value = var.adls_gen2_url
      },
      {
        name  = "path"
        value = "/"
      }
    ]
  }

  credential_details = {
    credential_type       = "WorkspaceIdentity"
    connection_encryption = "NotEncrypted"
    single_sign_on_type   = "None"
    skip_test_connection  = false
  }
}
