# Cline Docker container

Small helper image to run Cline inside a container while keeping your workspace and local Cline config on the host.

## Prerequisites

- Docker installed and running

## Build the image

```
docker build -t cline .
```

## Run the container

```
docker run --rm -it \
    -v "$(pwd)":/workspace \
    -v "$HOME/.cline":/root/.cline \
    -w /workspace \
    cline
```

## Optional: bash alias

```
alias cline='docker run --rm -it -v "$(pwd)":/workspace -v "$HOME/.cline":/root/.cline -w /workspace cline'
```

## Usage
Running the container shells you into your current directory, mounted inside a Docker container.
Run 'cline' again to launch the cline CLI tool.

## Notes

- The current directory is mounted at `/workspace` inside the container.
- Your local Cline config is mounted to `/root/.cline` so settings persist across runs.
