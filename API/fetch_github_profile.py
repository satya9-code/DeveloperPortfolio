"""Q3 (CO3): Calls the public GitHub REST API, saves the JSON response,
and prints a short summary. No API key needed.
Run:  python fetch_github_profile.py   (needs: pip install requests)
"""
import json
import requests

USERNAME = "satya9-code"
URL = f"https://api.github.com/users/{USERNAME}"

response = requests.get(URL, timeout=10)
print("Status code:", response.status_code)
response.raise_for_status()
data = response.json()

with open("api_response.json", "w", encoding="utf-8") as f:
    json.dump(data, f, indent=4)
print("Saved full response to api_response.json")

print("\n--- Profile summary ---")
for key in ("login", "name", "public_repos", "followers", "following", "created_at", "html_url"):
    print(f"{key:13}: {data.get(key)}")

repos = requests.get(data["repos_url"], timeout=10).json()
with open("repos_response.json", "w", encoding="utf-8") as f:
    json.dump(repos, f, indent=4)
print("\nRepositories:", [r["name"] for r in repos])
