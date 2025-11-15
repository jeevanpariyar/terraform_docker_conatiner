# terraform_docker_conatiner


Terraform Docker Container 🚀

A simple project to learn how to provision Docker containers using Terraform.

📌 Overview

This tutorial demonstrates how to use Terraform to create, manage, and destroy Docker-based infrastructure. We will provision an NGINX container using the Docker provider.

📁 Project Structure

terraform.tf → Defines Terraform version and required providers

main.tf → Contains Docker image and container configuration


⚙️ 1. Configure Terraform Provider

Open terraform.tf and add:

terraform {
  required_providers {
    docker = {
      source  = "kreuzwerker/docker"
      version = "~> 3.0.2"
    }
  }
  required_version = "~> 1.7"
}



🛠️ 2. Define Docker Image & Container

Open main.tf and insert:

provider "docker" {}

resource "docker_image" "nginx" {
  name         = "docker.mirror.hashicorp.services/nginx:latest"
  keep_locally = false
}

resource "docker_container" "nginx" {
  image = docker_image.nginx.image_id
  name  = "tutorial"

  ports {
    internal = 80
    external = 8000
  }
}

🚀 3. Initialize Terraform

Run the following command to download the Docker provider plugin:
terraform init

🏗️ 4. Apply Configuration (Create Container)
terraform apply
Type yes when prompted.
Terraform will now provision an NGINX container mapped to port 8000.


5. Verify the Running Container
docker ps

🧹 6. Destroy the Resources

To stop and remove the container:
terraform destroy
Confirm with yes.





