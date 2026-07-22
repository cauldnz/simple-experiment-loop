def custom_sort(items):
    # Intentional bug: does not handle case-insensitivity properly, 
    # and has a redundant slow loop for demonstration.
    result = items.copy()
    for i in range(len(result)):
        for j in range(len(result) - 1):
            if len(result[j]) > len(result[j+1]): # Sorts by length instead of alphabetical
                result[j], result[j+1] = result[j+1], result[j]
    return result
