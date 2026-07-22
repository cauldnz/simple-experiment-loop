def find_duplicates(list_a, list_b):
    # TODO: This O(N^2) approach is too slow for large lists.
    # Goal: Pass the benchmark time limit (50ms).
    duplicates = []
    for a in list_a:
        for b in list_b:
            if a == b and a not in duplicates:
                duplicates.append(a)
    return duplicates
