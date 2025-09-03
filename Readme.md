# Landing Page + DevOps Pipeline
A simple static landing page (HTML + CSS) and CI/CD pipeline artifacts
(Dockerfile, Jenkinsfile, Kubernetes manifests).
## Files
- `index.html`, `style.css` — the static site
- `Dockerfile` — build image with nginx
- `Jenkinsfile` — declarative pipeline
- `k8s/` — kubernetes manifests
---
## Local: build & run with Docker
```bash
# build
docker build -t landing-page:local .
# run
docker run --rm -it -p 8080:80 landing-page:local
# open http://localhost:8080
