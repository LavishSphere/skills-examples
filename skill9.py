import pytest

# Design a Python function list_of_squares that takes a list of number and returns a list of the squares of the numbers. You must use for ... in ... loop.

# Note: test asserts may be written without wrapping test functions, for space.

def list_of_squares(l: list[float]) -> list[float]:
    """Returns a new list with the square of each number."""
    newlist = []
    for i in l:
        newlist += [i * i]
    return newlist

assert(list_of_squares([0, 0, 0])) == [0, 0, 0]
assert(list_of_squares([1, 2, 3])) == [1, 4, 9]
assert(list_of_squares([2, 4, 6])) == [4, 16, 36]

# Practice Problems 1 and 2

def all_increasing(l: list[float]) -> bool:
    """Checks if all numbers in list are all increasing."""
    if l == []:
        n = 0
    else:
        n = l[0] - 1
    b = True
    for i in l:
        if i > n:
            n = i
        else:
            b = False
            n = i
    return b

assert(all_increasing([])) == True
assert(all_increasing([1, 2, 3])) == True
assert(all_increasing([1, 3, 1])) == False
