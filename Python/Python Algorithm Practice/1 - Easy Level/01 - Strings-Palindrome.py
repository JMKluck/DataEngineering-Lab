# Write a Python function called is_palindrome that takes a list of
# elements as input and returns True if the list is a palindrome (reads the same backward as forward), and False otherwise.
# Sample Input and Output:

# Input: [1, 2, 3, 2, 1]
# Output: True 

 
def is_palindrome(input_list):

    return input_list == input_list[::-1]

# Example usage

input_list_1 = [1, 2, 3, 2, 1]

# input_list_2 = [1, 2, 3, 4, 5]

print(is_palindrome(input_list_1))

# print(is_palindrome(input_list_2))