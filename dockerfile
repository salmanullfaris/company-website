FROM nginx:alpine
COPY index.html style.css /usr/share/nginx/html/
EXPOSE 80
```[span_0](start_span)[span_0](end_span)

---

### 4. File name: `README.md`
```markdown
# Company Website - Automated CI/CD Pipeline (Project 02)

## Application
A responsive static Company Landing Page built using HTML5 and CSS3, served via Nginx inside a Docker container.

## Project File Structure
- `index.html` - Website content and sections
- `style.css` - Styling and responsive layout
- `Dockerfile` - Instructions to build the Nginx Docker image
- `Jenkinsfile` - Declarative CI/CD pipeline using separate build and deploy agents
- `README.md` - Project documentation

## How Docker is Used
The `Dockerfile` uses the lightweight official `nginx:alpine` image, copies `index.html` and `style.css` into `/usr/share/nginx/html/`, and exposes port `80`. The deployment server runs the container with port mapping `9090:80`.

## Jenkins CI/CD Process
1. **Build Server (`build-server` agent):** Checks out code from GitHub, builds the Docker image, logs into Docker Hub using Jenkins credentials, and pushes the image.
2. **Deployment Server (`deploy-server` agent):** Pulls the latest image from Docker Hub, stops/removes the old container, runs the new container on port `9090`, and verifies the website with `curl`.
