terraform {
  required_providers {
    docker = {
      source  = "kreuzwerker/docker"
      version = "~> 3.0"
    }
  }
}

provider "docker" {}

resource "docker_network" "net" {
  name = "pa3-net"
}

resource "docker_volume" "out" {
  name = "pa3-out"
}

resource "docker_container" "app" {

  name  = "pa3-app"         # name of the container
  image = "net2008-pa3:1.0" # the name of the image we created with docker

  command  = ["/data/access.log", "/out"]
  must_run = false

  networks_advanced {
    name = docker_network.net.name
  }

  volumes {
    host_path      = abspath("${path.module}/../data") # the file passed to the container via the command made accessible to the container
    container_path = "/data"
    read_only      = true
  }

  volumes {
    volume_name    = docker_volume.out.name
    container_path = "/out"
  }

  labels {
    label = "owner"
    value = var.student_id_last4
  }
}

resource "docker_container" "report" {
  name  = "pa3-report"
  image = "debian:bookworm-slim"

  command = ["sleep", "infinity"]

  ports {
    internal = 80
    external = var.report_port
  }

  networks_advanced {
    name = docker_network.net.name
  }

  volumes {
    volume_name    = docker_volume.out.name
    container_path = "/out"
  }

  labels {
    label = "owner"
    value = var.student_id_last4
  }

  depends_on = [docker_container.app]
}
