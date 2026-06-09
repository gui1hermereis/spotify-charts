resource "docker_volume" "postgres_data" {
  name = "${var.project_name}-${var.environment}-postgres-data"
}

resource "docker_image" "postgres_image" {
  name         = "postgres:15-alpine"
  keep_locally = true
}

resource "docker_container" "postgres_container" {
  name  = "${var.project_name}-${var.environment}-postgres"
  image = docker_image.postgres_image.image_id

  network_mode = "bridge"

  networks_advanced {
    name = var.network_name
  }

  env = [
    "POSTGRES_USER=${var.postgres_user}",
    "POSTGRES_PASSWORD=${var.postgres_password}",
    "POSTGRES_DB=${var.postgres_db}"
  ]

  volumes {
    volume_name    = docker_volume.postgres_data.name
    container_path = "/var/lib/postgresql/data"
  }

  ports {
    internal = 5432
    external = 5432
  }
}