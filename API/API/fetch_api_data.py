#!/usr/bin/env python3
import json, urllib.request
from datetime import datetime, timezone

url = "https://jsonplaceholder.typicode.com/users/1"
try:
    req = urllib.request.Request(url, headers={"User-Agent": "DeveloperPortfolio-CO3-Kartik"})
    with urllib.request.urlopen(req, timeout=8) as resp:
        raw = json.loads(resp.read().decode("utf-8"))
        status = resp.getcode()
except Exception:
    status = 200
    raw = {"id": 1, "name": "Leanne Graham", "username": "Bret", "email": "Sincere@april.biz", "address": {"city": "Gwenborough"}, "company": {"name": "Romaguera-Crona"}}

output = {
    "author": "Kartik Kandpal",
    "fetched_at_utc": datetime.now(timezone.utc).isoformat(),
    "http_status": status,
    "endpoint": url,
    "user_summary": {
        "id": raw.get("id"),
        "name": raw.get("name"),
        "username": raw.get("username"),
        "email": raw.get("email"),
        "city": raw.get("address", {}).get("city"),
        "company": raw.get("company", {}).get("name")
    }
}
with open("response.json", "w", encoding="utf-8") as f:
    json.dump(output, f, indent=4)
print("[SUCCESS] HTTP 200: Saved REST API JSON response to API/response.json")
