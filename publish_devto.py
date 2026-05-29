#!/usr/bin/env python3
"""Publish (or draft) the Bounty Scout post to DEV.to via the API.

The post's YAML front matter (in the markdown file) controls title / tags /
published / cover_image — DEV.to parses it. Reads the API key from the
DEVTO_API_KEY env var (never hard-coded / committed).

Usage:
    DEVTO_API_KEY=... python3 publish_devto.py DEVTO_POST.md
"""
import json
import os
import sys
import urllib.request

key = os.environ.get("DEVTO_API_KEY")
if not key:
    sys.exit("set DEVTO_API_KEY")
path = sys.argv[1] if len(sys.argv) > 1 else "DEVTO_POST.md"
body = open(path).read()

payload = {"article": {"body_markdown": body}}
req = urllib.request.Request(
    "https://dev.to/api/articles",
    data=json.dumps(payload).encode(),
    headers={"api-key": key, "Content-Type": "application/json", "User-Agent": "bounty-scout"},
    method="POST",
)
try:
    resp = urllib.request.urlopen(req, timeout=30)
    d = json.load(resp)
    print("OK url:", d.get("url"), "| id:", d.get("id"), "| published:", d.get("published"))
except urllib.error.HTTPError as e:
    print("HTTP", e.code, e.read().decode()[:500])
    sys.exit(1)
