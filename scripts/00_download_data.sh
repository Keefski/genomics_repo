#!/usr/bin/env bash
# Fetch public data by accession so data/external can be rebuilt from scratch.
# Edit for your project. Log every dataset you add here in ../data/README.md (provenance table).
set -euo pipefail
cd "$(dirname "$0")/.."

mkdir -p data/external

# --- Example: download a GEO supplementary file (replace GSExxxxx) ---
# url="https://ftp.ncbi.nlm.nih.gov/geo/series/GSExxxnnn/GSExxxxx/suppl/GSExxxxx_counts.tsv.gz"
# out="data/external/GSExxxxx_counts.tsv.gz"
# curl -L -o "$out" "$url"
# sha256sum "$out" | tee "${out}.sha256"

echo "Edit scripts/00_download_data.sh to fetch your datasets, then record them in data/README.md"
