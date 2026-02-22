#!/bin/bash
set -e

ROOT=$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd -P)
IMAGE_NAME="${IMAGE_NAME:-hijack-builder}"
 
cd "$ROOT"
docker build -t "$IMAGE_NAME" .
docker run --rm -v "$ROOT:/hijack" "$IMAGE_NAME"
