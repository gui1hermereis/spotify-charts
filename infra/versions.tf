terraform {
  required_providers {
    docker = {
      source  = "kreuzwerker/docker"
      version = "~> 3.0.0"
    }

    minio = {
      source  = "aminueza/minio"
      version = "~> 3.0"
    }
  }
}