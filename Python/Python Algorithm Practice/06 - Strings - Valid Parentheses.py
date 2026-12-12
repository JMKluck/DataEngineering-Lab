# Question:
# Given a string s containing just the characters '(', ')', '{', '}', '[' and ']', 
# determine if the input string is valid.

# Explanation:
# An input string is valid if:

#     1. Open brackets must be closed by the same type of brackets.
#     2. Open brackets must be closed in the correct order.
#     3. Every close bracket has a corresponding open bracket of the same type.

# Sample input and output:
# Input: s = "()"
# Output: true

# xxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxx
def isValid(s) -> bool:
    while '()' in s or '[]'in s or '{}' in s:
        s = s.replace('()','').replace('[]','').replace('{}','')
    return False if len(s) !=0 else True

s = "()"
print(isValid(s))
# xxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxx

# Example 2:

# Input: s = "()[]{}"
# Output: true
# Example 3:

# Input: s = "(]"
# Output: false