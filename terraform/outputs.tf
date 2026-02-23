output "workspace_id" {
  description = "The ID of the created Fabric workspace."
  value       = fabric_workspace.demo.id
}

output "workspace_name" {
  description = "The display name of the created Fabric workspace."
  value       = fabric_workspace.demo.display_name
}

output "workspace_test_id" {
  description = "The ID of the created Fabric test workspace."
  value       = fabric_workspace.demo_test.id
}

output "workspace_test_name" {
  description = "The display name of the created Fabric test workspace."
  value       = fabric_workspace.demo_test.display_name
}

output "workspace_test_identity" {
  description = "The identity of the created Fabric test workspace."
  value       = fabric_workspace.demo_test.identity
}

output "adls_connection_id" {
  description = "The ID of the ADLS Gen2 connection."
  value       = fabric_connection.adls_gen2.id
}
