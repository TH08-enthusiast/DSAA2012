"""Download the Goedel-Pset-v1 parquet shards for Stage A2.

Why fetch instead of `load_dataset(..., streaming=True)`:
local parquet lets us scan the *whole* 1.73M-row train split in one pass, so
the A2 pool is a uniform sample of the full dataset rather than of the first
~10k rows that streaming shuffle touches (A1's documented limitation).

Files land in A/data/raw/. Downloads resume over HTTP Range requests and are
size-verified against the Content-Length reported by the Hub.

Run from the project root:
    python scripts/a2_fetch.py                 # download missing shards
    python scripts/a2_fetch.py --verify        # size check only
    python scripts/a2_fetch.py --force         # re-download everything

Network: the Hub is reached through the system proxy on this machine
(urllib reads the Windows registry proxy; 127.0.0.1:12001 was measured). Set
HTTPS_PROXY/HTTP_PROXY to override.
"""

import argparse
import json
import os
import shutil
import sys
import time
import urllib.error
import urllib.request
from pathlib import Path

ROOT = Path(__file__).resolve().parents[1]
RAW = ROOT / "A" / "data" / "raw"

REPO = "Goedel-LM/Goedel-Pset-v1"
REVISION = "main"
SHARDS = [f"data/train-{i:05d}-of-00004.parquet" for i in range(4)]
BASE_URL = f"https://huggingface.co/datasets/{REPO}/resolve/{REVISION}/"
MANIFEST = RAW / "manifest.json"
TOTAL_BYTES = 827_462_610  # dataset_info.download_size reported by the Hub


def remote_size(url):
    request = urllib.request.Request(url, method="HEAD",
                                     headers={"User-Agent": "a2-fetch/1.0"})
    with urllib.request.urlopen(request, timeout=60) as response:
        length = response.headers.get("Content-Length")
        etag = response.headers.get("ETag", "").strip('"')
        return int(length) if length else None, etag


def download(url, target, expected, chunk_bytes=1 << 20):
    offset = target.stat().st_size if target.exists() else 0
    if expected is not None and offset > expected:
        print(f"  local file larger than remote ({offset} > {expected}); restarting")
        offset = 0
    if expected is not None and offset == expected and offset > 0:
        print("  already complete")
        return

    headers = {"User-Agent": "a2-fetch/1.0"}
    if offset:
        headers["Range"] = f"bytes={offset}-"
        print(f"  resuming at {offset / 1e6:.1f} MB")
    request = urllib.request.Request(url, headers=headers)
    started = time.time()
    written = offset
    next_report = offset + 16 * (1 << 20)
    with urllib.request.urlopen(request, timeout=120) as response:
        status = getattr(response, "status", 200)
        if offset and status != 206:
            print("  server ignored Range; restarting from zero")
            offset = 0
            written = 0
        mode = "ab" if offset else "wb"
        with open(target, mode) as handle:
            while True:
                block = response.read(chunk_bytes)
                if not block:
                    break
                handle.write(block)
                written += len(block)
                if written >= next_report:
                    elapsed = max(time.time() - started, 1e-6)
                    rate = (written - offset) / 1e6 / elapsed
                    print(f"  {written / 1e6:7.1f} MB  ({rate:.2f} MB/s)", flush=True)
                    next_report = written + 16 * (1 << 20)
    elapsed = max(time.time() - started, 1e-6)
    print(f"  done: {written / 1e6:.1f} MB in {elapsed:.0f}s "
          f"({(written - offset) / 1e6 / elapsed:.2f} MB/s)")


def main():
    parser = argparse.ArgumentParser(description="Fetch Goedel-Pset-v1 parquet shards")
    parser.add_argument("--verify", action="store_true", help="check sizes only")
    parser.add_argument("--force", action="store_true", help="re-download all shards")
    args = parser.parse_args()

    if not sys.stdout.isatty():
        pass  # plain progress lines; no carriage returns when piped to a log

    RAW.mkdir(parents=True, exist_ok=True)
    free = shutil.disk_usage(RAW).free
    if not args.verify and free < 1.5 * TOTAL_BYTES:
        print(f"ERROR: only {free / 1e9:.1f} GB free under {RAW}; need ~{TOTAL_BYTES / 1e9:.1f} GB")
        return 1

    manifest = {}
    if MANIFEST.exists():
        with open(MANIFEST, encoding="utf-8") as handle:
            manifest = json.load(handle)
    manifest.setdefault("repo", REPO)
    manifest.setdefault("revision", REVISION)
    manifest.setdefault("shards", {})

    failures = 0
    for shard in SHARDS:
        name = Path(shard).name
        target = RAW / name
        url = BASE_URL + shard
        print(f"{name}")
        try:
            expected, etag = remote_size(url)
        except urllib.error.URLError as exc:
            print(f"  ERROR: HEAD failed: {exc}")
            failures += 1
            continue

        if args.verify:
            actual = target.stat().st_size if target.exists() else None
            ok = actual == expected
            print(f"  expected {expected}  actual {actual}  {'OK' if ok else 'MISMATCH'}")
            failures += 0 if ok else 1
            continue

        if args.force and target.exists():
            target.unlink()
        try:
            download(url, target, expected)
        except (urllib.error.URLError, OSError) as exc:
            print(f"  ERROR: download failed: {exc}")
            failures += 1
            continue

        actual = target.stat().st_size
        if expected is not None and actual != expected:
            print(f"  ERROR: size mismatch ({actual} != {expected})")
            failures += 1
            continue
        manifest["shards"][name] = {
            "bytes": actual,
            "etag": etag,
            "url": url,
        }

    if not args.verify:
        with open(MANIFEST, "w", encoding="utf-8") as handle:
            json.dump(manifest, handle, indent=1)
        print(f"\nmanifest: {MANIFEST}")

    print("\nOK" if not failures else f"\n{failures} problem(s)")
    return 0 if not failures else 1


if __name__ == "__main__":
    sys.exit(main())
