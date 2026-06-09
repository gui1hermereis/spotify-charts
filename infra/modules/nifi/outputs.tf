output "nifi_url" {
  value = "https://localhost:8443/nifi"
}

output "nifi_internal_host" {
  value = docker_container.nifi_container.name
}