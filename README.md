# CI/CD Challenge: Build and Push a Docker Image with GitHub Actions

A small Flask app that is built into a Docker image and pushed to Docker Hub automatically on every push to `main`.

Built as part of the CI/CD module of the CoderCo DevOps bootcamp.

## How it works

```
git push to main  ->  GitHub Actions runner  ->  docker build  ->  Docker Hub
```

1. Check out the code onto a fresh Ubuntu runner
2. Set up Docker Buildx
3. Log in to Docker Hub using credentials stored in GitHub
4. Build the image and push it to Docker Hub

The workflow can also be started manually from the Actions tab (`workflow_dispatch`).

## Project structure

```
.
├── .github/workflows/   # GitHub Actions pipeline
├── app.py               # Flask app
├── Dockerfile           # Image build steps
├── requirements.txt     # Python dependencies
└── README.md
```

## Image tags

| Tag | Purpose |
|---|---|
| `latest` | The most recent build from `main` |
| `<commit-sha>` | One exact commit, used for tracing a build and rolling back |

The commit SHA is also passed in as a build argument, so the app reports which version is running.

## Run the published image

```bash
docker run --rm -p 5002:5002 abulqasim98/cicd-custom:latest
```

On an Apple Silicon Mac, add `--platform linux/amd64`.

In a second terminal:

```bash
curl localhost:5002
```

Expected output:

```
Hello from my pipeline! Version: <commit-sha>
```

## Set it up yourself

1. Fork the repo and change `IMAGE_NAME` in the workflow to your own Docker Hub image
2. Create a Docker Hub personal access token with Read & Write permission
3. In the repo, go to **Settings > Secrets and variables > Actions** and add:

| Name | Value |
|---|---|
| `DOCKERHUB_USERNAME` | Your Docker Hub username |
| `DOCKERHUB_TOKEN` | Your access token |

4. Push to `main` and watch the run in the Actions tab

## Problems I hit

**`Username and password required`**
The workflow referenced a secret name that didn't exist. GitHub passes an empty value instead of warning you, so the login step was the first thing to fail. The log showed `password: ***` but no `username` line, which pointed to the username reference. The name after `secrets.` has to match the name in GitHub exactly.

**`failed to connect to the docker API`**
Docker Desktop wasn't running on my Mac, so the Docker command had no daemon to talk to.

## What I'd improve next

- Run linting and tests before the image is pushed
- Scan the image for vulnerabilities
- Push to Amazon ECR and deploy to ECS