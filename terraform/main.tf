
terraform {
  required_providers {
    docker = {
      source  = "kreuzwerker/docker"
      version = "~> 3.0"
    }
  }
}

provider "docker" {
  host = "unix:///var/run/docker.sock"
}

resource "docker_image" "app" {
  name         = "devops-capstone-jenkins:latest"
  keep_locally = true
}

resource "docker_container" "app" {
  name  = "capstone-terraform-app"
  image = docker_image.app.image_id

  ports {
    internal = 5000
    external = 5053
  }
}
