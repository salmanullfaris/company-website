# Company Website - Project 02 (Jenkins CI/CD)

A static, responsive Company Landing Page deployed through an automated three-server Jenkins CI/CD pipeline.

## Project Structure
- `index.html` - Main landing page content
- `style.css` - Responsive styling and hover effects
- `Dockerfile` - Packages the website into an `nginx:alpine` image
- `Jenkinsfile` - Declarative pipeline running on `build-server` and `deploy-server`
- `README.md` - Project documentation

## How Docker is Used
The Dockerfile uses the official `nginx:alpine` image, copies `index.html` and `style.css` into `/usr/share/nginx/html/`, and exposes container port `80`. On the deployment server, host port `9090` is mapped to container port `80` (`-p 9090:80`).

## Jenkins CI/CD Flow
1. **Build Server (`build-server`)**: Checks out code from GitHub, builds the Docker image, logs into Docker Hub using Jenkins credentials, and pushes `:BUILD_NUMBER` and `:latest` tags.
2. **Deployment Server (`deploy-server`)**: Pulls the latest image from Docker Hub, stops/removes the old container, runs the new container on port `9090`, and verifies the site using `curl`.
