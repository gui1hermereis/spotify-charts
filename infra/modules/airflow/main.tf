resource "docker_volume" "airflow_logs" {
  name = "${var.project_name}-${var.environment}-airflow-logs"
}

resource "docker_image" "airflow_image" {
  name         = "apache/airflow:2.8.1"
  keep_locally = true
}

locals {
  airflow_env = [
    "AIRFLOW__CORE__EXECUTOR=LocalExecutor",
    "AIRFLOW__DATABASE__SQL_ALCHEMY_CONN=postgresql+psycopg2://${var.postgres_user}:${var.postgres_password}@${var.postgres_host}:${var.postgres_port}/${var.postgres_db}",
    "AIRFLOW__CORE__FERNET_KEY=${var.airflow_fernet_key}",
    "AIRFLOW__CORE__LOAD_EXAMPLES=false",
    "AIRFLOW__WEBSERVER__EXPOSE_CONFIG=true"
  ]
}

resource "docker_container" "airflow_init" {
  name  = "${var.project_name}-${var.environment}-airflow-init"
  image = docker_image.airflow_image.image_id

  must_run = false

  network_mode = "bridge"

  networks_advanced {
    name = var.network_name
  }

  env = local.airflow_env

  command = [
    "bash",
    "-c",
    <<-EOT
      airflow db migrate && \
      (
        airflow users create \
          --username ${var.airflow_user} \
          --firstname Admin \
          --lastname User \
          --role Admin \
          --email ${var.airflow_email} \
          --password ${var.airflow_password} \
        || echo "Airflow user already exists, skipping creation"
      )
    EOT
  ]
}

resource "docker_container" "airflow_webserver" {
  name  = "${var.project_name}-${var.environment}-airflow-webserver"
  image = docker_image.airflow_image.image_id

  depends_on = [
    docker_container.airflow_init
  ]

  command = ["webserver"]

  restart = "unless-stopped"

  network_mode = "bridge"

  networks_advanced {
    name = var.network_name
  }

  env = local.airflow_env

  volumes {
    host_path      = var.dags_path
    container_path = "/opt/airflow/dags"
  }

  volumes {
    volume_name    = docker_volume.airflow_logs.name
    container_path = "/opt/airflow/logs"
  }

  ports {
    internal = 8080
    external = 8080
  }
}

resource "docker_container" "airflow_scheduler" {
  name  = "${var.project_name}-${var.environment}-airflow-scheduler"
  image = docker_image.airflow_image.image_id

  depends_on = [
    docker_container.airflow_init
  ]

  command = ["scheduler"]

  restart = "unless-stopped"

  network_mode = "bridge"

  networks_advanced {
    name = var.network_name
  }

  env = local.airflow_env

  volumes {
    host_path      = var.dags_path
    container_path = "/opt/airflow/dags"
  }

  volumes {
    volume_name    = docker_volume.airflow_logs.name
    container_path = "/opt/airflow/logs"
  }
}