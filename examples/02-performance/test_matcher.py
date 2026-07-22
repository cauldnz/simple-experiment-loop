import time
from matcher import find_duplicates

def test_performance():
    # The optimized reference is below 5ms; 50ms leaves 10x machine headroom.
    list_a = list(range(10000))
    list_b = list(range(5000, 15000))
    
    start = time.perf_counter()
    result = find_duplicates(list_a, list_b)
    duration = time.perf_counter() - start
    
    assert len(result) == 5000
    assert duration < 0.05, f"Performance failed: took {duration:.3f}s (budget: 0.05s)"
