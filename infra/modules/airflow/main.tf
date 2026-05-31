resource "docker_volume" "airflow_dags" {
  name = "${var.project_name}-${var.environment}-airflow-dags"
}
resource "docker_volume" "airflow_logs" {
  name = "${var.project_name}-${var.environment}-airflow-logs"
}
resource "docker_volume" "airflow_plugins" {
  name = "${var.project_name}-${var.environment}-airflow-plugins"
}

resource "docker_image" "airflow_image" {
  name = "apache/airflow:2.8.1"
  keep_locally = true
}

resource "docker_container" "airflow_webserver" {
  name  = "${var.project_name}-${var.environment}-airflow-webserver"
  image = docker_image.airflow_image.image_id

  network_mode = "bridge"
  networks_advanced {
    name = var.network_name
  }

  env = [
    "AIRFLOW_USER=${var.airflow_user}",
    "AIRFLOW_PASSWORD=${var.airflow_password}",
  ]

  volumes {
    volume_name = ""
    container_path = ""
  }

  ports {
    internal = 8080
    external = 8080
  }
}

resource "docker_container" "airflow_triggerer" {
  name  = "${var.project_name}-${var.environment}-airflow-triggerer"
  image = docker_image.airflow_image.image_id

  network_mode = "bridge"
  networks_advanced {
    name = var.network_name
  }

  env = [

  ]

  volumes {
    volume_name = ""
    container_path = ""
  }
}

resource "docker_container" "airflow_scheduler" {
  name  = "${var.project_name}-${var.environment}-airflow-scheduler"
  image = docker_image.airflow_image.image_id

  network_mode = "bridge"
  networks_advanced {
    name = var.network_name
  }

  env = [

  ]

  volumes {
    volume_name = ""
    container_path = ""
  }
}