resource "docker_image" "spark_image" {
  name = "spark:3.5.5"
  keep_locally = true
}

resource "docker_container" "spark_master" {
  name  = "${var.project_name}-${var.environment}-spark-master"
  image = docker_image.spark_image.image_id

  network_mode = "bridge"

  networks_advanced {
    name = var.network_name
  }

  volumes {
    host_path = var.jobs_path
    container_path = "/opt/spark/jobs"
  }

  command = [
    "/opt/spark/bin/spark-class",
    "org.apache.spark.deploy.master.Master",
    "--host",
    "${var.project_name}-${var.environment}-spark-master",
    "--port",
    "7077",
    "--webui-port",
    "8080"
  ]

  ports {
    internal = 8080
    external = 8081
  }

  ports {
    internal = 7077
    external = 7077
  }
}

resource "docker_container" "spark_worker" {
  name  = "${var.project_name}-${var.environment}-spark-worker"
  image = docker_image.spark_image.image_id

  network_mode = "bridge"

  networks_advanced {
    name = var.network_name
  }

  volumes {
    host_path = var.jobs_path
    container_path = "/opt/spark/jobs"
  }

   command = [
      "/opt/spark/bin/spark-class",
      "org.apache.spark.deploy.worker.Worker",
      "spark://${docker_container.spark_master.name}:7077",
      "--webui-port",
      "8081",
      "--memory",
      "1G",
      "--cores",
      "1"
   ]

  ports {
    internal = 8081
    external = 8082
  }

  depends_on = [
    docker_container.spark_master
  ]
}