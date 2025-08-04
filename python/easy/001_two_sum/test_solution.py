import pytest
from solution import two_sum

def test_two_sum_example_1():
    """Test case: [2,7,11,15], target = 9"""
    assert two_sum([2, 7, 11, 15], 9) == [0, 1]

def test_two_sum_example_2():
    """Test case: [3,2,4], target = 6"""
    assert two_sum([3, 2, 4], 6) == [1, 2]

def test_two_sum_example_3():
    """Test case: [3,3], target = 6"""
    assert two_sum([3, 3], 6) == [0, 1]