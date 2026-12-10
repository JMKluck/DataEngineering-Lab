# Exercise 02 - Retrieve a Single User from a REST API

# Objective:
# Retrieve user ID 3 and display selected user information.

# Pseudocode:
# 1. Import the requests library.
# 2. Define the API URL for user ID 3.
# 3. Send a GET request.
# 4. Check the HTTP status code.
# 5. Convert the JSON response into a dictionary.
# 6. Retrieve ID, name, username and email.
# 7. Retrieve city from the nested address dictionary.
# 8. Retrieve company name from the nested company dictionary.
# 9. Display the results.
# 10. Validate the output.

# Step 1 - Import the requests library
import requests

# Step 2 - Define the API URL
url = "https://jsonplaceholder.typicode.com/users/3"

# Step 3 - Send a GET request
response = requests.get(url, timeout=10)

# Step 4 - Check the HTTP status code
print("HTTP Status Code:", response.status_code)
response.raise_for_status()

# Step 5 - Convert JSON into a dictionary
user = response.json()
print(type(user))


# SQL Equivalent:
# SELECT
#     id,
#     name,
#     username,
#     email
# FROM users
# WHERE id = 3;

# Step 6 - Retrieve individual user information
user_id = user["id"]
name = user["name"]
username = user["username"]
email = user["email"]
# Step 7 - Retrieve city from nested address dictionary
city = user["address"]["city"]
# Step 8 - Retrieve company name from nested dictionary
company_name = user["company"]["name"]
# Step 9 - Display the results
print()
print("User ID:", user_id)
print("Name:", name)
print("Username:", username)
print("Email:", email)
print("City:", city)
print("Company:", company_name)
# Step 10 - Validate the output
if user_id == 3:
    print("\nValidation successful: Correct user retrieved.")
else:
    print("\nValidation failed: Incorrect user retrieved.")

# See results 
# https://jsonplaceholder.typicode.com/users/3?utm_source=chatgpt.com