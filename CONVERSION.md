# Conversion Log

This document records the commands used to produce the quantized ggml artifact `ggml-large-v3-podlodka-q8_0.bin` from the upstream Hugging Face checkpoint.

## 1. Environment

```bash
cd /Users/shrisha/Desktop/smartscribe_vk
python3.9 -m venv .venv-whisper
source .venv-whisper/bin/activate
pip install --upgrade pip
pip install torch==2.2.2 --index-url https://download.pytorch.org/whl/cpu
pip install transformers safetensors huggingface_hub
pip install "numpy<2"
```

## 2. Assets

```bash
# Whisper reference repo for mel filters
git clone https://github.com/openai/whisper

# Model + tokenizer assets from Hugging Face
huggingface-cli download bond005/whisper-podlodka-turbo \
  --include model.safetensors config.json generation_config.json \
            merges.txt normalizer.json preprocessor_config.json \
            special_tokens_map.json tokenizer_config.json vocab.json \
            added_tokens.json \
  --local-dir models/whisper-podlodka-turbo \
  --local-dir-use-symlinks False
```

## 3. Conversion to ggml

```bash
python native/whisper-vulkan-addon/third_party/whisper.cpp/models/convert-h5-to-ggml.py \
  models/whisper-podlodka-turbo \
  whisper \
  models/whisper-podlodka-turbo-ggml
```

The command produced `models/whisper-podlodka-turbo-ggml/ggml-large-v3-podlodka.bin` (f16).

## 4. Quantization (q8_0)

```bash
# Build quantize tool
cmake -S native/whisper-vulkan-addon/third_party/whisper.cpp -B native/whisper-vulkan-addon/third_party/whisper.cpp/build
cmake --build native/whisper-vulkan-addon/third_party/whisper.cpp/build --target quantize

# Run quantization
native/whisper-vulkan-addon/third_party/whisper.cpp/build/bin/quantize \
  models/whisper-podlodka-turbo-ggml/ggml-large-v3-podlodka.bin \
  models/whisper-podlodka-turbo-ggml/ggml-large-v3-podlodka-q8_0.bin \
  q8_0
```

## 5. Checksum

```bash
shasum -a 256 models/whisper-podlodka-turbo-ggml/ggml-large-v3-podlodka-q8_0.bin \
  > release/whisper-podlodka-turbo-ggml/checksums.txt
```

## 6. Release suggestions

Once the GitHub repository is created under the `sergheinenov` account:

```bash
cd whisper-podlodka-turbo-ggml
shasum -a 256 ggml-large-v3-podlodka-q8_0.bin > checksums.txt
# copy ggml-large-v3-podlodka-q8_0.bin into the repo root before running the next commands

git init
# add README.md, CONVERSION.md, download.sh, LICENSE, checksums.txt

gh release create v1.0.0 --notes-file RELEASE_NOTES.md
gh release upload v1.0.0 ggml-large-v3-podlodka-q8_0.bin checksums.txt
```

Remember to delete large binaries from the git tree after uploading them as release assets to keep the repository lightweight.
