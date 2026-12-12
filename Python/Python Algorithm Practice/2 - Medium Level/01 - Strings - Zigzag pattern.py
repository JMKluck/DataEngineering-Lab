# Question with explanation:
# The string "PAYPALISHIRING" is written in a zigzag pattern on a given 
# number of rows like this: (you may want to display this pattern in a 
# fixed font for better legibility)

# P   A   H   N
# A P L S I I G
# Y   I   R

# And then read line by line: "PAHNAPLSIIGYIR"

# Write the code that will take a string and make this conversion given a 
# number of rows:

# string convert(string s, int numRows);

# Sample input and output:
# Input: s = "PAYPALISHIRING", numRows = 3
# Output: "PAHNAPLSIIGYIR"

# xxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxx

# simulate and add each character to the corresponding row
# go down -> reach bottom -> go up -> reach top -> go down ...
def convert(s,n) -> str:
    # edge case
    if n == 1: return s
    rows = ['' for _ in range(n)]
    # j is the index to track which rows a character should be added to
    # d is the direction: -1 means go up, 1 means go down
    j, d = 0, 1
    for i in range(len(s)):
        # add the current character to corresponding row
        rows[j] += s[i]
        # if it reaches to the last row, we need to go up
        if j == n - 1: d = -1
        # if it reaches to the first row, we need to go down
        elif j == 0: d = 1
        # move j pointer
        j += d;
    # rows would look like below in the first example
    # ['PAHN', 'APLSIIG', 'YIR']
    # we use join to build the final answer
    return ''.join(rows)
    
s = "PAYPALISHIRING"
numRows = 3

print(convert(s,numRows) )   
# xxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxx

# Example 2:

# Input: s = "PAYPALISHIRING", numRows = 4
# Output: "PINALSIGYAHRPI"
# Explanation:
# P     I    N
# A   L S  I G
# Y A   H R
# P     I

# Example 3:

# Input: s = "A", numRows = 1
# Output: "A"