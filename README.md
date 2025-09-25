# whisper-podlodka-turbo-ggml

Quantized ggml build of [bond005/whisper-podlodka-turbo](https://huggingface.co/bond005/whisper-podlodka-turbo) (Apache-2.0). This repository is intended to host a GitHub release so the model can be downloaded worldwide without relying on Hugging Face mirrors.

## Files expected in releases

| Filename | Description |
| --- | --- |
| `ggml-large-v3-podlodka-q8_0.bin` | Quantized Q8 version produced from the base model with `convert-h5-to-ggml.py` followed by `quantize q8_0`. |
| `checksums.txt` | SHA-256 digest for every artifact in the release. |
| `CONVERSION.md` | Step-by-step record of the conversion (provided in this repo). |

## Download

```bash
# Example: download the release asset once it is published
RELEASE_URL="https://github.com/sergheinenov/whisper-podlodka-turbo-ggml/releases/download/v1.0.0"
curl -L -o ggml-large-v3-podlodka-q8_0.bin "$RELEASE_URL/ggml-large-v3-podlodka-q8_0.bin"
curl -L -o checksums.txt "$RELEASE_URL/checksums.txt"
shasum -a 256 -c checksums.txt
```

A helper script (`download.sh`) is included to automate the same process with checksum verification.

## Reproducing the conversion

See [`CONVERSION.md`](CONVERSION.md) for the exact commands used to:

1. Download the Hugging Face safetensors checkpoint and tokenizer assets with `huggingface-cli`.
2. Convert to ggml using `convert-h5-to-ggml.py` from `whisper.cpp`.
3. Quantize the resulting file using the `q8_0` method.

## License

The base model is released under the Apache-2.0 license. Reuse of this quantized derivative must comply with the upstream Apache-2.0 terms. See [`LICENSE`](LICENSE) for the canonical text.

## Verification

Users are strongly encouraged to verify the SHA-256 digest of the downloaded binary before loading it. The published checksum is generated via:

```bash
shasum -a 256 ggml-large-v3-podlodka-q8_0.bin > checksums.txt
```

## Support

Issues and pull requests are welcome once the repository is published under `github.com/sergheinenov`.
