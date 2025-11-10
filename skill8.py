import pytest

def calculate_year(credits: int) -> str:
    """Determines what year you are based on credits."""
    year = "N/A"
    if credits < 32:
        year = "freshman"
    elif 32 <= credits <= 64:
        year = "sophomore"
    elif 64 <= credits < 96:
        year = "junior"
    else:
        year = "senior"
    return year

assert(calculate_year(0)) == "freshman"
assert(calculate_year(35)) == "sophomore"
assert(calculate_year(65)) == "junior"
assert(calculate_year(98)) == "senior"

# Practice Problem 1

def convert_to_usd(money: float, currency: str) -> float:
    """Converts money from a different currency into dollars."""
    output = 1.0
    if currency == "INR":
        output = money * 0.01
    elif currency == "CAD":
        output = money * 0.70
    elif currency == "EUR":
        output = money * 1.15
    return output

assert(convert_to_usd(1, "INR")) == pytest.approx(0.01)
assert(convert_to_usd(2, "CAD")) == pytest.approx(1.4)
assert(convert_to_usd(3, "EUR")) == pytest.approx(3.45)
