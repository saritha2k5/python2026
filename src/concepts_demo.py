def calculate_bonus(salary: int, percentage: int) -> int:
    bonus = salary * percentage / 100
    return bonus
result = calculate_bonus(50000, 10)
print("Bonus:", result)
