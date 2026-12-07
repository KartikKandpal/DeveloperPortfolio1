#!/usr/bin/env python3
"""
Question 3 (CO3): REST API Interaction & JSON Serialization
Author: Kartik Kandpal
"""
import json
import urllib.request
from datetime import datetime, timezone

url = "https://jsonplaceholder.typicode.com/users/1"
req = urllib.request.Request(url, headers={"User-Agent": "DeveloperPortfolio-CO3-Kartik"})

with urllib.request.urlopen(req, timeout=10) as resp:
    data = json.loads(resp.read().decode("utf-8"))
    output = {
        "author": "Kartik Kandpal",
        "fetched_at_utc": datetime.now(timezone.utc).isoformat(),
        "http_status": resp.getcode(),
        "endpoint": url,
        "user_summary": {
            "id": data.get("id"),
            "name": data.get("name"),
            "username": data.get("username"),
            "email": data.get("email"),
            "city": data.get("address", {}).get("city"),
            "company": data.get("company", {}).get("name")
        }
    }
    with open("response.json", "w", encoding="utf-8") as f:
        json.dump(output, f, indent=4)

print("[SUCCESS] HTTP 200: Saved REST API JSON response to API/response.json")
