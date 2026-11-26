#!/usr/bin/env bash
set -euo pipefail

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
IMAGE_NAME="${IMAGE_NAME:-x86-gef}"
PLATFORM="${DOCKER_PLATFORM:-linux/amd64}"

echo "Building ${IMAGE_NAME} (${PLATFORM})..."
docker build --platform "${PLATFORM}" -t "${IMAGE_NAME}" "${SCRIPT_DIR}"

echo "Starting container..."
exec docker run --rm -it \
    --platform "${PLATFORM}" \
    --cap-add=SYS_PTRACE \
    --security-opt seccomp=unconfined \
    -v "${SCRIPT_DIR}:/workspace" \
    "${IMAGE_NAME}" \
    "$@"
