resource "docker_volume" "minio_data" {
  name = "${var.project_name}-${var.environment}-minio-data"
}

resource "docker_image" "minio_image" {
  name         = "minio/minio:latest"
  keep_locally = true
}

resource "docker_container" "minio_container" {
  name  = "${var.project_name}-${var.environment}-minio"
  image = docker_image.minio_image.image_id

  network_mode = "bridge"

  networks_advanced {
    name = var.network_name
  }

  volumes {
    volume_name    = docker_volume.minio_data.name
    container_path = "/data"
  }

  env = [
    "MINIO_ROOT_USER=${var.minio_root_user}",
    "MINIO_ROOT_PASSWORD=${var.minio_root_password}"
  ]

  command = ["server", "/data", "--console-address", ":9001"]

  ports {
    internal = 9000
    external = 9000
  }

  ports {
    internal = 9001
    external = 9001
  }
}