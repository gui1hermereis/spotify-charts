output "minio_internal_url" {
  value = "http://${docker_container.minio_container.name}:9000"
}

output "minio_api_url" {
  value = "http://127.0.0.1:9000"
}

output "minio_console_url" {
  value = "http://127.0.0.1:9001"
}

output "minio_ready" {
  value = terraform_data.wait_for_minio.id
}

output "minio_container_name" {
  value = docker_container.minio_container.name
}