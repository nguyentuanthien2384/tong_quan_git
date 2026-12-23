def process_data(raw_numbers):
    if not raw_numbers:
        return []
    return [n * 2 for n in raw_numbers]

if __name__ == "__main__":
    sample = [1, 2, 3, 4]
    print("Ket qua:", process_data(sample))

def filter_even_numbers(numbers):
    # Logic dang viet do dang
    pass
