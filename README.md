# Blood Banking System Fullstack Application

This project contains a full-stack blood banking application with a React frontend and a Spring Boot backend. It also includes Dockerfiles to containerize the applications and Ansible playbooks to deploy them to Kubernetes.

## Prerequisites

Before you begin, ensure you have the following installed:
- Windows PowerShell
- An account in a Docker registry (like Docker Hub)

## Installation

1.  **Install Dependencies:**
    Open a PowerShell terminal with administrator rights and run the following command to install all the necessary dependencies, including Docker, Minikube, kubectl, and Ansible.

    ```powershell
    .\install_dependencies.ps1
    ```

2.  **Configure Docker Registry:**
    Open the `ansible\playbook.yml` and `deploy.ps1` files and replace `your-docker-registry` with your Docker registry username.

## Deployment

1.  **Run the Deployment Script:**
    Open a PowerShell terminal and run the following command to build the Docker images, push them to your registry, and deploy the application to Kubernetes.

    ```powershell
    .\deploy.ps1
    ```

2.  **Access the Application:**
    Once the deployment is complete, you can access the frontend by running the following command:

    ```powershell
    minikube service frontend-service
    ```

This will open the application in your default web browser.
