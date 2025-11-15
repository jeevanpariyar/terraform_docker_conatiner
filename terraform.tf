terraform {
  required_providers {
    docker = {
      source  = "kreuzwerker/docker"
      version = "~> 3.0.2"
    }
  }
  required_version = "~> 1.7"
}

#This file includes the terraform block, which defines the provider and Terraform versions you will use with this project.
