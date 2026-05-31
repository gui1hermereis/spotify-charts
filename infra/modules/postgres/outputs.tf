output "postgres_host" {
  value = docker_container.postgres_container.name
}

output "postgres_port" {
  value = 5432
}