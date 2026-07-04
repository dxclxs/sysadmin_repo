output "vm_internal_ip" {
  description = "Внутренние IP-адресы виртуальных машин"
  value = { for k, v in yandex_compute_instance.vm : k => v.network_interface[0].ip_address }
}

output "vm_external_ip" {
  description = "Внешние IP-адресы виртуальных машин"
  value = { for k, v in yandex_compute_instance.vm : k => v.network_interface[0].nat_ip_address }
}
