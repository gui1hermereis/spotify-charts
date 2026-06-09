resource "docker_image" "nifi_image" {
  name         = "apache/nifi:1.27.0"
  keep_locally = true
}

resource "docker_volume" "nifi_data" {
  name = "${var.project_name}-${var.environment}-nifi-data"
}

resource "docker_container" "nifi_container" {
  name  = "${var.project_name}-${var.environment}-nifi"
  image = docker_image.nifi_image.image_id

  network_mode = "bridge"

  networks_advanced {
    name = var.network_name
  }

  env = [
    "SINGLE_USER_CREDENTIALS_USERNAME=${var.nifi_username}",
    "SINGLE_USER_CREDENTIALS_PASSWORD=${var.nifi_password}",
    "NIFI_WEB_HTTPS_PORT=8443"
  ]

  volumes {
    volume_name    = docker_volume.nifi_data.name
    container_path = "/opt/nifi/nifi-current"
  }

  ports {
    internal = 8443
    external = 8443
  }
}