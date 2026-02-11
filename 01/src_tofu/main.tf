terraform {
  required_providers {
    mysql = {
      source  = "registry.terraform.io/petoju/mysql"
      version = "3.0.88"
    }

    docker = {
      source  = "registry.terraform.io/kreuzwerker/docker"
      version = ">= 3.0.0"
    }

    random = {
      source = "registry.terraform.io/hashicorp/random"
      version = "3.8.1"
    }
  }

  required_version = ">=1.11.0"
}

provider "docker" {
  host     = "ssh://mike@158.160.70.217:22"
}

resource "random_password" "mysql_root_password" {
  length      = 16
  special     = false
  min_upper   = 1
  min_lower   = 1
  min_numeric = 1
}

resource "random_password" "mysql_user_password" {
  length      = 16
  special     = false
  min_upper   = 1
  min_lower   = 1
  min_numeric = 1
}

resource "docker_image" "mysql"{
  name         = "mysql:8"
  keep_locally = true
}

resource "docker_container" "mysql" {
  name  = "mysql-${random_password.mysql_root_password.result}"
  image = docker_image.mysql.image_id

  env = [
    "MYSQL_ROOT_PASSWORD=${random_password.mysql_root_password.result}",
    "MYSQL_DATABASE=wordpress",
    "MYSQL_USER=wordpress",
    "MYSQL_PASSWORD=${random_password.mysql_user_password.result}",
    "MYSQL_ROOT_HOST=%"
  ]

  ports {
    internal = 3306
    external = 3306
    ip       = "127.0.0.1"
  }

  restart = "always"
}