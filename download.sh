#!/usr/bin/env bash
set -euo pipefail

TAG="${1:-v1.0.0}"
OWNER="sergheinenov"
REPO="whisper-podlodka-turbo-ggml"
BASE_URL="https://github.com/${OWNER}/${REPO}/releases/download/${TAG}"
MODEL_FILE="ggml-large-v3-podlodka-q8_0.bin"
CHECKSUM_FILE="checksums.txt"

curl -L -o "${MODEL_FILE}" "${BASE_URL}/${MODEL_FILE}"
curl -L -o "${CHECKSUM_FILE}" "${BASE_URL}/${CHECKSUM_FILE}"

if shasum -a 256 --check "${CHECKSUM_FILE}"; then
  echo "Download verified."
else
  echo "Checksum verification failed" >&2
  exit 1
fi
