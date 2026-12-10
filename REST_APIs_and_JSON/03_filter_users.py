# Exercise 03 - Retrieve and Filter Data from a REST API

# Objective:
# Retrieve all users from a REST API.
# Filter users whose ID is greater than 5.
# Display the ID and name of each matching user.
# Validate the filtered results.

# Investigate the JSON data:
# API URL: https://jsonplaceholder.typicode.com/users
# The JSON response contains an array of 10 users.
# Each user is a JSON object.
# Required keys: id and name.
# Data types: id (integer), name (string).
# Filter condition: id > 5.
# Expected result: 5 matching users.

# Pseudocode:
# 1. Import the requests library.
# 2. Define the API URL.
# 3. Send a GET request to the API.
# 4. Check that the request was successful.
# 5. Convert the JSON response into a Python list.
# 6. Initialize a counter to zero.
# 7. Loop through each user in the list.
# 8. If the user's ID is greater than 5:
#       Display the user's ID and name.
#       Increase the counter by 1.
# 9. Validate that 5 matching users were found.

# SQL equivalent:

# Retrieve and filter matching users:
# SELECT id, name
# FROM users
# WHERE id > 5;

# Count matching users:
# SELECT COUNT(*)
# FROM users
# WHERE id > 5;

# Python code

import requests

# Define the API URL
url = "https://jsonplaceholder.typicode.com/users"

# Send a GET request to the API
response = requests.get(url)

# Check that the request was successful
print("HTTP Status Code:", response.status_code)
response.raise_for_status()  # Raise an error for bad responses

# Convert the JSON response into a Python list
users = response.json()

# Initialize a counter to zero
count = 0

# Loop through each user in the list
for user in users:
    # If the user's ID is greater than 5
    if user['id'] > 5:
        # Display the user's ID and name
        print(f"ID: {user['id']}, Name: {user['name']}")
        # Increase the counter by 1
        count += 1

# Validate that 5 matching users were found
print(f"Total matching users: {count}")

# Validate the filtered results
if count == 5:
    print("Validation successful: 5 matching users found.")
else:
    print("Validation failed: Unexpected record count.")