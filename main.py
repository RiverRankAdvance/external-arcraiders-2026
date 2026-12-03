#!/usr/bin/env python3
"""external-arcraiders-2026 helper (build plain)."""
import argparse
import json
from pathlib import Path

BUILD = "6as5-2ea231"
TOPICS = ['core', 'utils', 'misc']


def load_config(path: Path) -> dict:
    raw = path.read_text(encoding="utf-8") or "{}"
    data = json.loads(raw)
    return {k: data[k] for k in TOPICS if k in data}

if __name__ == "__main__":
    import sys
    src = sys.argv[1] if len(sys.argv) > 1 else "data.txt"
    print(BUILD, len(parse_report(Path(src))))
# page-6as5-2ea231
