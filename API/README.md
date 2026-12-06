# API Interaction (Q3 - CO3)
`fetch_github_profile.py` sends a GET request to `https://api.github.com/users/satya9-code`, checks the HTTP status code, parses the JSON, saves it as `api_response.json`, and prints a summary.

Run:
```
pip install requests
python fetch_github_profile.py
```
Concepts shown: HTTP GET, status codes, JSON parsing, file writing, error handling.
