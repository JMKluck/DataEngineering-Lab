# Question:
# Write a python function to find first non-repeating character in string.
# Explanation:

# The task is to write a python function called find_first_non_repeating_
# character to find the first non-repeating character in a given string. 
# A non-repeating character is a character that appears only once in the 
# string. The function should return the first non-repeating character 
# Sample Input and Output:
# Input: abracadabra
# Output: c


def find_first_non_repeating_character(s):

    char_count = {}

    # Count the occurrences of each character in the string

    for char in s:

        char_count[char] = char_count.get(char, 0) + 1

    # Find the first non-repeating character

    for char in s:

        if char_count[char] == 1:

            return char

    # If no non-repeating character is found

    return None


# Example usage:

print(find_first_non_repeating_character("abracadabra"))