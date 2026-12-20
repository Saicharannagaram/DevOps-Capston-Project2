# Capstone Project 2 – End-to-End DevOps Implementation

## Project Overview
This project demonstrates an end-to-end DevOps workflow using Git, GitHub, Docker, Docker Hub, Jenkins, Kubernetes, Ansible, and Terraform.

The application is containerized, built through a Jenkins CI/CD pipeline, pushed to Docker Hub, and deployed to a local Kubernetes cluster.

## Technologies Used
- Git and GitHub
- Docker and Docker Hub
- Jenkins
- Kubernetes and Minikube
- Ansible
- Terraform
- Ubuntu WSL

## Implementation

### 1. Git and GitHub
- Created a GitHub repository.
- Maintained master and develop branches.
- Used Git for version control.

### 2. Docker
- Created a Dockerfile using NGINX Alpine.
- Built a custom website image.
- Ran the application inside a Docker container.

### 3. Jenkins CI/CD
- Configured a Jenkins pipeline using Jenkinsfile.
- Integrated GitHub source code.
- Enabled automatic SCM polling.
- Built Docker images automatically.
- Pushed images to Docker Hub.

### 4. Kubernetes
- Created a deployment with two replicas.
- Configured a NodePort service.
- Exposed the application using port 30008.
- Verified the application using Minikube.

### 5. Ansible
- Created an Ansible inventory and playbook.
- Installed and configured NGINX.
- Verified that the NGINX service was running.

### 6. Terraform
- Configured the Docker provider.
- Created a Docker network.
- Provisioned an NGINX container.
- Verified the application using port 8083.

## Jenkins Release Strategy
- Jenkins checks the master branch for changes.
- Docker images are built and pushed automatically.
- Production deployment is restricted to the 25th of each month.

## Project Result
Successfully implemented and tested a local DevOps CI/CD workflow integrating source control, containerization, continuous integration, container registry, Kubernetes deployment, configuration management, and infrastructure provisioning.

## Implementation Scope
This project was implemented locally using Ubuntu WSL, Docker, and Minikube. AWS CodeBuild, AWS infrastructure, and four separate worker machines were not implemented.

## Author
Sai Charan Nagaram
