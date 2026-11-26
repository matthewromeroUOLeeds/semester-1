
import httpx

base_url = "https://dummyjson.com/"

content = "recipe/meal-type/snack"

url = base_url + content  # API request

response = httpx.get(url)   # API call
  # HTTP response

content = response.json()   # JSON data

print(content)

# print([recipe["difficulty"] for recipe in content["recipes"]])


