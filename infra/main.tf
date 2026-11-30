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
