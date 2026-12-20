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

resource "docker_network" "capstone_network" {
  name = "capstone2-network"
}

resource "docker_container" "capstone_website" {
  name  = "capstone2-terraform-website"
  image = "nginx:alpine"

  networks_advanced {
    name = docker_network.capstone_network.name
  }

  ports {
    internal = 80
    external = 8083
  }
}
