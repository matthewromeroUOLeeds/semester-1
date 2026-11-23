"""
Task 2: Fetch and display a post Using GET Request
"""

import httpx  # type: ignore[import-not-found]

url = "https://httpbin.io/jsoon"

response = httpx.get(url)   # httpx object, get() method, returns a response object

if response.status_code == 200:
    json_data = response.json()
    print(response.json())
    # response object, json() method
else:
    raise Exception(f"{response.status_code} Not Found" )


