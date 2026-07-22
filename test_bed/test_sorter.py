import pytest
from sorter import custom_sort

def test_alphabetical_sort():
    assert custom_sort(['banana', 'apple', 'cherry']) == ['apple', 'banana', 'cherry']

def test_case_insensitive_sort():
    assert custom_sort(['Zebra', 'apple', 'Banana']) == ['apple', 'Banana', 'Zebra']

def test_empty_list():
    assert custom_sort([]) == []
