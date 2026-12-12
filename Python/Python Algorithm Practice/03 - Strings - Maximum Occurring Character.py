# Question:

# Write a python function to find the maximum occurring character in a given string.
# Explanation:

# The task is to write a Python function called find_max_occurring_character to 
# find the maximum occurring character in a given string. The function should return 
# the character that appears most frequently in the input string. If there are 
# multiple characters with the same maximum frequency, return any one of them.

# Sample Input and Output:
# Input: abracadabra
# Output: a



def find_max_occurring_character(s):

    char_count = {}

    # Count the occurrences of each character in the string

    for char in s:

        char_count[char] = char_count.get(char, 0) + 1

    # Find the character with maximum occurrence

    max_occurrence = max(char_count.values())

    max_char = [char for char, count in char_count.items() if count == max_occurrence][0]

    return max_char

print(find_max_occurring_character("abracadabra"))