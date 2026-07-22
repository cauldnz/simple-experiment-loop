def parse_csv_line(line: str) -> list[str]:
    # TODO: This naive split fails when commas are inside quotes!
    # Goal: Make all tests pass.
    return line.split(',')
