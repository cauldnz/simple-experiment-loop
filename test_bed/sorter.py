def custom_sort(items):
    # Fixed: uses python's native sort with case-insensitive key
    return sorted(items, key=str.lower)
