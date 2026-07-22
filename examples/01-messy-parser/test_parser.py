import pytest
from parser import parse_csv_line

def test_basic_split():
    assert parse_csv_line("apple,banana,cherry") == ["apple", "banana", "cherry"]

def test_empty_fields():
    assert parse_csv_line("apple,,cherry") == ["apple", "", "cherry"]

def test_empty_line_is_one_empty_field():
    assert parse_csv_line("") == [""]

def test_quoted_commas():
    # A naive split(',') will fail this test
    assert parse_csv_line('apple,"banana, and cherry",date') == ["apple", "banana, and cherry", "date"]

def test_escaped_quotes():
    assert parse_csv_line('apple,"banana ""and"" cherry"') == ["apple", 'banana "and" cherry']
