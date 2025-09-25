# whisper-podlodka-turbo-ggml v1.0.0

## What's included

- `ggml-large-v3-podlodka-q8_0.bin`: Quantized Q8 ggml model derived from `bond005/whisper-podlodka-turbo` (base: `openai/whisper-large-v3-turbo`).
- `checksums.txt`: SHA-256 digests for verifying downloaded artifacts.

## Provenance

Model weights originate from the Apache-2.0 licensed Hugging Face repository and were converted with `convert-h5-to-ggml.py` plus `quantize q8_0` from `whisper.cpp`.

## Verification

```bash
curl -L -o ggml-large-v3-podlodka-q8_0.bin \
  https://github.com/sergheinenov/whisper-podlodka-turbo-ggml/releases/download/v1.0.0/ggml-large-v3-podlodka-q8_0.bin
curl -L -o checksums.txt \
  https://github.com/sergheinenov/whisper-podlodka-turbo-ggml/releases/download/v1.0.0/checksums.txt
shasum -a 256 -c checksums.txt
```

SHA-256 for `ggml-large-v3-podlodka-q8_0.bin`:

```
4f790d4b6f402815e902d95146f67b083330ea6d4b6baf7d9873c2ea1f48d930
```

## Notes

- Keep the binary out of git history; upload it only as a release asset.
- Regenerate the checksum if you re-quantize or update the model.
