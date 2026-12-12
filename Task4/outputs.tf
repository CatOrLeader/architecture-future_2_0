output "vm" {
  value = incus_instance.reports.name
}

output "ipv4" {
  value = incus_instance.reports.ipv4_address
}

output "network" {
  value = incus_network.reports.name
}

output "gateway" {
  value = incus_network.reports.config["ipv4.address"]
}

output "data_disk" {
  value = incus_storage_volume.data.name
}
