# Resume LaTeX Dev Container

This repo gives you a local LaTeX setup for your resume using Docker, inspired by [`qdm12/latexdevcontainer`](https://github.com/qdm12/latexdevcontainer) but trimmed down for a single-document resume workflow.

## What is included

- A Docker image with LaTeX tools such as `latexmk`, `latexindent`, `chktex`, XeLaTeX, LuaLaTeX, and common resume-related TeX Live packages.
- A VS Code dev container in `.devcontainer/devcontainer.json`.
- A plain Docker Compose workflow if you do not want to use the devcontainer UI.
- A starter `resume.tex` file and `Makefile`.

## Files

- `Dockerfile`: shared image for both Docker Compose and the devcontainer
- `docker-compose.yml`: runs the LaTeX workspace container
- `.devcontainer/devcontainer.json`: VS Code Remote Containers configuration
- `resume.tex`: starter resume document
- `Makefile`: convenient build, watch, shell, and clean commands

## Prerequisites

- Docker Desktop or Docker Engine
- Optional: VS Code with the Dev Containers extension

## Option 1: Use it as a VS Code dev container

1. Open this folder in VS Code.
2. Run `Dev Containers: Reopen in Container`.
3. Open `resume.tex` and save the file to trigger a PDF build.
4. Find the generated PDF in `build/resume.pdf`.

## Option 2: Use it with Docker Compose

Build the PDF:

```bash
make build
```

Open a shell in the LaTeX container:

```bash
make shell
```

Watch and rebuild on file changes:

```bash
make watch
```

Clean generated files:

```bash
make clean
```

## Customizing

- Edit `resume.tex` with your actual resume content.
- If a template needs additional LaTeX packages, add them in the `Dockerfile` and rebuild the image.
- If you prefer `pdflatex` or `lualatex`, change the `latexmk` command in `Makefile` and the VS Code recipe in `.devcontainer/devcontainer.json`.

## First build

```bash
docker compose build
make build
```
