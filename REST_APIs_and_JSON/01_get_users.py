# Exercise 01 - Retrieve Users from a REST API

# Objective:
# Retrieve all users and display their IDs and names.

# Pseudocode:
# 1. Import the requests library.
# 2. Define the API URL.
# 3. Send a GET request to the REST API.
# 4. Check whether the request was successful.
# 5. Convert the JSON response into Python data.
# 6. Count the total number of users.
# 7. Loop through each user.
# 8. Display each user's ID and name.
# 9. Validate the results.

import requests

url = "https://jsonplaceholder.typicode.com/users"

response = requests.get(url, timeout=10)

print(response.status_code)
response.raise_for_status()

users = response.json()

print(len(users))

for user in users:
    print(user["id"], user["name"])

if len(users) == 10:
    print("Validation successful: All 10 users retrieved.")
else:
    print("Validation failed: Unexpected record count.")

# See results in a web browser: https://jsonplaceholder.typicode.com/users