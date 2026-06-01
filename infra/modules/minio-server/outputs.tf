output "minio_internal_url" {
  value = "http://${docker_container.minio_container.name}:9000"
}

output "minio_api_url" {
  value = "http://localhost:9000"
}

output "minio_console_url" {
  value = "http://localhost:9001"
}