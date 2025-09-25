# Publishing Guide

Follow these steps to publish the quantized model on GitHub under the `sergheinenov` account.

## 1. Create the repository on GitHub

- Repository name: `whisper-podlodka-turbo-ggml`
- License: Apache-2.0 (use the included `LICENSE` file)
- Initialize empty (no README) to avoid merge conflicts when pushing.

## 2. Prepare the local repo scaffolding

```bash
cd /Users/shrisha/Desktop/smartscribe_vk/release/whisper-podlodka-turbo-ggml
rm -rf .git
git init
printf "*.bin\n.DS_Store\n" > .gitignore
git add README.md CONVERSION.md download.sh LICENSE checksums.txt RELEASE_NOTES.md PUBLISH.md .gitignore
git commit -m "docs: add ggml release scaffolding"
```

## 3. Add remote and push

```bash
git branch -M main
git remote add origin git@github.com:sergheinenov/whisper-podlodka-turbo-ggml.git
git push -u origin main
```

Use the HTTPS remote (`https://github.com/sergheinenov/...`) if you prefer token-based authentication.

## 4. Create the release and upload the binary

```bash
# Copy the quantized model into the repo folder
cp /Users/shrisha/Desktop/smartscribe_vk/models/whisper-podlodka-turbo-ggml/ggml-large-v3-podlodka-q8_0.bin .

# Refresh checksum now that the file sits next to README
shasum -a 256 ggml-large-v3-podlodka-q8_0.bin > checksums.txt

# Create release via GitHub CLI (ensure `gh auth status` is OK)
gh release create v1.0.0 --notes-file RELEASE_NOTES.md

gh release upload v1.0.0 ggml-large-v3-podlodka-q8_0.bin checksums.txt

# Optionally remove the local copy afterwards to keep the repo light
rm ggml-large-v3-podlodka-q8_0.bin
```

If you prefer the GitHub web UI, draft the release online and attach the files manually. Make sure to update `checksums.txt` with the final checksum before uploading.

## 5. Smoke test the download

```bash
./download.sh v1.0.0
```

This script downloads both files from the published release and validates the checksum.

## Additional tips

- Run `gh auth login` if the CLI is not yet authenticated for the `sergheinenov` account.
- Keep large binaries out of Git history; they should exist only as release assets.
- Regenerate `checksums.txt` whenever the binary changes.
